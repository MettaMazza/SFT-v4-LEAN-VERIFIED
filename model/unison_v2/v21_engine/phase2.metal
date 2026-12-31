#include <metal_stdlib>
using namespace metal;

/*
 * Unison v2 — Pure Unsigned Apple M3 Ultra Metal GPU Kernels
 *
 * Strictly zero floats, zero doubles, zero halfs, zero signed integers,
 * zero transcendentals (`exp`/`log`/`sqrt`/`sin`/`cos`), zero PRNG.
 * Every inline primitive mirrors `UnisonV2.Core.*` bit-for-bit (`B = 24`,
 * `W_master = 63` in `uint64_t`, `W_fast = 31` in `uint32_t`).
 *
 * Hardware trap bits in `err_flags[0]`:
 *   bit 0 (1U): magnitude overflow (`mag >= 2^W` or `u128` overflow)
 *   bit 1 (2U): forbidden negative-zero word encountered (`2^63` or `2^31`)
 *   bit 2 (4U): division-by-zero invariant breach
 */

constant uint32_t UNISON_B        = 24U;
constant uint64_t UNISON_UNIT     = (1ULL << 24U);          /* 16777216 */
constant uint64_t UNISON_HALF     = (1ULL << 23U);          /* 8388608  */
constant uint64_t UNISON_MASK_B   = ((1ULL << 24U) - 1ULL);
constant uint64_t UNISON_SIGN64   = (1ULL << 63U);
constant uint64_t UNISON_MAG64    = ((1ULL << 63U) - 1ULL);
constant uint32_t UNISON_SIGN32   = (1U << 31U);
constant uint32_t UNISON_MAG32    = ((1U << 31U) - 1U);

/* Certified `ln(2)` in `Q40` directly from `UnisonV2.Core.FoldPartition.ln2Q40` */
constant uint64_t UNISON_LN2_Q40_LO = 762123384785ULL;
constant uint64_t UNISON_LN2_Q40_HI = 762123384786ULL;

struct u128_t {
    uint64_t hi;
    uint64_t lo;
};

struct acc128_t {
    u128_t held;
    u128_t ret;
};

struct dp64_t {
    uint32_t present; /* 0 = absent, 1 = present */
    uint32_t dir;     /* 0 = held, 1 = returned  */
    uint64_t mag;     /* 1 .. 2^63 - 1           */
};

struct ceil_int_t {
    uint32_t dir;     /* 0 = held, 1 = returned  */
    uint64_t mag;
};

inline void flag_err(device atomic_uint *err_flags, uint32_t bit) {
    atomic_fetch_or_explicit(err_flags, bit, memory_order_relaxed);
}

inline u128_t u128_zero() {
    u128_t r;
    r.hi = 0ULL;
    r.lo = 0ULL;
    return r;
}

inline u128_t u128_from_u64(uint64_t v) {
    u128_t r;
    r.hi = 0ULL;
    r.lo = v;
    return r;
}

inline u128_t u128_mul64(uint64_t a, uint64_t b) {
    u128_t r;
    r.lo = a * b;
    r.hi = mulhi(a, b);
    return r;
}

inline u128_t u128_add(u128_t a, u128_t b, device atomic_uint *err_flags) {
    u128_t r;
    r.lo = a.lo + b.lo;
    uint64_t carry = (r.lo < a.lo) ? 1ULL : 0ULL;
    uint64_t hi1 = a.hi + b.hi;
    if (hi1 < a.hi) {
        flag_err(err_flags, 1U);
    }
    r.hi = hi1 + carry;
    if (r.hi < hi1) {
        flag_err(err_flags, 1U);
    }
    return r;
}

inline u128_t u128_add_u64(u128_t a, uint64_t b, device atomic_uint *err_flags) {
    u128_t r;
    r.lo = a.lo + b;
    uint64_t carry = (r.lo < a.lo) ? 1ULL : 0ULL;
    r.hi = a.hi + carry;
    if (r.hi < a.hi) {
        flag_err(err_flags, 1U);
    }
    return r;
}

inline bool u128_gt(u128_t a, u128_t b) {
    return (a.hi > b.hi) || ((a.hi == b.hi) && (a.lo > b.lo));
}

inline bool u128_lt(u128_t a, u128_t b) {
    return (a.hi < b.hi) || ((a.hi == b.hi) && (a.lo < b.lo));
}

/* Precondition: a >= b */
inline u128_t u128_sub(u128_t a, u128_t b) {
    u128_t r;
    uint64_t borrow = (a.lo < b.lo) ? 1ULL : 0ULL;
    r.lo = a.lo - b.lo;
    r.hi = a.hi - b.hi - borrow;
    return r;
}

inline u128_t u128_shl(u128_t a, uint32_t s) {
    u128_t r;
    if (s == 0U) {
        return a;
    } else if (s < 64U) {
        r.hi = (a.hi << s) | (a.lo >> (64U - s));
        r.lo = a.lo << s;
    } else if (s < 128U) {
        r.hi = a.lo << (s - 64U);
        r.lo = 0ULL;
    } else {
        r.hi = 0ULL;
        r.lo = 0ULL;
    }
    return r;
}

/*
 * Exact unsigned 128-bit by 64-bit division returning 64-bit quotient & remainder.
 * Precondition: `den > 0` and `num.hi < den` (so quotient fits in `uint64_t`).
 * Uses native hardware 64-bit division when `num.hi == 0` and exact unsigned
 * base-2^32 Knuth division (Hacker's Delight `divlu`, pure unsigned `uint64_t`)
 * when `0 < num.hi < den`. Bit-for-bit identical to Lean `Nat.div` / `Nat.mod`.
 */
inline uint64_t u128_divmod64(u128_t num, uint64_t den, thread uint64_t *rem_out,
                              device atomic_uint *err_flags) {
    if (den == 0ULL) {
        flag_err(err_flags, 4U);
        *rem_out = 0ULL;
        return 0ULL;
    }
    if (num.hi == 0ULL) {
        uint64_t q = num.lo / den;
        *rem_out = num.lo - q * den;
        return q;
    }
    if (num.hi >= den) {
        flag_err(err_flags, 1U);
        uint64_t rem = num.hi;
        uint64_t quot = 0ULL;
        for (uint32_t i = 0U; i < 64U; ++i) {
            uint64_t top_bit = (num.lo >> (63U - i)) & 1ULL;
            uint64_t rem_msb = rem >> 63U;
            rem = (rem << 1U) | top_bit;
            quot <<= 1U;
            if (rem_msb != 0ULL || rem >= den) {
                rem -= den;
                quot |= 1ULL;
            }
        }
        *rem_out = rem;
        return quot;
    }
    /* Exact Knuth 2-digit base-2^32 division for `0 < num.hi < den` (pure unsigned `uint64_t`) */
    uint32_t s = (uint32_t)clz(den);
    uint64_t dn = den << s;
    uint64_t dn1 = dn >> 32U;
    uint64_t dn0 = dn & 0xFFFFFFFFULL;
    uint64_t un64 = (s == 0U) ? num.hi : ((num.hi << s) | (num.lo >> (64U - s)));
    uint64_t un10 = num.lo << s;
    uint64_t un1 = un10 >> 32U;
    uint64_t un0 = un10 & 0xFFFFFFFFULL;
    const uint64_t base32 = (1ULL << 32U);

    uint64_t q1 = un64 / dn1;
    uint64_t rhat = un64 - q1 * dn1;
    while (q1 >= base32 || (q1 * dn0 > ((rhat << 32U) | un1))) {
        q1 -= 1ULL;
        rhat += dn1;
        if (rhat >= base32) break;
    }
    uint64_t un21 = (un64 << 32U) + un1 - q1 * dn;

    uint64_t q0 = un21 / dn1;
    rhat = un21 - q0 * dn1;
    while (q0 >= base32 || (q0 * dn0 > ((rhat << 32U) | un0))) {
        q0 -= 1ULL;
        rhat += dn1;
        if (rhat >= base32) break;
    }
    *rem_out = ((un21 << 32U) + un0 - q0 * dn) >> s;
    return (q1 << 32U) | q0;
}

/* Exact `Numerical.Entry001` nearest-integer division `round(num / den)` for 128/64. */
inline uint64_t u128_round_div64(u128_t num, uint64_t den, device atomic_uint *err_flags) {
    uint64_t rem = 0ULL;
    uint64_t q = u128_divmod64(num, den, &rem, err_flags);
    /* Check `2 * rem >= den` without overflow: `rem >= den - rem` */
    if (rem >= (den - rem)) {
        if (q == 0xFFFFFFFFFFFFFFFFULL) {
            flag_err(err_flags, 1U);
        }
        q += 1ULL;
    }
    return q;
}

/* Exact `roundDivPow2(shift, val128)` matching `UnisonV2.Core.DyadicCarrier.roundDivPow2`. */
inline uint64_t u128_round_div_pow2(u128_t val, uint32_t shift, device atomic_uint *err_flags) {
    if (shift == 0U) {
        if (val.hi != 0ULL) {
            flag_err(err_flags, 1U);
        }
        return val.lo;
    }
    uint64_t q_lo = 0ULL;
    uint64_t q_hi = 0ULL;
    bool round_up = false;
    if (shift < 64U) {
        q_lo = (val.lo >> shift) | (val.hi << (64U - shift));
        q_hi = val.hi >> shift;
        uint64_t half_bit = 1ULL << (shift - 1U);
        uint64_t rem_mask = (1ULL << shift) - 1ULL;
        round_up = ((val.lo & rem_mask) >= half_bit);
    } else if (shift == 64U) {
        q_lo = val.hi;
        q_hi = 0ULL;
        round_up = (val.lo >= (1ULL << 63U));
    } else if (shift < 128U) {
        uint32_t s2 = shift - 64U;
        q_lo = val.hi >> s2;
        q_hi = 0ULL;
        uint64_t half_hi = 1ULL << (s2 - 1U);
        uint64_t rem_hi = val.hi & ((1ULL << s2) - 1ULL);
        round_up = (rem_hi > half_hi) || ((rem_hi == half_hi) && true);
    } else {
        return 0ULL;
    }
    if (round_up) {
        q_lo += 1ULL;
        if (q_lo == 0ULL) {
            q_hi += 1ULL;
        }
    }
    if (q_hi != 0ULL) {
        flag_err(err_flags, 1U);
    }
    return q_lo;
}


/* Exact 128-bit ceiling division by 2^shift (`ceilDivPow2`), returning full u128_t (zero truncation). */
inline u128_t u128_ceil_div_pow2_128(u128_t val, uint32_t shift) {
    if (shift == 0U) return val;
    u128_t q;
    if (shift < 64U) {
        uint64_t mask = (1ULL << shift) - 1ULL;
        bool has_rem = ((val.lo & mask) != 0ULL);
        q.lo = (val.lo >> shift) | (val.hi << (64U - shift));
        q.hi = val.hi >> shift;
        if (has_rem) {
            q.lo += 1ULL;
            if (q.lo == 0ULL) q.hi += 1ULL;
        }
        return q;
    } else if (shift == 64U) {
        q.lo = val.hi + ((val.lo != 0ULL) ? 1ULL : 0ULL);
        q.hi = (q.lo < val.hi) ? 1ULL : 0ULL;
        return q;
    } else if (shift < 128U) {
        uint32_t s2 = shift - 64U;
        uint64_t mask = (1ULL << s2) - 1ULL;
        bool has_rem = ((val.hi & mask) != 0ULL) || (val.lo != 0ULL);
        q.lo = val.hi >> s2;
        q.hi = 0ULL;
        if (has_rem) q.lo += 1ULL;
        return q;
    } else {
        q.hi = 0ULL;
        q.lo = (val.hi != 0ULL || val.lo != 0ULL) ? 1ULL : 0ULL;
        return q;
    }
}

/* Exact pure-unsigned 128-bit floor integer root: bit-for-bit identical to Lean `natIntRootAux 64`. */
inline uint64_t u128_int_root(u128_t n) {
    if (n.hi == 0ULL && n.lo == 0ULL) return 0ULL;
    uint32_t top_bit = (n.hi != 0ULL) ? (127U - (uint32_t)clz(n.hi)) : (63U - (uint32_t)clz(n.lo));
    uint32_t start_sh = top_bit >> 1U;
    uint64_t r = 0ULL;
    for (uint32_t i = 0U; i <= start_sh; ++i) {
        uint32_t sh = start_sh - i;
        uint64_t cand = r | (1ULL << sh);
        u128_t sq = u128_mul64(cand, cand);
        if (!u128_gt(sq, n)) r = cand;
    }
    return r;
}

/* Exact pure-unsigned ceiling integer root: bit-for-bit identical to Lean `natCeilIntRootAux 64`. */
inline uint64_t u128_ceil_int_root(u128_t n, device atomic_uint *err_flags) {
    uint64_t r = u128_int_root(n);
    u128_t sq = u128_mul64(r, r);
    if (u128_lt(sq, n)) {
        if (r == 0xFFFFFFFFFFFFFFFFULL) flag_err(err_flags, 1U);
        r += 1ULL;
    }
    return r;
}

/* Exact 128-bit ceiling division by positive uint64_t `d`: bit-for-bit identical to Lean `ceilDivNat`. */
inline u128_t u128_ceil_div64_128(u128_t n, uint64_t d, device atomic_uint *err_flags) {
    if (d == 0ULL) {
        flag_err(err_flags, 4U);
        return u128_zero();
    }
    if ((d & (d - 1ULL)) == 0ULL) {
        uint32_t sh = 63U - (uint32_t)clz(d);
        return u128_ceil_div_pow2_128(n, sh);
    }
    uint64_t q_hi = n.hi / d;
    uint64_t rem_hi = n.hi - q_hi * d;
    u128_t low_part;
    low_part.hi = rem_hi;
    low_part.lo = n.lo;
    uint64_t rem_lo = 0ULL;
    uint64_t q_lo = u128_divmod64(low_part, d, &rem_lo, err_flags);
    if (rem_lo != 0ULL) {
        q_lo += 1ULL;
        if (q_lo == 0ULL) q_hi += 1ULL;
    }
    u128_t out;
    out.hi = q_hi;
    out.lo = q_lo;
    return out;
}

/* Exact `ceilDivPow2(shift, val128)` matching `UnisonV2.Core.Learning.ceilDivPow2`. */
inline uint64_t u128_ceil_div_pow2(u128_t val, uint32_t shift, device atomic_uint *err_flags) {
    if (shift == 0U) {
        if (val.hi != 0ULL) {
            flag_err(err_flags, 1U);
        }
        return val.lo;
    }
    uint64_t q_lo = 0ULL;
    uint64_t q_hi = 0ULL;
    bool has_rem = false;
    if (shift < 64U) {
        q_lo = (val.lo >> shift) | (val.hi << (64U - shift));
        q_hi = val.hi >> shift;
        uint64_t rem_mask = (1ULL << shift) - 1ULL;
        has_rem = ((val.lo & rem_mask) != 0ULL);
    } else if (shift == 64U) {
        q_lo = val.hi;
        q_hi = 0ULL;
        has_rem = (val.lo != 0ULL);
    } else if (shift < 128U) {
        uint32_t s2 = shift - 64U;
        q_lo = val.hi >> s2;
        q_hi = 0ULL;
        uint64_t rem_mask = (1ULL << s2) - 1ULL;
        has_rem = ((val.hi & rem_mask) != 0ULL) || (val.lo != 0ULL);
    } else {
        return ((val.lo != 0ULL) || (val.hi != 0ULL)) ? 1ULL : 0ULL;
    }
    if (has_rem) {
        if (q_lo == 0xFFFFFFFFFFFFFFFFULL) {
            q_lo = 0ULL;
            q_hi += 1ULL;
        } else {
            q_lo += 1ULL;
        }
    }
    if (q_hi != 0ULL) {
        flag_err(err_flags, 1U);
    }
    return q_lo;
}

inline dp64_t dp64_unpack(uint64_t word, device atomic_uint *err_flags) {
    dp64_t x;
    if (word == 0ULL) {
        x.present = 0U;
        x.dir = 0U;
        x.mag = 0ULL;
        return x;
    }
    if (word == UNISON_SIGN64) {
        flag_err(err_flags, 2U);
        x.present = 0U;
        x.dir = 0U;
        x.mag = 0ULL;
        return x;
    }
    x.present = 1U;
    x.dir = (word >= UNISON_SIGN64) ? 1U : 0U;
    x.mag = word & UNISON_MAG64;
    return x;
}

inline uint64_t dp64_pack_checked(uint32_t dir, uint64_t mag, device atomic_uint *err_flags) {
    if (mag == 0ULL) {
        return 0ULL;
    }
    if (mag >= UNISON_SIGN64) {
        flag_err(err_flags, 1U);
        return (dir != 0U) ? (UNISON_SIGN64 | UNISON_MAG64) : UNISON_MAG64;
    }
    return (dir != 0U) ? (UNISON_SIGN64 | mag) : mag;
}

inline uint64_t dp64_opposite(uint64_t word, device atomic_uint *err_flags) {
    dp64_t x = dp64_unpack(word, err_flags);
    if (x.present == 0U) {
        return 0ULL;
    }
    return dp64_pack_checked(1U - x.dir, x.mag, err_flags);
}

inline acc128_t acc128_empty() {
    acc128_t a;
    a.held = u128_zero();
    a.ret = u128_zero();
    return a;
}

inline void acc128_add_u128(thread acc128_t &acc, uint32_t dir, u128_t mag,
                            device atomic_uint *err_flags) {
    if (dir == 0U) {
        acc.held = u128_add(acc.held, mag, err_flags);
    } else {
        acc.ret = u128_add(acc.ret, mag, err_flags);
    }
}

inline void acc128_add_u64(thread acc128_t &acc, uint32_t dir, uint64_t mag,
                           device atomic_uint *err_flags) {
    if (dir == 0U) {
        acc.held = u128_add_u64(acc.held, mag, err_flags);
    } else {
        acc.ret = u128_add_u64(acc.ret, mag, err_flags);
    }
}

inline uint64_t acc128_resolve_shift(acc128_t acc, uint32_t shift,
                                     device atomic_uint *err_flags) {
    if (u128_gt(acc.held, acc.ret)) {
        u128_t diff = u128_sub(acc.held, acc.ret);
        uint64_t mag = u128_round_div_pow2(diff, shift, err_flags);
        return dp64_pack_checked(0U, mag, err_flags);
    } else if (u128_gt(acc.ret, acc.held)) {
        u128_t diff = u128_sub(acc.ret, acc.held);
        uint64_t mag = u128_round_div_pow2(diff, shift, err_flags);
        return dp64_pack_checked(1U, mag, err_flags);
    }
    return 0ULL;
}

inline uint64_t dp64_add(uint64_t wa, uint64_t wb, device atomic_uint *err_flags) {
    dp64_t a = dp64_unpack(wa, err_flags);
    dp64_t b = dp64_unpack(wb, err_flags);
    if (a.present == 0U) return wb;
    if (b.present == 0U) return wa;
    if (a.dir == b.dir) {
        uint64_t s = a.mag + b.mag;
        if (s < a.mag || s >= UNISON_SIGN64) {
            flag_err(err_flags, 1U);
        }
        return dp64_pack_checked(a.dir, s, err_flags);
    }
    if (a.mag > b.mag) {
        return dp64_pack_checked(a.dir, a.mag - b.mag, err_flags);
    } else if (b.mag > a.mag) {
        return dp64_pack_checked(b.dir, b.mag - a.mag, err_flags);
    }
    return 0ULL;
}

inline uint64_t dp64_mul(uint64_t wa, uint64_t wb, device atomic_uint *err_flags) {
    dp64_t a = dp64_unpack(wa, err_flags);
    dp64_t b = dp64_unpack(wb, err_flags);
    if (a.present == 0U || b.present == 0U) return 0ULL;
    u128_t p = u128_mul64(a.mag, b.mag);
    uint64_t m = u128_round_div_pow2(p, UNISON_B, err_flags);
    return dp64_pack_checked(a.dir ^ b.dir, m, err_flags);
}

/* Exact `UnisonV2.Core.FoldPartition.ceilDyadic` */
inline ceil_int_t dp64_ceil_int(uint64_t w, device atomic_uint *err_flags) {
    dp64_t x = dp64_unpack(w, err_flags);
    ceil_int_t c;
    if (x.present == 0U) {
        c.dir = 0U;
        c.mag = 0ULL;
        return c;
    }
    if (x.dir == 0U) {
        c.dir = 0U;
        c.mag = (x.mag + UNISON_UNIT - 1ULL) >> UNISON_B;
    } else {
        c.dir = 1U;
        c.mag = x.mag >> UNISON_B;
    }
    return c;
}

inline bool ceil_int_lt(ceil_int_t a, ceil_int_t b) {
    if (a.dir == 1U && b.dir == 0U) {
        return (a.mag > 0ULL) || (b.mag > 0ULL);
    }
    if (a.dir == 0U && b.dir == 1U) {
        return false;
    }
    if (a.dir == 0U) {
        return a.mag < b.mag;
    }
    return b.mag < a.mag;
}

/* Exact `UnisonV2.Core.FoldPartition.gapFromCeil` -> returns `(q, r_mag)` */
inline void gap_from_ceil(ceil_int_t M, uint64_t ws, thread uint64_t *q_out,
                          thread uint64_t *r_out, device atomic_uint *err_flags) {
    acc128_t acc = acc128_empty();
    if (M.mag != 0ULL) {
        u128_t m_scaled = u128_mul64(M.mag, UNISON_UNIT);
        acc128_add_u128(acc, M.dir, m_scaled, err_flags);
    }
    dp64_t s = dp64_unpack(ws, err_flags);
    if (s.present != 0U) {
        acc128_add_u64(acc, 1U - s.dir, s.mag, err_flags);
    }
    if (u128_gt(acc.held, acc.ret)) {
        u128_t g = u128_sub(acc.held, acc.ret);
        *r_out = g.lo & UNISON_MASK_B;
        *q_out = (g.lo >> UNISON_B) | (g.hi << (64U - UNISON_B));
    } else {
        *q_out = 0ULL;
        *r_out = 0ULL;
    }
}

/* Exact `UnisonV2.Core.FoldPartition.psiFQ40` for `B = 24` */
inline uint64_t psi_f_q40(uint64_t q, uint64_t r_mag, device atomic_uint *err_flags) {
    if (q > 40ULL) {
        return 0ULL;
    }
    uint32_t sh = (uint32_t)(88ULL - q);
    u128_t num = u128_shl(u128_from_u64(3ULL), sh);
    uint64_t den = (3ULL << 48U) + (r_mag << 25U) + (r_mag * r_mag);
    return u128_round_div64(num, den, err_flags);
}

/* Exact `UnisonV2.Core.FoldPartition.rhoDyadicMag` for `B = 24` */
inline uint64_t rho_dyadic_mag(uint64_t r_mag, device atomic_uint *err_flags) {
    /* num = 2 * 2^24 * (2^24 + r_mag) * 2^24 = (2^24 + r_mag) << 49 */
    u128_t num = u128_shl(u128_from_u64(UNISON_UNIT + r_mag), 49U);
    uint64_t den = (3ULL << 48U) + (r_mag << 25U) + (r_mag * r_mag);
    return u128_round_div64(num, den, err_flags);
}

inline uint32_t bit_floor_log2_u64(uint64_t n) {
    if (n < 2ULL) return 0U;
    return 63U - (uint32_t)clz(n);
}

/* Preserve the order and bitFloorLog2 fuel of FoldPartition.lean (B=24, V=2623).
 * Input denominator plus numerator is below 2^53. 8 limbs suffice for all
 * intermediate products before reducing, including a maximum right shift of 80. */
struct logwide_t { uint64_t limb[8]; };

inline logwide_t lw_word(uint64_t x) {
    logwide_t a;
    a.limb[0]=x;
    for (uint32_t i=1U;i<8U;i++) a.limb[i]=0ULL;
    return a;
}
inline logwide_t lw_mul(logwide_t a, uint64_t m, device atomic_uint *errors) {
    logwide_t r;
    uint64_t carry=0ULL;
    for (uint32_t i=0U;i<8U;i++) {
        uint64_t t=a.limb[i]*m+carry;
        carry=mulhi(a.limb[i],m)+((t<carry)?1ULL:0ULL);
        r.limb[i]=t;
    }
    if (carry) flag_err(errors,1U);
    return r;
}
inline bool lw_gt(logwide_t a, logwide_t b) {
    for (uint32_t i=8U;i>0U;--i) {
        uint64_t x=a.limb[i-1U],y=b.limb[i-1U];
        if (x!=y) return x>y;
    }
    return false;
}
inline uint32_t lw_log(logwide_t a) {
    for (uint32_t i=8U;i>0U;--i) {
        uint64_t w=a.limb[i-1U];
        if (w) return (i-1U)*64U + 63U - (uint32_t)clz(w);
    }
    return 0U;
}
inline uint64_t lw_at(logwide_t a, uint32_t shift) {
    uint32_t i=shift>>6U, s=shift&63U;
    if (i>=8U) return 0ULL;
    uint64_t w=a.limb[i]>>s;
    if (s && i+1U<8U) w|=a.limb[i+1U]<<(64U-s);
    return w;
}
inline logwide_t lw_reduce(logwide_t a, uint32_t shift, uint64_t carry, device atomic_uint *errors) {
    logwide_t r;
    for (uint32_t i=0U;i<8U;++i) {
        uint64_t w=lw_at(a,shift+64U*i);
        r.limb[i]=w+carry;
        carry=(r.limb[i]<w)?1ULL:0ULL;
    }
    if (carry) flag_err(errors,1U);
    return r;
}
/* Keep the highest 63 bits of the denominator for a trial quotient. The
 * full-width product distinguishes q from q+1 without any rounded division. */
inline uint64_t lw_div(logwide_t a, logwide_t b, device atomic_uint *errors) {
    uint32_t top=lw_log(b);
    uint32_t s=top>62U?top-62U:0U;
    u128_t v;
    v.lo=lw_at(a,s);
    v.hi=lw_at(a,s+64U);
    uint64_t rem=0ULL;
    uint64_t q=u128_divmod64(v,lw_at(b,s),&rem,errors);
    if (s && lw_gt(lw_mul(b,q,errors),a)) --q;
    return q;
}
inline void ln_unit_interval_q40(uint64_t num, uint64_t den,
                                 thread uint64_t *lo_out, thread uint64_t *hi_out,
                                 device atomic_uint *err_flags) {
    *lo_out=0ULL; *hi_out=0ULL;
    if (num<=den) return;
    if (!den || den>=(1ULL<<53U) || num>=(1ULL<<53U) || num+den>=(1ULL<<53U) || num>2ULL*den) {
        flag_err(err_flags,1U); return;
    }
    uint64_t zn=num-den,zd=num+den,total=0ULL;
    logwide_t a=lw_word(zn), b=lw_word(zd);
    for (uint32_t k=0U;k<14U;++k) {
        total+=lw_div(lw_mul(a,1ULL<<49U,err_flags),lw_mul(b,2ULL*k+1ULL,err_flags),err_flags);
        a=lw_mul(lw_mul(a,zn,err_flags),zn,err_flags);
        b=lw_mul(lw_mul(b,zd,err_flags),zd,err_flags);
        if (lw_gt(b,lw_word(1ULL<<48U))) {
            uint32_t sh=min(128U,lw_log(b))-48U;
            a=lw_reduce(a,sh,1ULL,err_flags);
            b=lw_reduce(b,sh,0ULL,err_flags);
        }
    }
    uint64_t tail=lw_div(lw_mul(a,9ULL<<48U,err_flags),lw_mul(b,116ULL,err_flags),err_flags)+1ULL;
    *lo_out=total>>8U;
    *hi_out=(total+14ULL+tail+255ULL)>>8U;
}

/* Exact SFT-GLU coordinatewise `σ_F(gate) * up` (`UnisonV2.Core.Block.sftGluCoord`) */
inline uint64_t sft_glu_coord(uint64_t wg, uint64_t wu, device atomic_uint *err_flags) {
    dp64_t u = dp64_unpack(wu, err_flags);
    if (u.present == 0U) return 0ULL;
    dp64_t g = dp64_unpack(wg, err_flags);
    uint64_t s_num = 1ULL;
    uint64_t s_den = 2ULL;
    if (g.present != 0U) {
        s_num = (g.dir == 0U) ? (UNISON_UNIT + g.mag) : UNISON_UNIT;
        s_den = (UNISON_UNIT << 1U) + g.mag;
    }
    u128_t num = u128_mul64(s_num, u.mag);
    uint64_t mag = u128_round_div64(num, s_den, err_flags);
    return dp64_pack_checked(u.dir, mag, err_flags);
}

/* Exact SFT-GLU complement ratio derivative `σ_F'(g) = 2^(2B) / (2*2^B + |g|)^2` at scale `2^B` */
inline uint64_t sft_glu_sigma_deriv_mag(uint64_t wg, device atomic_uint *err_flags) {
    dp64_t g = dp64_unpack(wg, err_flags);
    uint64_t m = (g.present != 0U) ? g.mag : 0ULL;
    /* num = 2^(3B) = 2^72, den = (2*2^24 + m)^2 */
    uint64_t d1 = (UNISON_UNIT << 1U) + m;
    u128_t den128 = u128_mul64(d1, d1);
    if (den128.hi != 0ULL) {
        /* |g| > 2^32 - 2^25 => derivative < 2^-40, rounds cleanly to 0 in B=24 */
        return 0ULL;
    }
    u128_t num = u128_shl(u128_from_u64(1ULL), 72U);
    return u128_round_div64(num, den128.lo, err_flags);
}

/* ============================================================================
 * TIER-1 LIVE DIFFERENTIAL AUDIT KERNELS (Directly Matched Against unison_v2_lean)
 * ============================================================================ */

kernel void audit_fused_inner(
    device const uint64_t *xs        [[buffer(0)]],
    device const uint64_t *ys        [[buffer(1)]],
    device uint64_t       *out_buf   [[buffer(2)]], /* [held_lo, held_hi, ret_lo, ret_hi, packed_out] */
    device const uint32_t *cfg       [[buffer(3)]], /* [N, use_u32_fast] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid != 0U) return;
    uint32_t N = cfg[0];
    uint32_t use_fast = cfg[1];
    acc128_t acc = acc128_empty();

    for (uint32_t i = 0U; i < N; ++i) {
        dp64_t a = dp64_unpack(xs[i], err_flags);
        dp64_t b = dp64_unpack(ys[i], err_flags);
        if (a.present != 0U && b.present != 0U) {
            uint32_t dir = a.dir ^ b.dir;
            if (use_fast != 0U && a.mag < UNISON_SIGN32 && b.mag < UNISON_SIGN32) {
                uint64_t p = a.mag * b.mag;
                acc128_add_u64(acc, dir, p, err_flags);
            } else {
                u128_t p = u128_mul64(a.mag, b.mag);
                acc128_add_u128(acc, dir, p, err_flags);
            }
        }
    }
    out_buf[0] = acc.held.lo;
    out_buf[1] = acc.held.hi;
    out_buf[2] = acc.ret.lo;
    out_buf[3] = acc.ret.hi;
    out_buf[4] = acc128_resolve_shift(acc, UNISON_B, err_flags);
}

kernel void audit_rotate_pair(
    device const uint64_t *inp       [[buffer(0)]], /* [re, im, x0, x1] */
    device uint64_t       *out_buf   [[buffer(1)]], /* [out0, out1] */
    device atomic_uint    *err_flags [[buffer(2)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid != 0U) return;
    uint64_t re = inp[0];
    uint64_t im = inp[1];
    uint64_t x0 = inp[2];
    uint64_t x1 = inp[3];
    uint64_t im_opp = dp64_opposite(im, err_flags);

    /* out0 = re*x0 + (-im)*x1 */
    acc128_t a0 = acc128_empty();
    dp64_t dr = dp64_unpack(re, err_flags);
    dp64_t di = dp64_unpack(im, err_flags);
    dp64_t dio = dp64_unpack(im_opp, err_flags);
    dp64_t d0 = dp64_unpack(x0, err_flags);
    dp64_t d1 = dp64_unpack(x1, err_flags);
    if (dr.present && d0.present) acc128_add_u128(a0, dr.dir ^ d0.dir, u128_mul64(dr.mag, d0.mag), err_flags);
    if (dio.present && d1.present) acc128_add_u128(a0, dio.dir ^ d1.dir, u128_mul64(dio.mag, d1.mag), err_flags);

    /* out1 = im*x0 + re*x1 */
    acc128_t a1 = acc128_empty();
    if (di.present && d0.present) acc128_add_u128(a1, di.dir ^ d0.dir, u128_mul64(di.mag, d0.mag), err_flags);
    if (dr.present && d1.present) acc128_add_u128(a1, dr.dir ^ d1.dir, u128_mul64(dr.mag, d1.mag), err_flags);

    out_buf[0] = acc128_resolve_shift(a0, UNISON_B, err_flags);
    out_buf[1] = acc128_resolve_shift(a1, UNISON_B, err_flags);
}

kernel void audit_partition_surprisal_grad(
    device const uint64_t *scores    [[buffer(0)]],
    device uint64_t       *meta_out  [[buffer(1)]], /* [M_dir, M_mag, zQ40, surp_lo, surp_hi] */
    device uint64_t       *probs_out [[buffer(2)]],
    device uint64_t       *grads_out [[buffer(3)]],
    device const uint32_t *cfg       [[buffer(4)]], /* [N, target_idx] */
    device atomic_uint    *err_flags [[buffer(5)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid != 0U) return;
    uint32_t N = cfg[0];
    uint32_t target = cfg[1];
    if (N == 0U) return;

    ceil_int_t M = dp64_ceil_int(scores[0], err_flags);
    for (uint32_t i = 1U; i < N; ++i) {
        ceil_int_t ci = dp64_ceil_int(scores[i], err_flags);
        if (ceil_int_lt(M, ci)) M = ci;
    }

    uint64_t zQ40 = 0ULL;
    for (uint32_t i = 0U; i < N; ++i) {
        uint64_t q = 0ULL;
        uint64_t r = 0ULL;
        gap_from_ceil(M, scores[i], &q, &r, err_flags);
        uint64_t m = psi_f_q40(q, r, err_flags);
        probs_out[i] = m; /* temporary store Q40 mass */
        zQ40 += m;
    }

    for (uint32_t i = 0U; i < N; ++i) {
        uint64_t m = probs_out[i];
        uint64_t p_mag = 0ULL;
        if (zQ40 != 0ULL) {
            u128_t num = u128_shl(u128_from_u64(m), UNISON_B);
            p_mag = u128_round_div64(num, zQ40, err_flags);
        }
        probs_out[i] = p_mag;

        uint64_t q = 0ULL;
        uint64_t r = 0ULL;
        gap_from_ceil(M, scores[i], &q, &r, err_flags);
        uint64_t rho = rho_dyadic_mag(r, err_flags);
        if (i == target) {
            uint64_t diff = (p_mag < UNISON_UNIT) ? (UNISON_UNIT - p_mag) : 0ULL;
            uint64_t gm = u128_round_div_pow2(u128_mul64(diff, rho), UNISON_B, err_flags);
            grads_out[i] = dp64_pack_checked(1U, gm, err_flags);
        } else {
            uint64_t gm = u128_round_div_pow2(u128_mul64(p_mag, rho), UNISON_B, err_flags);
            grads_out[i] = dp64_pack_checked(0U, gm, err_flags);
        }
    }

    /* Range-reduced surprisal Q40 */
    uint64_t qy = 0ULL;
    uint64_t ry = 0ULL;
    uint64_t ts = (target < N) ? scores[target] : 0ULL;
    gap_from_ceil(M, ts, &qy, &ry, err_flags);
    uint64_t poly_den = 3ULL << 48U;
    uint64_t poly_num = poly_den + (ry << 25U) + (ry * ry);
    /* Scale poly_num/poly_den down by 2^20 so z^2 stays in 64 bits? Wait: test exact match! */
    uint64_t p_lo = 0ULL;
    uint64_t p_hi = 0ULL;
    ln_unit_interval_q40(poly_num, poly_den, &p_lo, &p_hi, err_flags);

    uint64_t surp_lo = 0ULL;
    uint64_t surp_hi = 0ULL;
    if (zQ40 != 0ULL) {
        uint32_t b = bit_floor_log2_u64(zQ40);
        uint64_t m_lo = 0ULL;
        uint64_t m_hi = 0ULL;
        ln_unit_interval_q40(zQ40, (1ULL << b), &m_lo, &m_hi, err_flags);
        if (b >= 40U) {
            uint64_t eZ = (uint64_t)(b - 40U);
            surp_lo = (qy + eZ) * UNISON_LN2_Q40_LO + p_lo + m_lo;
            surp_hi = (qy + eZ) * UNISON_LN2_Q40_HI + p_hi + m_hi;
        } else {
            uint64_t sh = (uint64_t)(40U - b);
            uint64_t pos_lo = qy * UNISON_LN2_Q40_LO + p_lo + m_lo;
            uint64_t pos_hi = qy * UNISON_LN2_Q40_HI + p_hi + m_hi;
            surp_lo = (pos_lo > sh * UNISON_LN2_Q40_HI) ? (pos_lo - sh * UNISON_LN2_Q40_HI) : 0ULL;
            surp_hi = (pos_hi > sh * UNISON_LN2_Q40_LO) ? (pos_hi - sh * UNISON_LN2_Q40_LO) : 0ULL;
        }
    }

    meta_out[0] = (uint64_t)M.dir;
    meta_out[1] = M.mag;
    meta_out[2] = zQ40;
    meta_out[3] = surp_lo;
    meta_out[4] = surp_hi;
}

kernel void audit_normalize(
    device const uint64_t *xs        [[buffer(0)]],
    device const uint64_t *gammas    [[buffer(1)]],
    device uint64_t       *ys        [[buffer(2)]],
    device const uint32_t *cfg       [[buffer(3)]], /* [d] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid != 0U) return;
    uint32_t d = cfg[0];
    if (d == 0U) return;

    acc128_t acc = acc128_empty();
    for (uint32_t i = 0U; i < d; ++i) {
        dp64_t x = dp64_unpack(xs[i], err_flags);
        if (x.present) acc128_add_u64(acc, x.dir, x.mag, err_flags);
    }
    uint64_t mean_w = 0ULL;
    if (u128_gt(acc.held, acc.ret)) {
        u128_t diff = u128_sub(acc.held, acc.ret);
        mean_w = dp64_pack_checked(0U, u128_round_div64(diff, (uint64_t)d, err_flags), err_flags);
    } else if (u128_gt(acc.ret, acc.held)) {
        u128_t diff = u128_sub(acc.ret, acc.held);
        mean_w = dp64_pack_checked(1U, u128_round_div64(diff, (uint64_t)d, err_flags), err_flags);
    }
    uint64_t neg_mean = dp64_opposite(mean_w, err_flags);

    uint64_t sum_abs = 0ULL;
    for (uint32_t i = 0U; i < d; ++i) {
        uint64_t dep = dp64_add(xs[i], neg_mean, err_flags);
        ys[i] = dep;
        dp64_t du = dp64_unpack(dep, err_flags);
        if (du.present) sum_abs += du.mag;
    }

    if (sum_abs < (uint64_t)d) {
        for (uint32_t i = 0U; i < d; ++i) ys[i] = 0ULL;
        return;
    }
    uint64_t scale = ((uint64_t)d) << UNISON_B;
    for (uint32_t i = 0U; i < d; ++i) {
        dp64_t du = dp64_unpack(ys[i], err_flags);
        if (du.present == 0U) {
            ys[i] = 0ULL;
        } else {
            u128_t num = u128_mul64(du.mag, scale);
            uint64_t nm = u128_round_div64(num, sum_abs, err_flags);
            uint64_t normed = dp64_pack_checked(du.dir, nm, err_flags);
            ys[i] = dp64_mul(normed, gammas[i], err_flags);
        }
    }
}

kernel void audit_sft_glu(
    device const uint64_t *gs        [[buffer(0)]],
    device const uint64_t *us        [[buffer(1)]],
    device uint64_t       *ys        [[buffer(2)]],
    device const uint32_t *cfg       [[buffer(3)]], /* [d] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint tid [[thread_position_in_grid]])
{
    uint32_t d = cfg[0];
    if (tid >= d) return;
    ys[tid] = sft_glu_coord(gs[tid], us[tid], err_flags);
}

kernel void audit_reentry_scan(
    device const uint64_t *ys        [[buffer(0)]],
    device uint64_t       *hs        [[buffer(1)]],
    device const uint32_t *cfg       [[buffer(2)]], /* [T] */
    device atomic_uint    *err_flags [[buffer(3)]],
    uint t [[thread_position_in_grid]])
{
    uint32_t T = cfg[0];
    if (t >= T) return;
    uint32_t start = (t + 1U > UNISON_B) ? (t + 1U - UNISON_B) : 0U;
    uint32_t len = (t + 1U) - start;
    acc128_t acc = acc128_empty();
    for (uint32_t k = 0U; k < len; ++k) {
        dp64_t y = dp64_unpack(ys[start + k], err_flags);
        if (y.present) {
            u128_t w = u128_shl(u128_from_u64(y.mag), k);
            acc128_add_u128(acc, y.dir, w, err_flags);
        }
    }
    hs[t] = acc128_resolve_shift(acc, len, err_flags);
}

/* ============================================================================
 * PRODUCTION TRAINING & INFERENCE KERNELS (Apple M3 Ultra Pure Unsigned)
 * ============================================================================ */

/* Batched Pre-LN `l1_normalize` forward (64-thread threadgroup per row, 100% bit-exact `acc128_t` reduction) */
kernel void prod_l1_norm_fwd(
    device const uint64_t *x         [[buffer(0)]], /* [N_rows, d] */
    device const uint64_t *gamma     [[buffer(1)]], /* [d]         */
    device uint64_t       *y_out     [[buffer(2)]], /* [N_rows, d] */
    device uint64_t       *y_raw_out [[buffer(3)]], /* [N_rows, d] pre-gamma for bwd */
    device uint64_t       *s_inv_out [[buffer(4)]], /* [N_rows] sum_abs for bwd */
    device const uint32_t *cfg       [[buffer(5)]], /* [N_rows, d] */
    device atomic_uint    *err_flags [[buffer(6)]],
    uint row [[threadgroup_position_in_grid]],
    uint lid [[thread_position_in_threadgroup]])
{
    uint32_t N_rows = cfg[0];
    uint32_t d = cfg[1];
    if (row >= N_rows) return;
    uint64_t base = (uint64_t)row * (uint64_t)d;

    threadgroup uint64_t s_hl[64];
    threadgroup uint64_t s_hh[64];
    threadgroup uint64_t s_rl[64];
    threadgroup uint64_t s_rh[64];
    threadgroup uint64_t s_abs[64];
    threadgroup uint64_t s_shared[2]; /* [0]=neg_mean, [1]=sum_abs */

    acc128_t acc = acc128_empty();
    for (uint32_t i = lid; i < d; i += 64U) {
        dp64_t xi = dp64_unpack(x[base + i], err_flags);
        if (xi.present) acc128_add_u64(acc, xi.dir, xi.mag, err_flags);
    }
    s_hl[lid] = acc.held.lo; s_hh[lid] = acc.held.hi;
    s_rl[lid] = acc.ret.lo;  s_rh[lid] = acc.ret.hi;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) {
            u128_t ha; ha.lo = s_hl[lid]; ha.hi = s_hh[lid];
            u128_t hb; hb.lo = s_hl[lid + s]; hb.hi = s_hh[lid + s];
            u128_t hs = u128_add(ha, hb, err_flags);
            s_hl[lid] = hs.lo; s_hh[lid] = hs.hi;

            u128_t ra; ra.lo = s_rl[lid]; ra.hi = s_rh[lid];
            u128_t rb; rb.lo = s_rl[lid + s]; rb.hi = s_rh[lid + s];
            u128_t rs = u128_add(ra, rb, err_flags);
            s_rl[lid] = rs.lo; s_rh[lid] = rs.hi;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    if (lid == 0U) {
        u128_t h_tot; h_tot.lo = s_hl[0]; h_tot.hi = s_hh[0];
        u128_t r_tot; r_tot.lo = s_rl[0]; r_tot.hi = s_rh[0];
        uint64_t mean_w = 0ULL;
        if (u128_gt(h_tot, r_tot)) {
            mean_w = dp64_pack_checked(0U, u128_round_div64(u128_sub(h_tot, r_tot), (uint64_t)d, err_flags), err_flags);
        } else if (u128_gt(r_tot, h_tot)) {
            mean_w = dp64_pack_checked(1U, u128_round_div64(u128_sub(r_tot, h_tot), (uint64_t)d, err_flags), err_flags);
        }
        s_shared[0] = dp64_opposite(mean_w, err_flags);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    uint64_t neg_mean = s_shared[0];

    uint64_t local_abs = 0ULL;
    for (uint32_t i = lid; i < d; i += 64U) {
        uint64_t dep = dp64_add(x[base + i], neg_mean, err_flags);
        y_raw_out[base + i] = dep;
        dp64_t du = dp64_unpack(dep, err_flags);
        if (du.present) local_abs += du.mag;
    }
    s_abs[lid] = local_abs;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) s_abs[lid] += s_abs[lid + s];
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    uint64_t sum_abs = s_abs[0];
    if (lid == 0U) s_inv_out[row] = sum_abs;

    if (sum_abs < (uint64_t)d) {
        for (uint32_t i = lid; i < d; i += 64U) {
            y_raw_out[base + i] = 0ULL;
            y_out[base + i] = 0ULL;
        }
        return;
    }
    uint64_t scale = ((uint64_t)d) << UNISON_B;
    for (uint32_t i = lid; i < d; i += 64U) {
        dp64_t du = dp64_unpack(y_raw_out[base + i], err_flags);
        if (du.present == 0U) {
            y_raw_out[base + i] = 0ULL;
            y_out[base + i] = 0ULL;
        } else {
            uint64_t nm = u128_round_div64(u128_mul64(du.mag, scale), sum_abs, err_flags);
            uint64_t y_raw = dp64_pack_checked(du.dir, nm, err_flags);
            y_raw_out[base + i] = y_raw;
            y_out[base + i] = dp64_mul(y_raw, gamma[i], err_flags);
        }
    }
}

/* Exact rational L_1 norm backward (64-thread threadgroup per row, bit-exact `acc128_t` reductions) */
kernel void prod_l1_norm_bwd(
    device const uint64_t *dy        [[buffer(0)]], /* [N_rows, d] */
    device const uint64_t *y_raw     [[buffer(1)]], /* [N_rows, d] */
    device const uint64_t *gamma     [[buffer(2)]], /* [d]         */
    device const uint64_t *sum_abs_b [[buffer(3)]], /* [N_rows]    */
    device uint64_t       *dx_out    [[buffer(4)]], /* [N_rows, d] */
    device uint64_t       *dgamma_row[[buffer(5)]], /* [N_rows, d] per-row dgamma to reduce */
    device const uint32_t *cfg       [[buffer(6)]], /* [N_rows, d] */
    device atomic_uint    *err_flags [[buffer(7)]],
    uint row [[threadgroup_position_in_grid]],
    uint lid [[thread_position_in_threadgroup]])
{
    uint32_t N_rows = cfg[0];
    uint32_t d = cfg[1];
    if (row >= N_rows) return;
    uint64_t base = (uint64_t)row * (uint64_t)d;
    uint64_t sum_abs = sum_abs_b[row];

    if (sum_abs < (uint64_t)d) {
        for (uint32_t i = lid; i < d; i += 64U) {
            dx_out[base + i] = 0ULL;
            dgamma_row[base + i] = 0ULL;
        }
        return;
    }

    threadgroup uint64_t s_hl[64];
    threadgroup uint64_t s_hh[64];
    threadgroup uint64_t s_rl[64];
    threadgroup uint64_t s_rh[64];
    threadgroup uint64_t s_shared[2];

    /* dot_gy = (1/d) * sum_c (dy_raw_c * y_raw_c) */
    acc128_t dot_acc = acc128_empty();
    for (uint32_t i = lid; i < d; i += 64U) {
        uint64_t yr = y_raw[base + i];
        uint64_t dyi = dy[base + i];
        dgamma_row[base + i] = dp64_mul(dyi, yr, err_flags);
        uint64_t gy = dp64_mul(dyi, gamma[i], err_flags);
        dx_out[base + i] = gy; /* temp store dy_raw */
        dp64_t dgy = dp64_unpack(gy, err_flags);
        dp64_t dyr = dp64_unpack(yr, err_flags);
        if (dgy.present && dyr.present) {
            acc128_add_u128(dot_acc, dgy.dir ^ dyr.dir, u128_mul64(dgy.mag, dyr.mag), err_flags);
        }
    }
    s_hl[lid] = dot_acc.held.lo; s_hh[lid] = dot_acc.held.hi;
    s_rl[lid] = dot_acc.ret.lo;  s_rh[lid] = dot_acc.ret.hi;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) {
            u128_t ha; ha.lo = s_hl[lid]; ha.hi = s_hh[lid];
            u128_t hb; hb.lo = s_hl[lid + s]; hb.hi = s_hh[lid + s];
            u128_t hs = u128_add(ha, hb, err_flags);
            s_hl[lid] = hs.lo; s_hh[lid] = hs.hi;

            u128_t ra; ra.lo = s_rl[lid]; ra.hi = s_rh[lid];
            u128_t rb; rb.lo = s_rl[lid + s]; rb.hi = s_rh[lid + s];
            u128_t rs = u128_add(ra, rb, err_flags);
            s_rl[lid] = rs.lo; s_rh[lid] = rs.hi;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint64_t d_scale = ((uint64_t)d) << UNISON_B;
    if (lid == 0U) {
        u128_t h_tot; h_tot.lo = s_hl[0]; h_tot.hi = s_hh[0];
        u128_t r_tot; r_tot.lo = s_rl[0]; r_tot.hi = s_rh[0];
        uint64_t mean_dot = 0ULL;
        if (u128_gt(h_tot, r_tot)) {
            uint64_t m = u128_round_div64(u128_sub(h_tot, r_tot), d_scale, err_flags);
            mean_dot = dp64_pack_checked(0U, m, err_flags);
        } else if (u128_gt(r_tot, h_tot)) {
            uint64_t m = u128_round_div64(u128_sub(r_tot, h_tot), d_scale, err_flags);
            mean_dot = dp64_pack_checked(1U, m, err_flags);
        }
        s_shared[0] = mean_dot;
        s_shared[1] = dp64_opposite(mean_dot, err_flags);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    uint64_t mean_dot = s_shared[0];
    uint64_t neg_mean_dot = s_shared[1];

    /* h_i = (d * 2^B / sum_abs) * (dy_raw_i - sgn(y_raw_i) * mean_dot) */
    acc128_t h_sum = acc128_empty();
    for (uint32_t i = lid; i < d; i += 64U) {
        dp64_t dyr = dp64_unpack(y_raw[base + i], err_flags);
        uint64_t adj = dx_out[base + i];
        if (dyr.present) {
            uint64_t sub_term = (dyr.dir == 0U) ? neg_mean_dot : mean_dot;
            adj = dp64_add(adj, sub_term, err_flags);
        }
        dp64_t da = dp64_unpack(adj, err_flags);
        uint64_t hi = 0ULL;
        if (da.present) {
            uint64_t hm = u128_round_div64(u128_mul64(da.mag, d_scale), sum_abs, err_flags);
            hi = dp64_pack_checked(da.dir, hm, err_flags);
            acc128_add_u64(h_sum, da.dir, hm, err_flags);
        }
        dx_out[base + i] = hi;
    }
    s_hl[lid] = h_sum.held.lo; s_hh[lid] = h_sum.held.hi;
    s_rl[lid] = h_sum.ret.lo;  s_rh[lid] = h_sum.ret.hi;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) {
            u128_t ha; ha.lo = s_hl[lid]; ha.hi = s_hh[lid];
            u128_t hb; hb.lo = s_hl[lid + s]; hb.hi = s_hh[lid + s];
            u128_t hs = u128_add(ha, hb, err_flags);
            s_hl[lid] = hs.lo; s_hh[lid] = hs.hi;

            u128_t ra; ra.lo = s_rl[lid]; ra.hi = s_rh[lid];
            u128_t rb; rb.lo = s_rl[lid + s]; rb.hi = s_rh[lid + s];
            u128_t rs = u128_add(ra, rb, err_flags);
            s_rl[lid] = rs.lo; s_rh[lid] = rs.hi;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    if (lid == 0U) {
        u128_t h_tot; h_tot.lo = s_hl[0]; h_tot.hi = s_hh[0];
        u128_t r_tot; r_tot.lo = s_rl[0]; r_tot.hi = s_rh[0];
        uint64_t h_mean = 0ULL;
        if (u128_gt(h_tot, r_tot)) {
            h_mean = dp64_pack_checked(0U, u128_round_div64(u128_sub(h_tot, r_tot), (uint64_t)d, err_flags), err_flags);
        } else if (u128_gt(r_tot, h_tot)) {
            h_mean = dp64_pack_checked(1U, u128_round_div64(u128_sub(r_tot, h_tot), (uint64_t)d, err_flags), err_flags);
        }
        s_shared[0] = dp64_opposite(h_mean, err_flags);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    uint64_t neg_h_mean = s_shared[0];

    for (uint32_t i = lid; i < d; i += 64U) {
        dx_out[base + i] = dp64_add(dx_out[base + i], neg_h_mean, err_flags);
    }
}

/* Exact pure-unsigned `RMSNorm` forward (`UnisonV2.Core.RMSNorm.rmsNormalize`, zero eps, zero sgn kinks) */
kernel void prod_rms_norm_fwd(
    device const uint64_t *x         [[buffer(0)]], /* [N_rows, d] */
    device const uint64_t *gamma     [[buffer(1)]], /* [d]         */
    device uint64_t       *y_out     [[buffer(2)]], /* [N_rows, d] */
    device uint64_t       *y_raw_out [[buffer(3)]], /* [N_rows, d] pre-gamma for bwd */
    device uint64_t       *r_out     [[buffer(4)]], /* [N_rows] rmsDenom in scale 2^B */
    device const uint32_t *cfg       [[buffer(5)]], /* [N_rows, d] */
    device atomic_uint    *err_flags [[buffer(6)]],
    uint row [[threadgroup_position_in_grid]],
    uint lid [[thread_position_in_threadgroup]])
{
    uint32_t N_rows = cfg[0];
    uint32_t d = cfg[1];
    if (row >= N_rows) return;
    uint64_t base = (uint64_t)row * (uint64_t)d;

    threadgroup uint64_t s_lo[64];
    threadgroup uint64_t s_hi[64];
    threadgroup uint64_t s_r;

    u128_t sq = u128_zero();
    for (uint32_t i = lid; i < d; i += 64U) {
        dp64_t xi = dp64_unpack(x[base + i], err_flags);
        if (xi.present) sq = u128_add(sq, u128_mul64(xi.mag, xi.mag), err_flags);
    }
    s_lo[lid] = sq.lo; s_hi[lid] = sq.hi;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) {
            u128_t a; a.lo = s_lo[lid]; a.hi = s_hi[lid];
            u128_t b; b.lo = s_lo[lid + s]; b.hi = s_hi[lid + s];
            u128_t sm = u128_add(a, b, err_flags);
            s_lo[lid] = sm.lo; s_hi[lid] = sm.hi;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    if (lid == 0U) {
        u128_t sum_sq; sum_sq.lo = s_lo[0]; sum_sq.hi = s_hi[0];
        uint64_t r = 0ULL;
        if (sum_sq.hi != 0ULL || sum_sq.lo != 0ULL) {
            u128_t mean_sq = u128_ceil_div64_128(sum_sq, (uint64_t)d, err_flags);
            r = u128_ceil_int_root(mean_sq, err_flags);
        }
        s_r = r;
        r_out[row] = r;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    uint64_t r = s_r;

    if (r == 0ULL) {
        for (uint32_t i = lid; i < d; i += 64U) {
            y_raw_out[base + i] = 0ULL;
            y_out[base + i] = 0ULL;
        }
        return;
    }
    for (uint32_t i = lid; i < d; i += 64U) {
        dp64_t xi = dp64_unpack(x[base + i], err_flags);
        if (xi.present == 0U) {
            y_raw_out[base + i] = 0ULL;
            y_out[base + i] = 0ULL;
        } else {
            uint64_t nm = u128_round_div64(u128_shl(u128_from_u64(xi.mag), UNISON_B), r, err_flags);
            uint64_t y_raw = dp64_pack_checked(xi.dir, nm, err_flags);
            y_raw_out[base + i] = y_raw;
            y_out[base + i] = dp64_mul(y_raw, gamma[i], err_flags);
        }
    }
}

/* Smooth C^inf pure-unsigned `RMSNorm` backward (zero `sgn(y)` kinks, single reduction pass) */
kernel void prod_rms_norm_bwd(
    device const uint64_t *dy        [[buffer(0)]], /* [N_rows, d] */
    device const uint64_t *y_raw     [[buffer(1)]], /* [N_rows, d] */
    device const uint64_t *gamma     [[buffer(2)]], /* [d]         */
    device const uint64_t *r_buf     [[buffer(3)]], /* [N_rows]    */
    device uint64_t       *dx_out    [[buffer(4)]], /* [N_rows, d] */
    device uint64_t       *dgamma_row[[buffer(5)]], /* [N_rows, d] */
    device const uint32_t *cfg       [[buffer(6)]], /* [N_rows, d] */
    device atomic_uint    *err_flags [[buffer(7)]],
    uint row [[threadgroup_position_in_grid]],
    uint lid [[thread_position_in_threadgroup]])
{
    uint32_t N_rows = cfg[0];
    uint32_t d = cfg[1];
    if (row >= N_rows) return;
    uint64_t base = (uint64_t)row * (uint64_t)d;
    uint64_t r = r_buf[row];

    if (r == 0ULL) {
        for (uint32_t i = lid; i < d; i += 64U) {
            dx_out[base + i] = 0ULL;
            dgamma_row[base + i] = 0ULL;
        }
        return;
    }

    threadgroup uint64_t s_hl[64];
    threadgroup uint64_t s_hh[64];
    threadgroup uint64_t s_rl[64];
    threadgroup uint64_t s_rh[64];
    threadgroup uint64_t s_mean_dot;

    acc128_t dot_acc = acc128_empty();
    for (uint32_t i = lid; i < d; i += 64U) {
        uint64_t yr = y_raw[base + i];
        uint64_t dyi = dy[base + i];
        dgamma_row[base + i] = dp64_mul(dyi, yr, err_flags);
        uint64_t gy = dp64_mul(dyi, gamma[i], err_flags);
        dx_out[base + i] = gy;
        dp64_t dgy = dp64_unpack(gy, err_flags);
        dp64_t dyr = dp64_unpack(yr, err_flags);
        if (dgy.present && dyr.present) {
            acc128_add_u128(dot_acc, dgy.dir ^ dyr.dir, u128_mul64(dgy.mag, dyr.mag), err_flags);
        }
    }
    s_hl[lid] = dot_acc.held.lo; s_hh[lid] = dot_acc.held.hi;
    s_rl[lid] = dot_acc.ret.lo;  s_rh[lid] = dot_acc.ret.hi;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) {
            u128_t ha; ha.lo = s_hl[lid]; ha.hi = s_hh[lid];
            u128_t hb; hb.lo = s_hl[lid + s]; hb.hi = s_hh[lid + s];
            u128_t hs = u128_add(ha, hb, err_flags);
            s_hl[lid] = hs.lo; s_hh[lid] = hs.hi;

            u128_t ra; ra.lo = s_rl[lid]; ra.hi = s_rh[lid];
            u128_t rb; rb.lo = s_rl[lid + s]; rb.hi = s_rh[lid + s];
            u128_t rs = u128_add(ra, rb, err_flags);
            s_rl[lid] = rs.lo; s_rh[lid] = rs.hi;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint64_t d_scale = ((uint64_t)d) << UNISON_B;
    if (lid == 0U) {
        u128_t h_tot; h_tot.lo = s_hl[0]; h_tot.hi = s_hh[0];
        u128_t r_tot; r_tot.lo = s_rl[0]; r_tot.hi = s_rh[0];
        uint64_t mean_dot = 0ULL;
        if (u128_gt(h_tot, r_tot)) {
            uint64_t m = u128_round_div64(u128_sub(h_tot, r_tot), d_scale, err_flags);
            mean_dot = dp64_pack_checked(0U, m, err_flags);
        } else if (u128_gt(r_tot, h_tot)) {
            uint64_t m = u128_round_div64(u128_sub(r_tot, h_tot), d_scale, err_flags);
            mean_dot = dp64_pack_checked(1U, m, err_flags);
        }
        s_mean_dot = mean_dot;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    uint64_t mean_dot = s_mean_dot;

    for (uint32_t i = lid; i < d; i += 64U) {
        uint64_t sub_term = dp64_mul(y_raw[base + i], mean_dot, err_flags);
        uint64_t adj = dp64_add(dx_out[base + i], dp64_opposite(sub_term, err_flags), err_flags);
        dp64_t da = dp64_unpack(adj, err_flags);
        if (da.present == 0U) {
            dx_out[base + i] = 0ULL;
        } else {
            uint64_t dx_mag = u128_round_div64(u128_shl(u128_from_u64(da.mag), UNISON_B), r, err_flags);
            dx_out[base + i] = dp64_pack_checked(da.dir, dx_mag, err_flags);
        }
    }
}


/*
 * Production GEMM: `C[M, N] = A[M, K] * B[N, K]^T` (`W` stored row-major `[N, K]`).
 * Uses fast native `uint32 x uint32 -> uint64` path into exact 128-bit accumulators whenever
 * operand magnitudes `< 2^31`, falling back bit-identically to `mulhi` for `>= 2^31`!
 * Supports optional output shift `extra_shift` (e.g., for tied logit half-depth scaling).
 */
kernel void prod_gemm_nt(
    device const uint64_t *A         [[buffer(0)]], /* [M, K] */
    device const uint64_t *B         [[buffer(1)]], /* [N, K] */
    device uint64_t       *C         [[buffer(2)]], /* [M, N] */
    device const uint32_t *cfg       [[buffer(3)]], /* [M, N, K, extra_shift, accum_add] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint2 gid [[thread_position_in_grid]])
{
    uint32_t M = cfg[0];
    uint32_t N = cfg[1];
    uint32_t K = cfg[2];
    uint32_t extra_shift = cfg[3];
    uint32_t accum_add = cfg[4];
    uint32_t n = gid.x;
    uint32_t m = gid.y;
    if (m >= M || n >= N) return;

    device const uint64_t *a_row = A + (uint64_t)m * (uint64_t)K;
    device const uint64_t *b_row = B + (uint64_t)n * (uint64_t)K;

    acc128_t acc = acc128_empty();
    for (uint32_t k = 0U; k < K; ++k) {
        uint64_t wa = a_row[k];
        uint64_t wb = b_row[k];
        if (wa == 0ULL || wb == 0ULL) continue;
        dp64_t a = dp64_unpack(wa, err_flags);
        dp64_t b = dp64_unpack(wb, err_flags);
        uint32_t dir = a.dir ^ b.dir;
        if (a.mag < UNISON_SIGN32 && b.mag < UNISON_SIGN32) {
            uint64_t p = a.mag * b.mag;
            acc128_add_u64(acc, dir, p, err_flags);
        } else {
            u128_t p = u128_mul64(a.mag, b.mag);
            acc128_add_u128(acc, dir, p, err_flags);
        }
    }
    uint64_t res = acc128_resolve_shift(acc, UNISON_B + extra_shift, err_flags);
    uint64_t idx = (uint64_t)m * (uint64_t)N + (uint64_t)n;
    if (accum_add != 0U) {
        C[idx] = dp64_add(C[idx], res, err_flags);
    } else {
        C[idx] = res;
    }
}

/* Transposed GEMM for backward wrt A: `dA[M, K] = dC[M, N] * B[N, K]` (accumulate if accum_add != 0) */
kernel void prod_gemm_nn(
    device const uint64_t *A         [[buffer(0)]], /* [M, N] */
    device const uint64_t *B         [[buffer(1)]], /* [N, K] */
    device uint64_t       *C         [[buffer(2)]], /* [M, K] */
    device const uint32_t *cfg       [[buffer(3)]], /* [M, K, N, extra_shift, accum_add] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint2 gid [[thread_position_in_grid]])
{
    uint32_t M = cfg[0];
    uint32_t K = cfg[1];
    uint32_t N = cfg[2];
    uint32_t extra_shift = cfg[3];
    uint32_t accum_add = cfg[4];
    uint32_t k = gid.x;
    uint32_t m = gid.y;
    if (m >= M || k >= K) return;

    device const uint64_t *a_row = A + (uint64_t)m * (uint64_t)N;
    acc128_t acc = acc128_empty();
    for (uint32_t n = 0U; n < N; ++n) {
        uint64_t wa = a_row[n];
        uint64_t wb = B[(uint64_t)n * (uint64_t)K + (uint64_t)k];
        if (wa == 0ULL || wb == 0ULL) continue;
        dp64_t a = dp64_unpack(wa, err_flags);
        dp64_t b = dp64_unpack(wb, err_flags);
        uint32_t dir = a.dir ^ b.dir;
        if (a.mag < UNISON_SIGN32 && b.mag < UNISON_SIGN32) {
            acc128_add_u64(acc, dir, a.mag * b.mag, err_flags);
        } else {
            acc128_add_u128(acc, dir, u128_mul64(a.mag, b.mag), err_flags);
        }
    }
    uint64_t res = acc128_resolve_shift(acc, UNISON_B + extra_shift, err_flags);
    uint64_t idx = (uint64_t)m * (uint64_t)K + (uint64_t)k;
    if (accum_add != 0U) {
        C[idx] = dp64_add(C[idx], res, err_flags);
    } else {
        C[idx] = res;
    }
}

/* Weight-gradient GEMM: `dW[N, K] += dC[M, N]^T * A[M, K]` */
kernel void prod_gemm_tn(
    device const uint64_t *dC        [[buffer(0)]], /* [M, N] */
    device const uint64_t *A         [[buffer(1)]], /* [M, K] */
    device uint64_t       *dW        [[buffer(2)]], /* [N, K] */
    device const uint32_t *cfg       [[buffer(3)]], /* [M, N, K, extra_shift, accum_add] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint2 gid [[thread_position_in_grid]])
{
    uint32_t M = cfg[0];
    uint32_t N = cfg[1];
    uint32_t K = cfg[2];
    uint32_t extra_shift = cfg[3];
    uint32_t accum_add = cfg[4];
    uint32_t k = gid.x;
    uint32_t n = gid.y;
    if (n >= N || k >= K) return;

    acc128_t acc = acc128_empty();
    for (uint32_t m = 0U; m < M; ++m) {
        uint64_t wa = dC[(uint64_t)m * (uint64_t)N + (uint64_t)n];
        uint64_t wb = A[(uint64_t)m * (uint64_t)K + (uint64_t)k];
        if (wa == 0ULL || wb == 0ULL) continue;
        dp64_t a = dp64_unpack(wa, err_flags);
        dp64_t b = dp64_unpack(wb, err_flags);
        uint32_t dir = a.dir ^ b.dir;
        if (a.mag < UNISON_SIGN32 && b.mag < UNISON_SIGN32) {
            acc128_add_u64(acc, dir, a.mag * b.mag, err_flags);
        } else {
            acc128_add_u128(acc, dir, u128_mul64(a.mag, b.mag), err_flags);
        }
    }
    uint64_t res = acc128_resolve_shift(acc, UNISON_B + extra_shift, err_flags);
    uint64_t idx = (uint64_t)n * (uint64_t)K + (uint64_t)k;
    if (accum_add != 0U) {
        dW[idx] = dp64_add(dW[idx], res, err_flags);
    } else {
        dW[idx] = res;
    }
}

/* Exact Lean-generated rational-pi ComplexFibre phase rotation (forward or inverse transpose) */
kernel void prod_phase_rot(
    device uint64_t       *X         [[buffer(0)]], /* [B_seq, T, H, d_h] in-place */
    device const uint64_t *phase_lut [[buffer(1)]], /* [T, P, 2] -> (re, im) */
    device const uint32_t *cfg       [[buffer(2)]], /* [B_seq, T, H, d_h, inverse_flag] */
    device atomic_uint    *err_flags [[buffer(3)]],
    uint3 gid [[thread_position_in_grid]])
{
    uint32_t B_seq = cfg[0];
    uint32_t T = cfg[1];
    uint32_t H = cfg[2];
    uint32_t dh = cfg[3];
    uint32_t inv = cfg[4];
    uint32_t P = dh >> 1U;
    uint32_t k = gid.x;
    uint32_t th = gid.y; /* t * H + h */
    uint32_t b = gid.z;
    if (b >= B_seq || th >= T * H || k >= P) return;
    uint32_t t = th / H;

    uint64_t lut_idx = ((uint64_t)t * (uint64_t)P + (uint64_t)k) * 2ULL;
    uint64_t re = phase_lut[lut_idx];
    uint64_t im = phase_lut[lut_idx + 1ULL];
    if (inv != 0U) im = dp64_opposite(im, err_flags);
    uint64_t im_opp = dp64_opposite(im, err_flags);

    uint64_t base = (((uint64_t)b * (uint64_t)(T * H) + (uint64_t)th) * (uint64_t)dh) + (uint64_t)(2U * k);
    uint64_t x0 = X[base];
    uint64_t x1 = X[base + 1ULL];

    dp64_t dr = dp64_unpack(re, err_flags);
    dp64_t di = dp64_unpack(im, err_flags);
    dp64_t dio = dp64_unpack(im_opp, err_flags);
    dp64_t d0 = dp64_unpack(x0, err_flags);
    dp64_t d1 = dp64_unpack(x1, err_flags);

    acc128_t a0 = acc128_empty();
    if (dr.present && d0.present) acc128_add_u128(a0, dr.dir ^ d0.dir, u128_mul64(dr.mag, d0.mag), err_flags);
    if (dio.present && d1.present) acc128_add_u128(a0, dio.dir ^ d1.dir, u128_mul64(dio.mag, d1.mag), err_flags);

    acc128_t a1 = acc128_empty();
    if (di.present && d0.present) acc128_add_u128(a1, di.dir ^ d0.dir, u128_mul64(di.mag, d0.mag), err_flags);
    if (dr.present && d1.present) acc128_add_u128(a1, dr.dir ^ d1.dir, u128_mul64(dr.mag, d1.mag), err_flags);

    X[base]        = acc128_resolve_shift(a0, UNISON_B, err_flags);
    X[base + 1ULL] = acc128_resolve_shift(a1, UNISON_B, err_flags);
}

/* Branchless 32x32->64 exact multiply-accumulate into `acc128_t` (bit-identical to `u128_mul64` for < 2^31) */
inline void acc128_fma_u32_branchless(thread acc128_t &acc, uint32_t dir, uint32_t a, uint32_t b) {
    uint64_t prod = (uint64_t)a * (uint64_t)b;
    uint64_t ph = (dir == 0U) ? prod : 0ULL;
    uint64_t pr = (dir != 0U) ? prod : 0ULL;
    uint64_t nh = acc.held.lo + ph;
    acc.held.hi += (uint64_t)(nh < acc.held.lo);
    acc.held.lo = nh;
    uint64_t nr = acc.ret.lo + pr;
    acc.ret.hi += (uint64_t)(nr < acc.ret.lo);
    acc.ret.lo = nr;
}

/* Production Structural Causal Multi-Head Attention Forward (64-thread threadgroup per (t,h,b), zero register spill, bit-exact) */
kernel void prod_causal_attn_fwd(
    device const uint64_t *Q         [[buffer(0)]], /* [B_seq, T, H, d_h] */
    device const uint64_t *K         [[buffer(1)]],
    device const uint64_t *V         [[buffer(2)]],
    device uint64_t       *O_out     [[buffer(3)]], /* [B_seq, T, H, d_h] */
    device uint64_t       *P_cache   [[buffer(4)]], /* [B_seq, H, T, T] probs in scale 2^B */
    device uint64_t       *R_cache   [[buffer(5)]], /* [B_seq, H, T, T] r_mag for exact bwd */
    device const uint32_t *cfg       [[buffer(6)]], /* [B_seq, T, H, d_h, score_shift] */
    device atomic_uint    *err_flags [[buffer(7)]],
    device const uint32_t *doc_start [[buffer(8)]], /* [B_seq, T] exact UnisonV2.Core.DocIsolation */
    uint3 tgid [[threadgroup_position_in_grid]],
    uint  lid  [[thread_index_in_threadgroup]])
{
    uint32_t B_seq = cfg[0];
    uint32_t T = cfg[1];
    uint32_t H = cfg[2];
    uint32_t dh = cfg[3];
    uint32_t score_shift = cfg[4];
    uint32_t t = tgid.x;
    uint32_t h = tgid.y;
    uint32_t b = tgid.z;
    if (b >= B_seq || h >= H || t >= T) return;
    uint32_t d0 = doc_start[(uint64_t)b * (uint64_t)T + (uint64_t)t];
    if (d0 > t) d0 = t;

    uint64_t q_base = (((uint64_t)b * (uint64_t)T + (uint64_t)t) * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;
    uint64_t pr_base = (((uint64_t)b * (uint64_t)H + (uint64_t)h) * (uint64_t)T + (uint64_t)t) * (uint64_t)T;
    uint64_t kv_stride = (uint64_t)H * (uint64_t)dh;
    uint64_t kv_row0 = ((uint64_t)b * (uint64_t)T * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;

    /* Cache Q[b,t,h,:] in threadgroup memory (zero register spilling!) */
    threadgroup uint32_t sQm[128];
    threadgroup uint8_t  sQd[128];
    threadgroup uint32_t sP[512];
    threadgroup uint32_t s_mdir[64];
    threadgroup uint64_t s_mmag[64];
    threadgroup uint32_t s_mhas[64];
    threadgroup uint64_t s_z[64];
    threadgroup atomic_uint q_wide;
    threadgroup atomic_uint p_wide;

    if (lid == 0U) {
        atomic_store_explicit(&q_wide, (dh > 128U) ? 1U : 0U, memory_order_relaxed);
        atomic_store_explicit(&p_wide, (T > 512U) ? 1U : 0U, memory_order_relaxed);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);

    if (dh <= 128U) {
        for (uint32_t c = lid; c < dh; c += 64U) {
            uint64_t wq = Q[q_base + c];
            if (wq == UNISON_SIGN64) { flag_err(err_flags, 2U); wq = 0ULL; }
            uint64_t mag = wq & UNISON_MAG64;
            if (mag >= UNISON_SIGN32) atomic_store_explicit(&q_wide, 1U, memory_order_relaxed);
            sQm[c] = (uint32_t)mag;
            sQd[c] = (uint8_t)((wq >> 63U) & 1ULL);
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    bool q_fast = (atomic_load_explicit(&q_wide, memory_order_relaxed) == 0U);

    /* Pass 1: 64 threads compute scores s_j for d0 <= j <= t and integer ceiling M */
    ceil_int_t localM;
    localM.dir = 0U;
    localM.mag = 0ULL;
    uint32_t has_any = 0U;
    for (uint32_t j = d0 + lid; j <= t; j += 64U) {
        uint64_t k_base = kv_row0 + (uint64_t)j * kv_stride;
        acc128_t acc = acc128_empty();
        if (q_fast) {
            for (uint32_t c = 0U; c < dh; ++c) {
                uint64_t wk = K[k_base + c];
                if (wk == 0ULL) continue;
                if (wk == UNISON_SIGN64) { flag_err(err_flags, 2U); continue; }
                uint64_t km = wk & UNISON_MAG64;
                uint32_t kd = (uint32_t)((wk >> 63U) & 1ULL);
                if (km < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(acc, (uint32_t)sQd[c] ^ kd, sQm[c], (uint32_t)km);
                } else {
                    acc128_add_u128(acc, (uint32_t)sQd[c] ^ kd, u128_mul64((uint64_t)sQm[c], km), err_flags);
                }
            }
        } else {
            for (uint32_t c = 0U; c < dh; ++c) {
                uint64_t wq = Q[q_base + c];
                uint64_t wk = K[k_base + c];
                if (wq == 0ULL || wk == 0ULL) continue;
                dp64_t dq = dp64_unpack(wq, err_flags);
                dp64_t dk = dp64_unpack(wk, err_flags);
                if (dq.mag < UNISON_SIGN32 && dk.mag < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(acc, dq.dir ^ dk.dir, (uint32_t)dq.mag, (uint32_t)dk.mag);
                } else {
                    acc128_add_u128(acc, dq.dir ^ dk.dir, u128_mul64(dq.mag, dk.mag), err_flags);
                }
            }
        }
        uint64_t s_j = acc128_resolve_shift(acc, UNISON_B + score_shift, err_flags);
        R_cache[pr_base + j] = s_j;
        ceil_int_t cj = dp64_ceil_int(s_j, err_flags);
        if (has_any == 0U || ceil_int_lt(localM, cj)) {
            localM = cj;
            has_any = 1U;
        }
    }
    s_mdir[lid] = localM.dir;
    s_mmag[lid] = localM.mag;
    s_mhas[lid] = has_any;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) {
            if (s_mhas[lid + s] != 0U) {
                ceil_int_t b_m; b_m.dir = s_mdir[lid + s]; b_m.mag = s_mmag[lid + s];
                if (s_mhas[lid] == 0U) {
                    s_mdir[lid] = b_m.dir; s_mmag[lid] = b_m.mag; s_mhas[lid] = 1U;
                } else {
                    ceil_int_t a_m; a_m.dir = s_mdir[lid]; a_m.mag = s_mmag[lid];
                    if (ceil_int_lt(a_m, b_m)) {
                        s_mdir[lid] = b_m.dir; s_mmag[lid] = b_m.mag;
                    }
                }
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    ceil_int_t M;
    M.dir = s_mdir[0];
    M.mag = s_mmag[0];

    /* Pass 2: 64-thread parallel wide Q24.40 ψ_F partition over [d0, t] */
    uint64_t localZ = 0ULL;
    for (uint32_t j = d0 + lid; j <= t; j += 64U) {
        uint64_t q = 0ULL;
        uint64_t r = 0ULL;
        gap_from_ceil(M, R_cache[pr_base + j], &q, &r, err_flags);
        uint64_t m = psi_f_q40(q, r, err_flags);
        P_cache[pr_base + j] = m;
        R_cache[pr_base + j] = r;
        localZ += m;
    }
    s_z[lid] = localZ;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) s_z[lid] += s_z[lid + s];
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    uint64_t zQ40 = s_z[0];

    for (uint32_t j = lid; j <= t; j += 64U) {
        if (j < d0) {
            P_cache[pr_base + j] = 0ULL;
            if (T <= 512U) sP[j] = 0U;
        } else {
            uint64_t m = P_cache[pr_base + j];
            uint64_t pj = (zQ40 != 0ULL) ? u128_round_div64(u128_shl(u128_from_u64(m), UNISON_B), zQ40, err_flags) : 0ULL;
            P_cache[pr_base + j] = pj;
            if (T <= 512U) {
                if (pj >= UNISON_SIGN32) atomic_store_explicit(&p_wide, 1U, memory_order_relaxed);
                sP[j] = (uint32_t)pj;
            }
        }
    }
    threadgroup_barrier(mem_flags::mem_device | mem_flags::mem_threadgroup);
    bool p_fast = (atomic_load_explicit(&p_wide, memory_order_relaxed) == 0U);

    /* Pass 3: coalesced 64-thread value contraction O[b, t, h, c] = sum_{d0 <= j <= t} p_j * V[b, j, h, c] */
    for (uint32_t c = lid; c < dh; c += 64U) {
        acc128_t acc = acc128_empty();
        if (p_fast) {
            for (uint32_t j = d0; j <= t; ++j) {
                uint32_t p_j = sP[j];
                if (p_j == 0U) continue;
                uint64_t wv = V[kv_row0 + (uint64_t)j * kv_stride + c];
                if (wv == 0ULL) continue;
                if (wv == UNISON_SIGN64) { flag_err(err_flags, 2U); continue; }
                uint64_t vm = wv & UNISON_MAG64;
                uint32_t vd = (uint32_t)((wv >> 63U) & 1ULL);
                if (vm < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(acc, vd, (uint32_t)vm, p_j);
                } else {
                    acc128_add_u128(acc, vd, u128_mul64(vm, (uint64_t)p_j), err_flags);
                }
            }
        } else {
            for (uint32_t j = d0; j <= t; ++j) {
                uint64_t p_j = P_cache[pr_base + j];
                if (p_j == 0ULL) continue;
                uint64_t wv = V[kv_row0 + (uint64_t)j * kv_stride + c];
                if (wv == 0ULL) continue;
                if (wv == UNISON_SIGN64) { flag_err(err_flags, 2U); continue; }
                uint64_t vm = wv & UNISON_MAG64;
                uint32_t vd = (uint32_t)((wv >> 63U) & 1ULL);
                if (vm < UNISON_SIGN32 && p_j < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(acc, vd, (uint32_t)vm, (uint32_t)p_j);
                } else {
                    acc128_add_u128(acc, vd, u128_mul64(vm, p_j), err_flags);
                }
            }
        }
        O_out[q_base + c] = acc128_resolve_shift(acc, UNISON_B, err_flags);
    }
}

/* Exact Global C^1 Causal Attention Backward (64-thread threadgroup per (t,h,b), zero register spill, bit-exact) */
kernel void prod_causal_attn_bwd_q(
    device const uint64_t *Q         [[buffer(0)]],
    device const uint64_t *K         [[buffer(1)]],
    device const uint64_t *V         [[buffer(2)]],
    device const uint64_t *dO        [[buffer(3)]],
    device const uint64_t *P_cache   [[buffer(4)]],
    device const uint64_t *R_cache   [[buffer(5)]],
    device uint64_t       *dS_cache  [[buffer(6)]], /* [B_seq, H, T, T] exact dS_ij */
    device uint64_t       *dQ_out    [[buffer(7)]],
    device const uint32_t *cfg       [[buffer(8)]], /* [B_seq, T, H, d_h, score_shift] */
    device atomic_uint    *err_flags [[buffer(9)]],
    device const uint32_t *doc_start [[buffer(10)]], /* [B_seq, T] */
    uint3 tgid [[threadgroup_position_in_grid]],
    uint  lid  [[thread_index_in_threadgroup]])
{
    uint32_t B_seq = cfg[0];
    uint32_t T = cfg[1];
    uint32_t H = cfg[2];
    uint32_t dh = cfg[3];
    uint32_t score_shift = cfg[4];
    uint32_t t = tgid.x;
    uint32_t h = tgid.y;
    uint32_t b = tgid.z;
    if (b >= B_seq || h >= H || t >= T) return;
    uint32_t d0 = doc_start[(uint64_t)b * (uint64_t)T + (uint64_t)t];
    if (d0 > t) d0 = t;

    uint64_t do_base = (((uint64_t)b * (uint64_t)T + (uint64_t)t) * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;
    uint64_t pr_base = (((uint64_t)b * (uint64_t)H + (uint64_t)h) * (uint64_t)T + (uint64_t)t) * (uint64_t)T;
    uint64_t kv_stride = (uint64_t)H * (uint64_t)dh;
    uint64_t kv_row0 = ((uint64_t)b * (uint64_t)T * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;

    threadgroup uint32_t sDOm[128];
    threadgroup uint8_t  sDOd[128];
    threadgroup uint32_t sDSm[512];
    threadgroup uint8_t  sDSd[512];
    threadgroup uint64_t s_hl[64];
    threadgroup uint64_t s_hh[64];
    threadgroup uint64_t s_rl[64];
    threadgroup uint64_t s_rh[64];
    threadgroup uint64_t s_neg_abar;
    threadgroup atomic_uint do_wide;
    threadgroup atomic_uint ds_wide;

    if (lid == 0U) {
        atomic_store_explicit(&do_wide, (dh > 128U) ? 1U : 0U, memory_order_relaxed);
        atomic_store_explicit(&ds_wide, (T > 512U) ? 1U : 0U, memory_order_relaxed);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);

    if (dh <= 128U) {
        for (uint32_t c = lid; c < dh; c += 64U) {
            uint64_t w = dO[do_base + c];
            if (w == UNISON_SIGN64) { flag_err(err_flags, 2U); w = 0ULL; }
            uint64_t mag = w & UNISON_MAG64;
            if (mag >= UNISON_SIGN32) atomic_store_explicit(&do_wide, 1U, memory_order_relaxed);
            sDOm[c] = (uint32_t)mag;
            sDOd[c] = (uint8_t)((w >> 63U) & 1ULL);
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    bool do_fast = (atomic_load_explicit(&do_wide, memory_order_relaxed) == 0U);

    /* Pass 1: 64 threads compute a_j = <dO_t, V_j> and a_bar = sum_{d0<=j<=t} p_j * a_j */
    acc128_t abar_acc = acc128_empty();
    for (uint32_t j = d0 + lid; j <= t; j += 64U) {
        uint64_t v_base = kv_row0 + (uint64_t)j * kv_stride;
        acc128_t a_acc = acc128_empty();
        if (do_fast) {
            for (uint32_t c = 0U; c < dh; ++c) {
                uint64_t wv = V[v_base + c];
                if (wv == 0ULL) continue;
                if (wv == UNISON_SIGN64) { flag_err(err_flags, 2U); continue; }
                uint64_t vm = wv & UNISON_MAG64;
                uint32_t vd = (uint32_t)((wv >> 63U) & 1ULL);
                if (vm < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(a_acc, (uint32_t)sDOd[c] ^ vd, sDOm[c], (uint32_t)vm);
                } else {
                    acc128_add_u128(a_acc, (uint32_t)sDOd[c] ^ vd, u128_mul64((uint64_t)sDOm[c], vm), err_flags);
                }
            }
        } else {
            for (uint32_t c = 0U; c < dh; ++c) {
                uint64_t wdo = dO[do_base + c];
                uint64_t wv = V[v_base + c];
                if (wdo == 0ULL || wv == 0ULL) continue;
                dp64_t d1 = dp64_unpack(wdo, err_flags);
                dp64_t d2 = dp64_unpack(wv, err_flags);
                if (d1.mag < UNISON_SIGN32 && d2.mag < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(a_acc, d1.dir ^ d2.dir, (uint32_t)d1.mag, (uint32_t)d2.mag);
                } else {
                    acc128_add_u128(a_acc, d1.dir ^ d2.dir, u128_mul64(d1.mag, d2.mag), err_flags);
                }
            }
        }
        uint64_t a_j = acc128_resolve_shift(a_acc, UNISON_B, err_flags);
        dS_cache[pr_base + j] = a_j;
        uint64_t p_j = P_cache[pr_base + j];
        if (p_j != 0ULL && a_j != 0ULL) {
            dp64_t da = dp64_unpack(a_j, err_flags);
            if (da.mag < UNISON_SIGN32 && p_j < UNISON_SIGN32) {
                acc128_fma_u32_branchless(abar_acc, da.dir, (uint32_t)da.mag, (uint32_t)p_j);
            } else {
                acc128_add_u128(abar_acc, da.dir, u128_mul64(da.mag, p_j), err_flags);
            }
        }
    }
    s_hl[lid] = abar_acc.held.lo; s_hh[lid] = abar_acc.held.hi;
    s_rl[lid] = abar_acc.ret.lo;  s_rh[lid] = abar_acc.ret.hi;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) {
            u128_t ha; ha.lo = s_hl[lid]; ha.hi = s_hh[lid];
            u128_t hb; hb.lo = s_hl[lid + s]; hb.hi = s_hh[lid + s];
            u128_t hs = u128_add(ha, hb, err_flags);
            s_hl[lid] = hs.lo; s_hh[lid] = hs.hi;

            u128_t ra; ra.lo = s_rl[lid]; ra.hi = s_rh[lid];
            u128_t rb; rb.lo = s_rl[lid + s]; rb.hi = s_rh[lid + s];
            u128_t rs = u128_add(ra, rb, err_flags);
            s_rl[lid] = rs.lo; s_rh[lid] = rs.hi;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    if (lid == 0U) {
        acc128_t tot;
        tot.held.lo = s_hl[0]; tot.held.hi = s_hh[0];
        tot.ret.lo = s_rl[0];  tot.ret.hi = s_rh[0];
        s_neg_abar = dp64_opposite(acc128_resolve_shift(tot, UNISON_B, err_flags), err_flags);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    uint64_t neg_abar = s_neg_abar;

    /* Pass 2: 64 threads compute dS_tj = p_tj * (a_j - a_bar) * rho(r_tj), strictly 0 for j < d0 */
    for (uint32_t j = lid; j <= t; j += 64U) {
        uint64_t ds_w = 0ULL;
        if (j >= d0) {
            uint64_t diff = dp64_add(dS_cache[pr_base + j], neg_abar, err_flags);
            uint64_t p_j = P_cache[pr_base + j];
            if (diff != 0ULL && p_j != 0ULL) {
                uint64_t rho = rho_dyadic_mag(R_cache[pr_base + j], err_flags);
                uint64_t p_rho = u128_round_div_pow2(u128_mul64(p_j, rho), UNISON_B, err_flags);
                dp64_t dd = dp64_unpack(diff, err_flags);
                uint64_t ds_mag = u128_round_div_pow2(u128_mul64(dd.mag, p_rho), UNISON_B, err_flags);
                ds_w = dp64_pack_checked(dd.dir, ds_mag, err_flags);
            }
        }
        dS_cache[pr_base + j] = ds_w;
        if (T <= 512U) {
            uint64_t dm = ds_w & UNISON_MAG64;
            if (dm >= UNISON_SIGN32) atomic_store_explicit(&ds_wide, 1U, memory_order_relaxed);
            sDSm[j] = (uint32_t)dm;
            sDSd[j] = (uint8_t)((ds_w >> 63U) & 1ULL);
        }
    }
    threadgroup_barrier(mem_flags::mem_device | mem_flags::mem_threadgroup);
    bool ds_fast = (atomic_load_explicit(&ds_wide, memory_order_relaxed) == 0U);

    /* Pass 3: coalesced 64-thread dQ[b, t, h, c] = (1 / 2^score_shift) * sum_{d0<=j<=t} dS_tj * K[b, j, h, c] */
    for (uint32_t c = lid; c < dh; c += 64U) {
        acc128_t acc = acc128_empty();
        if (ds_fast) {
            for (uint32_t j = d0; j <= t; ++j) {
                uint32_t dsm = sDSm[j];
                if (dsm == 0U) continue;
                uint64_t wk = K[kv_row0 + (uint64_t)j * kv_stride + c];
                if (wk == 0ULL) continue;
                if (wk == UNISON_SIGN64) { flag_err(err_flags, 2U); continue; }
                uint64_t km = wk & UNISON_MAG64;
                uint32_t kd = (uint32_t)((wk >> 63U) & 1ULL);
                if (km < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(acc, (uint32_t)sDSd[j] ^ kd, dsm, (uint32_t)km);
                } else {
                    acc128_add_u128(acc, (uint32_t)sDSd[j] ^ kd, u128_mul64((uint64_t)dsm, km), err_flags);
                }
            }
        } else {
            for (uint32_t j = d0; j <= t; ++j) {
                uint64_t wds = dS_cache[pr_base + j];
                if (wds == 0ULL) continue;
                uint64_t wk = K[kv_row0 + (uint64_t)j * kv_stride + c];
                if (wk == 0ULL) continue;
                dp64_t d1 = dp64_unpack(wds, err_flags);
                dp64_t d2 = dp64_unpack(wk, err_flags);
                if (d1.mag < UNISON_SIGN32 && d2.mag < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(acc, d1.dir ^ d2.dir, (uint32_t)d1.mag, (uint32_t)d2.mag);
                } else {
                    acc128_add_u128(acc, d1.dir ^ d2.dir, u128_mul64(d1.mag, d2.mag), err_flags);
                }
            }
        }
        dQ_out[do_base + c] = acc128_resolve_shift(acc, UNISON_B + score_shift, err_flags);
    }
    (void)Q;
}

/* 2D Coalesced Causal Attention Backward wrt K, V: grid = (dh, T, B_seq * H), 64x parallel & coalesced */
kernel void prod_causal_attn_bwd_kv(
    device const uint64_t *Q         [[buffer(0)]],
    device const uint64_t *dO        [[buffer(1)]],
    device const uint64_t *P_cache   [[buffer(2)]],
    device const uint64_t *dS_cache  [[buffer(3)]],
    device uint64_t       *dK_out    [[buffer(4)]],
    device uint64_t       *dV_out    [[buffer(5)]],
    device const uint32_t *cfg       [[buffer(6)]], /* [B_seq, T, H, d_h, score_shift] */
    device atomic_uint    *err_flags [[buffer(7)]],
    uint3 gid [[thread_position_in_grid]])
{
    uint32_t B_seq = cfg[0];
    uint32_t T = cfg[1];
    uint32_t H = cfg[2];
    uint32_t dh = cfg[3];
    uint32_t score_shift = cfg[4];
    uint32_t c = gid.x;
    uint32_t j = gid.y;
    uint32_t bh = gid.z;
    if (c >= dh || j >= T || bh >= B_seq * H) return;
    uint32_t b = bh / H;
    uint32_t h = bh % H;

    uint64_t kv_stride = (uint64_t)H * (uint64_t)dh;
    uint64_t kv_row0 = ((uint64_t)b * (uint64_t)T * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;
    uint64_t kv_base = kv_row0 + (uint64_t)j * kv_stride;
    uint64_t pr_bh = (uint64_t)bh * (uint64_t)T * (uint64_t)T + (uint64_t)j;

    acc128_t dk_acc = acc128_empty();
    acc128_t dv_acc = acc128_empty();
    for (uint32_t t = j; t < T; ++t) {
        uint64_t pr_idx = pr_bh + (uint64_t)t * (uint64_t)T;
        uint64_t q_idx = kv_row0 + (uint64_t)t * kv_stride + c;

        uint64_t wds = dS_cache[pr_idx];
        if (wds != 0ULL) {
            uint64_t wq = Q[q_idx];
            if (wq != 0ULL) {
                dp64_t d1 = dp64_unpack(wds, err_flags);
                dp64_t d2 = dp64_unpack(wq, err_flags);
                if (d1.mag < UNISON_SIGN32 && d2.mag < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(dk_acc, d1.dir ^ d2.dir, (uint32_t)d1.mag, (uint32_t)d2.mag);
                } else {
                    acc128_add_u128(dk_acc, d1.dir ^ d2.dir, u128_mul64(d1.mag, d2.mag), err_flags);
                }
            }
        }
        uint64_t p_tj = P_cache[pr_idx];
        if (p_tj != 0ULL) {
            uint64_t wdo = dO[q_idx];
            if (wdo != 0ULL) {
                dp64_t d2 = dp64_unpack(wdo, err_flags);
                if (d2.mag < UNISON_SIGN32 && p_tj < UNISON_SIGN32) {
                    acc128_fma_u32_branchless(dv_acc, d2.dir, (uint32_t)d2.mag, (uint32_t)p_tj);
                } else {
                    acc128_add_u128(dv_acc, d2.dir, u128_mul64(d2.mag, p_tj), err_flags);
                }
            }
        }
    }
    dK_out[kv_base + c] = acc128_resolve_shift(dk_acc, UNISON_B + score_shift, err_flags);
    dV_out[kv_base + c] = acc128_resolve_shift(dv_acc, UNISON_B, err_flags);
}

/* Production SFT-GLU Forward & Backward */
kernel void prod_sft_glu_fwd(
    device const uint64_t *G         [[buffer(0)]],
    device const uint64_t *U         [[buffer(1)]],
    device uint64_t       *Y         [[buffer(2)]],
    device const uint32_t *cfg       [[buffer(3)]], /* [total_elems] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid >= cfg[0]) return;
    Y[tid] = sft_glu_coord(G[tid], U[tid], err_flags);
}

kernel void prod_sft_glu_bwd(
    device const uint64_t *dY        [[buffer(0)]],
    device const uint64_t *G         [[buffer(1)]],
    device const uint64_t *U         [[buffer(2)]],
    device uint64_t       *dG_out    [[buffer(3)]],
    device uint64_t       *dU_out    [[buffer(4)]],
    device const uint32_t *cfg       [[buffer(5)]], /* [total_elems] */
    device atomic_uint    *err_flags [[buffer(6)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid >= cfg[0]) return;
    uint64_t dy = dY[tid];
    uint64_t g = G[tid];
    uint64_t u = U[tid];
    /* dU = σ_F(g) * dY */
    dU_out[tid] = sft_glu_coord(g, dy, err_flags);
    /* dG = dY * U * σ_F'(g) */
    uint64_t dy_u = dp64_mul(dy, u, err_flags);
    if (dy_u == 0ULL) {
        dG_out[tid] = 0ULL;
    } else {
        uint64_t sd = sft_glu_sigma_deriv_mag(g, err_flags);
        dp64_t dd = dp64_unpack(dy_u, err_flags);
        uint64_t m = u128_round_div_pow2(u128_mul64(dd.mag, sd), UNISON_B, err_flags);
        dG_out[tid] = dp64_pack_checked(dd.dir, m, err_flags);
    }
}

/* Proved Exponential Dyadic Fold-Sigmoid `σ_2(g)` (`UnisonV2.Core.Block.foldSigmoidMagQ`, zero axioms):
 *   g >= 0 -> 1 / (1 + ψ_F(g)),   g < 0 -> ψ_F(|g|) / (1 + ψ_F(|g|)),   g = 0 -> 1/2.
 * Bit-identical to Lean `foldGluCoord` with exact C^1 derivative `σ_2'(g) = ρ(frac(|g|)) * s * (1 - s)`. */
inline uint64_t fold_sigmoid_mag_q(uint64_t wg, device atomic_uint *err_flags) {
    dp64_t g = dp64_unpack(wg, err_flags);
    if (g.present == 0U) return UNISON_HALF;
    uint64_t q = g.mag >> UNISON_B;
    uint64_t r = g.mag & UNISON_MASK_B;
    uint64_t p40 = psi_f_q40(q, r, err_flags);
    uint64_t unit40 = (1ULL << 40U);
    uint64_t den = unit40 + p40;
    uint64_t base = (g.dir == 0U) ? unit40 : p40;
    return u128_round_div64(u128_shl(u128_from_u64(base), UNISON_B), den, err_flags);
}

kernel void prod_fold_glu_fwd(
    device const uint64_t *G         [[buffer(0)]],
    device const uint64_t *U         [[buffer(1)]],
    device uint64_t       *Y         [[buffer(2)]],
    device const uint32_t *cfg       [[buffer(3)]], /* [total_elems] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid >= cfg[0]) return;
    dp64_t u = dp64_unpack(U[tid], err_flags);
    if (u.present == 0U) {
        Y[tid] = 0ULL;
        return;
    }
    uint64_t s_mag = fold_sigmoid_mag_q(G[tid], err_flags);
    uint64_t out_mag = u128_round_div_pow2(u128_mul64(s_mag, u.mag), UNISON_B, err_flags);
    Y[tid] = dp64_pack_checked(u.dir, out_mag, err_flags);
}

kernel void prod_fold_glu_bwd(
    device const uint64_t *dY        [[buffer(0)]],
    device const uint64_t *G         [[buffer(1)]],
    device const uint64_t *U         [[buffer(2)]],
    device uint64_t       *dG_out    [[buffer(3)]],
    device uint64_t       *dU_out    [[buffer(4)]],
    device const uint32_t *cfg       [[buffer(5)]], /* [total_elems] */
    device atomic_uint    *err_flags [[buffer(6)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid >= cfg[0]) return;
    uint64_t dy_w = dY[tid];
    uint64_t g_w = G[tid];
    uint64_t u_w = U[tid];
    uint64_t s_mag = fold_sigmoid_mag_q(g_w, err_flags);
    dp64_t dy = dp64_unpack(dy_w, err_flags);
    if (dy.present == 0U) {
        dU_out[tid] = 0ULL;
        dG_out[tid] = 0ULL;
        return;
    }
    /* dU = σ_2(g) * dY */
    uint64_t du_mag = u128_round_div_pow2(u128_mul64(s_mag, dy.mag), UNISON_B, err_flags);
    dU_out[tid] = dp64_pack_checked(dy.dir, du_mag, err_flags);
    /* dG = dY * U * ρ(frac(|g|)) * σ_2(g) * (1 - σ_2(g)) */
    uint64_t dy_u = dp64_mul(dy_w, u_w, err_flags);
    if (dy_u == 0ULL) {
        dG_out[tid] = 0ULL;
    } else {
        uint64_t s_comp = (s_mag < UNISON_UNIT) ? (UNISON_UNIT - s_mag) : 0ULL;
        uint64_t s_prod = u128_round_div_pow2(u128_mul64(s_mag, s_comp), UNISON_B, err_flags);
        dp64_t gp = dp64_unpack(g_w, err_flags);
        uint64_t r = (gp.present != 0U) ? (gp.mag & UNISON_MASK_B) : 0ULL;
        uint64_t rho = rho_dyadic_mag(r, err_flags);
        uint64_t sd = u128_round_div_pow2(u128_mul64(s_prod, rho), UNISON_B, err_flags);
        dp64_t dd = dp64_unpack(dy_u, err_flags);
        uint64_t m = u128_round_div_pow2(u128_mul64(dd.mag, sd), UNISON_B, err_flags);
        dG_out[tid] = dp64_pack_checked(dd.dir, m, err_flags);
    }
}



/* Exact Unison v2.1 `Fold-SwiGLU` forward & C^1 backward (`UnisonV2.Core.Block.foldSwiGluCoord`) */
kernel void prod_fold_swiglu_fwd(
    device const uint64_t *G         [[buffer(0)]],
    device const uint64_t *U         [[buffer(1)]],
    device uint64_t       *Y         [[buffer(2)]],
    device const uint32_t *cfg       [[buffer(3)]], /* [total_elems] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid >= cfg[0]) return;
    dp64_t g = dp64_unpack(G[tid], err_flags);
    dp64_t u = dp64_unpack(U[tid], err_flags);
    if (g.present == 0U || u.present == 0U) {
        Y[tid] = 0ULL;
        return;
    }
    uint64_t s_mag = fold_sigmoid_mag_q(G[tid], err_flags);
    uint64_t sw_mag = u128_round_div_pow2(u128_mul64(g.mag, s_mag), UNISON_B, err_flags);
    uint64_t out_mag = u128_round_div_pow2(u128_mul64(sw_mag, u.mag), UNISON_B, err_flags);
    Y[tid] = dp64_pack_checked(g.dir ^ u.dir, out_mag, err_flags);
}

kernel void prod_fold_swiglu_bwd(
    device const uint64_t *dY        [[buffer(0)]],
    device const uint64_t *G         [[buffer(1)]],
    device const uint64_t *U         [[buffer(2)]],
    device uint64_t       *dG_out    [[buffer(3)]],
    device uint64_t       *dU_out    [[buffer(4)]],
    device const uint32_t *cfg       [[buffer(5)]], /* [total_elems] */
    device atomic_uint    *err_flags [[buffer(6)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid >= cfg[0]) return;
    uint64_t dy_w = dY[tid];
    uint64_t g_w = G[tid];
    uint64_t u_w = U[tid];
    dp64_t dy = dp64_unpack(dy_w, err_flags);
    if (dy.present == 0U) {
        dU_out[tid] = 0ULL;
        dG_out[tid] = 0ULL;
        return;
    }
    dp64_t gp = dp64_unpack(g_w, err_flags);
    uint64_t s_mag = fold_sigmoid_mag_q(g_w, err_flags);
    /* dU = dY * (g * sigma_2(g)) */
    if (gp.present == 0U) {
        dU_out[tid] = 0ULL;
    } else {
        uint64_t sw_mag = u128_round_div_pow2(u128_mul64(gp.mag, s_mag), UNISON_B, err_flags);
        uint64_t du_mag = u128_round_div_pow2(u128_mul64(dy.mag, sw_mag), UNISON_B, err_flags);
        dU_out[tid] = dp64_pack_checked(dy.dir ^ gp.dir, du_mag, err_flags);
    }
    /* dG = dY * U * (sigma_2(g) + g * rho(frac(|g|)) * sigma_2(g) * (1 - sigma_2(g))) */
    uint64_t dy_u = dp64_mul(dy_w, u_w, err_flags);
    if (dy_u == 0ULL) {
        dG_out[tid] = 0ULL;
    } else {
        uint64_t swish_d = dp64_pack_checked(0U, s_mag, err_flags);
        if (gp.present != 0U) {
            uint64_t s_comp = (s_mag < UNISON_UNIT) ? (UNISON_UNIT - s_mag) : 0ULL;
            uint64_t s_prod = u128_round_div_pow2(u128_mul64(s_mag, s_comp), UNISON_B, err_flags);
            uint64_t r = gp.mag & UNISON_MASK_B;
            uint64_t rho = rho_dyadic_mag(r, err_flags);
            uint64_t sd = u128_round_div_pow2(u128_mul64(s_prod, rho), UNISON_B, err_flags);
            uint64_t g_sd_mag = u128_round_div_pow2(u128_mul64(gp.mag, sd), UNISON_B, err_flags);
            uint64_t g_sd_w = dp64_pack_checked(gp.dir, g_sd_mag, err_flags);
            swish_d = dp64_add(swish_d, g_sd_w, err_flags);
        }
        dG_out[tid] = dp64_mul(dy_u, swish_d, err_flags);
    }
}

/* Production B-Tap Half-One Re-Entry Scan Forward & Backward (100% GPU-Parallel, Bit-Exact with Cache) */
kernel void prod_reentry_btap_fwd(
    device const uint64_t *Y         [[buffer(0)]], /* [B_seq, T, d] */
    device uint64_t       *H_out     [[buffer(1)]], /* [B_seq, T, d] (shifted causal: H_{t-1}!) */
    device const uint32_t *cfg       [[buffer(2)]], /* [B_seq, T, d, causal_shift] */
    device atomic_uint    *err_flags [[buffer(3)]],
    device const uint32_t *doc_start [[buffer(4)]], /* [B_seq, T] */
    uint3 gid [[thread_position_in_grid]])
{
    uint32_t B_seq = cfg[0];
    uint32_t T = cfg[1];
    uint32_t d = cfg[2];
    uint32_t cshift = cfg[3]; /* 1 = output H_{t-1} (strictly causal prior image!), 0 = H_t */
    uint32_t c = gid.x;
    uint32_t t = gid.y;
    uint32_t b = gid.z;
    if (b >= B_seq || t >= T || c >= d) return;
    uint32_t d0 = doc_start[(uint64_t)b * (uint64_t)T + (uint64_t)t];
    if (d0 > t) d0 = t;

    uint64_t out_idx = (((uint64_t)b * (uint64_t)T + (uint64_t)t) * (uint64_t)d) + (uint64_t)c;
    if (cshift != 0U && t <= d0) {
        H_out[out_idx] = 0ULL;
        return;
    }
    uint32_t end_t = (cshift != 0U) ? (t - 1U) : t;
    uint32_t start = (end_t + 1U > UNISON_B) ? (end_t + 1U - UNISON_B) : 0U;
    if (start < d0) start = d0;
    uint32_t len = (end_t + 1U) - start;
    acc128_t acc = acc128_empty();
    for (uint32_t k = 0U; k < len; ++k) {
        uint64_t idx = (((uint64_t)b * (uint64_t)T + (uint64_t)(start + k)) * (uint64_t)d) + (uint64_t)c;
        dp64_t y = dp64_unpack(Y[idx], err_flags);
        if (y.present) {
            acc128_add_u128(acc, y.dir, u128_shl(u128_from_u64(y.mag), k), err_flags);
        }
    }
    H_out[out_idx] = acc128_resolve_shift(acc, len, err_flags);
}

kernel void prod_reentry_btap_bwd(
    device const uint64_t *dH        [[buffer(0)]], /* [B_seq, T, d] */
    device uint64_t       *dY_out    [[buffer(1)]], /* [B_seq, T, d] accumulates into dY_out */
    device const uint32_t *cfg       [[buffer(2)]], /* [B_seq, T, d, causal_shift] */
    device atomic_uint    *err_flags [[buffer(3)]],
    device const uint32_t *doc_start [[buffer(4)]], /* [B_seq, T] */
    uint3 gid [[thread_position_in_grid]])
{
    uint32_t B_seq = cfg[0];
    uint32_t T = cfg[1];
    uint32_t d = cfg[2];
    uint32_t cshift = cfg[3];
    uint32_t c = gid.x;
    uint32_t s = gid.y; /* source position s */
    uint32_t b = gid.z;
    if (b >= B_seq || s >= T || c >= d) return;

    /* Position `s` contributes to `H[t]` iff `t` stays in the same document (`doc_start[b,t] <= s`). */
    uint32_t t_start = s + cshift;
    uint32_t t_max = s + cshift + UNISON_B;
    if (t_max > T) t_max = T;

    acc128_t acc = acc128_empty();
    for (uint32_t t = t_start; t < t_max; ++t) {
        if (doc_start[(uint64_t)b * (uint64_t)T + (uint64_t)t] > s) break;
        uint32_t end_t = t - cshift;
        uint32_t dist = (end_t - s) + 1U; /* 1 .. B */
        uint64_t dh_idx = (((uint64_t)b * (uint64_t)T + (uint64_t)t) * (uint64_t)d) + (uint64_t)c;
        dp64_t dh = dp64_unpack(dH[dh_idx], err_flags);
        if (dh.present) {
            /* Scale by 2^(B - dist), resolve by dividing by 2^B at end */
            acc128_add_u128(acc, dh.dir, u128_shl(u128_from_u64(dh.mag), UNISON_B - dist), err_flags);
        }
    }
    uint64_t grad_s = acc128_resolve_shift(acc, UNISON_B, err_flags);
    uint64_t out_idx = (((uint64_t)b * (uint64_t)T + (uint64_t)s) * (uint64_t)d) + (uint64_t)c;
    dY_out[out_idx] = dp64_add(dY_out[out_idx], grad_s, err_flags);
}

/* Exact elementwise Half-One blend `(1/2) a ⊕ (1/2) b` & additive vector op */
kernel void prod_halfone_blend(
    device const uint64_t *A         [[buffer(0)]],
    device const uint64_t *B         [[buffer(1)]],
    device uint64_t       *C         [[buffer(2)]],
    device const uint32_t *cfg       [[buffer(3)]], /* [N] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid >= cfg[0]) return;
    acc128_t acc = acc128_empty();
    dp64_t a = dp64_unpack(A[tid], err_flags);
    dp64_t b = dp64_unpack(B[tid], err_flags);
    if (a.present) acc128_add_u64(acc, a.dir, a.mag, err_flags);
    if (b.present) acc128_add_u64(acc, b.dir, b.mag, err_flags);
    C[tid] = acc128_resolve_shift(acc, 1U, err_flags);
}

kernel void prod_vec_add(
    device const uint64_t *A         [[buffer(0)]],
    device const uint64_t *B         [[buffer(1)]],
    device uint64_t       *C         [[buffer(2)]],
    device const uint32_t *cfg       [[buffer(3)]], /* [N] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid >= cfg[0]) return;
    C[tid] = dp64_add(A[tid], B[tid], err_flags);
}

/* Output Loss (Range-Reduced Surprisal Q40) & Global C^1 Logit Adjoint per token row */
kernel void prod_loss_and_logit_grad(
    device const uint64_t *logits    [[buffer(0)]], /* [N_tok, V] */
    device const uint32_t *targets   [[buffer(1)]], /* [N_tok]    */
    device uint64_t       *dlogits   [[buffer(2)]], /* [N_tok, V] (can be dummy if compute_grad==0) */
    device uint64_t       *loss_lo   [[buffer(3)]], /* [N_tok] Q40 lo */
    device uint64_t       *loss_hi   [[buffer(4)]], /* [N_tok] Q40 hi */
    device const uint32_t *cfg       [[buffer(5)]], /* [N_tok, V, compute_grad] */
    device atomic_uint    *err_flags [[buffer(6)]],
    uint row [[thread_position_in_grid]])
{
    uint32_t N_tok = cfg[0];
    uint32_t V = cfg[1];
    uint32_t do_grad = cfg[2];
    if (row >= N_tok) return;

    uint64_t base = (uint64_t)row * (uint64_t)V;
    uint32_t target = targets[row];

    ceil_int_t M = dp64_ceil_int(logits[base], err_flags);
    for (uint32_t v = 1U; v < V; ++v) {
        ceil_int_t cv = dp64_ceil_int(logits[base + v], err_flags);
        if (ceil_int_lt(M, cv)) M = cv;
    }

    uint64_t zQ40 = 0ULL;
    for (uint32_t v = 0U; v < V; ++v) {
        uint64_t q = 0ULL;
        uint64_t r = 0ULL;
        gap_from_ceil(M, logits[base + v], &q, &r, err_flags);
        zQ40 += psi_f_q40(q, r, err_flags);
    }

    /* Surprisal Q40 */
    uint64_t qy = 0ULL;
    uint64_t ry = 0ULL;
    gap_from_ceil(M, logits[base + target], &qy, &ry, err_flags);
    uint64_t poly_den = 3ULL << 48U;
    uint64_t poly_num = poly_den + (ry << 25U) + (ry * ry);
    uint64_t p_lo = 0ULL;
    uint64_t p_hi = 0ULL;
    ln_unit_interval_q40(poly_num, poly_den, &p_lo, &p_hi, err_flags);

    if (zQ40 != 0ULL) {
        uint32_t b = bit_floor_log2_u64(zQ40);
        uint64_t m_lo = 0ULL;
        uint64_t m_hi = 0ULL;
        ln_unit_interval_q40(zQ40, (1ULL << b), &m_lo, &m_hi, err_flags);
        if (b >= 40U) {
            uint64_t eZ = (uint64_t)(b - 40U);
            loss_lo[row] = (qy + eZ) * UNISON_LN2_Q40_LO + p_lo + m_lo;
            loss_hi[row] = (qy + eZ) * UNISON_LN2_Q40_HI + p_hi + m_hi;
        } else {
            uint64_t sh = (uint64_t)(40U - b);
            uint64_t pos_lo = qy * UNISON_LN2_Q40_LO + p_lo + m_lo;
            uint64_t pos_hi = qy * UNISON_LN2_Q40_HI + p_hi + m_hi;
            loss_lo[row] = (pos_lo > sh * UNISON_LN2_Q40_HI) ? (pos_lo - sh * UNISON_LN2_Q40_HI) : 0ULL;
            loss_hi[row] = (pos_hi > sh * UNISON_LN2_Q40_LO) ? (pos_hi - sh * UNISON_LN2_Q40_LO) : 0ULL;
        }
    } else {
        loss_lo[row] = 0ULL;
        loss_hi[row] = 0ULL;
    }

    if (do_grad == 0U) return;

    /* Exact global C^1 adjoint of sum-of-token surprisals (preserves full B=24 precision at large V!) */
    for (uint32_t v = 0U; v < V; ++v) {
        uint64_t q = 0ULL;
        uint64_t r = 0ULL;
        gap_from_ceil(M, logits[base + v], &q, &r, err_flags);
        uint64_t m = psi_f_q40(q, r, err_flags);
        uint64_t p_mag = (zQ40 != 0ULL) ? u128_round_div64(u128_shl(u128_from_u64(m), UNISON_B), zQ40, err_flags) : 0ULL;
        uint64_t rho = rho_dyadic_mag(r, err_flags);
        if (v == target) {
            uint64_t diff = (p_mag < UNISON_UNIT) ? (UNISON_UNIT - p_mag) : 0ULL;
            uint64_t gm = u128_round_div_pow2(u128_mul64(diff, rho), UNISON_B, err_flags);
            dlogits[base + v] = dp64_pack_checked(1U, gm, err_flags);
        } else {
            uint64_t gm = u128_round_div_pow2(u128_mul64(p_mag, rho), UNISON_B, err_flags);
            dlogits[base + v] = dp64_pack_checked(0U, gm, err_flags);
        }
    }
}

/* Embedding Lookup Forward & Scatter Backward */
kernel void prod_embed_fwd(
    device const uint32_t *tokens    [[buffer(0)]], /* [N_tok] */
    device const uint64_t *E         [[buffer(1)]], /* [V, d]  */
    device uint64_t       *X_out     [[buffer(2)]], /* [N_tok, d] */
    device const uint32_t *cfg       [[buffer(3)]], /* [N_tok, d] */
    uint2 gid [[thread_position_in_grid]])
{
    uint32_t N_tok = cfg[0];
    uint32_t d = cfg[1];
    uint32_t c = gid.x;
    uint32_t i = gid.y;
    if (i >= N_tok || c >= d) return;
    uint32_t tok = tokens[i];
    X_out[(uint64_t)i * (uint64_t)d + (uint64_t)c] = E[(uint64_t)tok * (uint64_t)d + (uint64_t)c];
}

kernel void prod_embed_bwd(
    device const uint32_t *tokens    [[buffer(0)]], /* [N_tok] */
    device const uint64_t *dX        [[buffer(1)]], /* [N_tok, d] */
    device uint64_t       *dE        [[buffer(2)]], /* [V, d] accumulates into dE */
    device const uint32_t *cfg       [[buffer(3)]], /* [N_tok, V, d] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint2 gid [[thread_position_in_grid]])
{
    uint32_t N_tok = cfg[0];
    uint32_t V = cfg[1];
    uint32_t d = cfg[2];
    uint32_t c = gid.x;
    uint32_t v = gid.y;
    if (v >= V || c >= d) return;

    acc128_t acc = acc128_empty();
    uint64_t idx = (uint64_t)v * (uint64_t)d + (uint64_t)c;
    dp64_t existing = dp64_unpack(dE[idx], err_flags);
    if (existing.present) acc128_add_u64(acc, existing.dir, existing.mag, err_flags);

    for (uint32_t i = 0U; i < N_tok; ++i) {
        if (tokens[i] == v) {
            dp64_t dx = dp64_unpack(dX[(uint64_t)i * (uint64_t)d + (uint64_t)c], err_flags);
            if (dx.present) acc128_add_u64(acc, dx.dir, dx.mag, err_flags);
        }
    }
    dE[idx] = acc128_resolve_shift(acc, 0U, err_flags);
}

/* Reduce per-row dgamma [N_rows, d] -> dgamma [d] */
kernel void prod_reduce_rows(
    device const uint64_t *rows      [[buffer(0)]], /* [N_rows, d] */
    device uint64_t       *out_vec   [[buffer(1)]], /* [d]         */
    device const uint32_t *cfg       [[buffer(2)]], /* [N_rows, d, accum_add] */
    device atomic_uint    *err_flags [[buffer(3)]],
    uint c [[thread_position_in_grid]])
{
    uint32_t N_rows = cfg[0];
    uint32_t d = cfg[1];
    uint32_t accum_add = cfg[2];
    if (c >= d) return;
    acc128_t acc = acc128_empty();
    if (accum_add != 0U) {
        dp64_t ex = dp64_unpack(out_vec[c], err_flags);
        if (ex.present) acc128_add_u64(acc, ex.dir, ex.mag, err_flags);
    }
    for (uint32_t r = 0U; r < N_rows; ++r) {
        dp64_t x = dp64_unpack(rows[(uint64_t)r * (uint64_t)d + (uint64_t)c], err_flags);
        if (x.present) acc128_add_u64(acc, x.dir, x.mag, err_flags);
    }
    out_vec[c] = acc128_resolve_shift(acc, 0U, err_flags);
}

/*
 * Universal Zero-`sqrt` / Zero-`ε` Rational `L_1`-EMA & Pure Polarity Descent Optimizer (`UNISON-07` + Section 16):
 * mode == 0 (Option A): `m_t = (1/2) m_{t-1} ⊕ (1/2) g_t`, `s_t = ((t-1)*s_{t-1} + |g_t|) / t`
 * mode == 1 (Option B): `m_t = (1 - 2^-k1) m_{t-1} ⊕ 2^-k1 g_t`, `s_t = (1 - 2^-k2) s_{t-1} + 2^-k2 |g_t|`
 * mode == 2 (Pure SFT Polarity Descent / Dyadic Lion, Learning.lean Sec 16):
 *           `m_t = (1 - 2^-k1) m_{t-1} ⊕ 2^-k1 g_t`, `D_i = polarityDescentDir(m_t)` (exact unit mag, zero div, zero `S_state`!).
 * Also supports `restart_mode == 1`: strict descent opposite `G[tid]` (`<G, -D> > 0`!).
 */
kernel void prod_l1_ema_dir(
    device const uint64_t *G         [[buffer(0)]],
    device uint64_t       *M_state   [[buffer(1)]],
    device uint64_t       *S_state   [[buffer(2)]], /* unsigned scale mag at B=24 */
    device uint64_t       *D_out     [[buffer(3)]], /* descent direction (to ADD to W) */
    device const uint32_t *cfg       [[buffer(4)]], /* [N, mode, k1, k2, step_num, restart_only] */
    device atomic_uint    *err_flags [[buffer(5)]],
    uint tid [[thread_position_in_grid]])
{
    uint32_t N = cfg[0];
    if (tid >= N) return;
    uint32_t mode = cfg[1];
    uint32_t k1 = cfg[2];
    uint32_t k2 = cfg[3];
    uint32_t step_num = cfg[4]; /* >= 1 */
    uint32_t restart_only = cfg[5];

    dp64_t g = dp64_unpack(G[tid], err_flags);
    uint64_t m_cur = M_state[tid];

    if (mode == 2U) {
        /* Formally proved `polarityDescentDir` (Learning.lean Section 16): pure SFT unit polarity,
         * skips `S_state` reads/writes and eliminates division completely. */
        if (restart_only == 0U) {
            if (step_num <= 1U) {
                acc128_t ma = acc128_empty();
                if (g.present) acc128_add_u64(ma, g.dir, g.mag, err_flags);
                m_cur = acc128_resolve_shift(ma, k1, err_flags);
            } else {
                uint64_t w1 = (1ULL << k1) - 1ULL;
                acc128_t ma = acc128_empty();
                dp64_t mp = dp64_unpack(m_cur, err_flags);
                if (mp.present) acc128_add_u128(ma, mp.dir, u128_mul64(w1, mp.mag), err_flags);
                if (g.present) acc128_add_u64(ma, g.dir, g.mag, err_flags);
                m_cur = acc128_resolve_shift(ma, k1, err_flags);
            }
            M_state[tid] = m_cur;
        }
        uint64_t numer_w = (restart_only != 0U) ? G[tid] : m_cur;
        dp64_t dn = dp64_unpack(numer_w, err_flags);
        if (dn.present == 0U) {
            D_out[tid] = 0ULL;
            return;
        }
        D_out[tid] = dp64_pack_checked(1U - dn.dir, UNISON_UNIT, err_flags);
        return;
    }

    uint64_t s_cur = S_state[tid];

    if (restart_only == 0U) {
        /* Update S_state and M_state using formally proved active-coordinate `activeL1EmaScale` (zero dilution!) */
        if (step_num <= 1U) {
            s_cur = g.present ? g.mag : 0ULL;
            if (mode == 0U) {
                acc128_t ma = acc128_empty();
                if (g.present) acc128_add_u64(ma, g.dir, g.mag, err_flags);
                m_cur = acc128_resolve_shift(ma, 1U, err_flags);
            } else {
                /* Exact EMA from m_0 = absent: m_1 = g_1 / 2^k1 (unit total impulse weight = 1, zero 2^k1 batch-1 spike!) */
                acc128_t ma = acc128_empty();
                if (g.present) acc128_add_u64(ma, g.dir, g.mag, err_flags);
                m_cur = acc128_resolve_shift(ma, k1, err_flags);
            }
        } else if (mode == 0U) {
            /* Option A: active-coordinate cumulative count mean + Half-One moment */
            if (g.present != 0U) {
                if (s_cur == 0ULL) {
                    s_cur = g.mag;
                    acc128_t ma = acc128_empty();
                    acc128_add_u64(ma, g.dir, g.mag, err_flags);
                    m_cur = acc128_resolve_shift(ma, 1U, err_flags);
                } else {
                    u128_t s_num = u128_add_u64(u128_mul64((uint64_t)(step_num - 1U), s_cur), g.mag, err_flags);
                    s_cur = u128_round_div64(s_num, (uint64_t)step_num, err_flags);
                    if (s_cur == 0ULL) s_cur = 1ULL;
                    acc128_t ma = acc128_empty();
                    dp64_t mp = dp64_unpack(m_cur, err_flags);
                    if (mp.present) acc128_add_u64(ma, mp.dir, mp.mag, err_flags);
                    acc128_add_u64(ma, g.dir, g.mag, err_flags);
                    m_cur = acc128_resolve_shift(ma, 1U, err_flags);
                }
            } else {
                acc128_t ma = acc128_empty();
                dp64_t mp = dp64_unpack(m_cur, err_flags);
                if (mp.present) acc128_add_u64(ma, mp.dir, mp.mag, err_flags);
                m_cur = acc128_resolve_shift(ma, 1U, err_flags);
            }
        } else {
            /* Option B: formally proved `activeL1EmaScale` (`ceilDivPow2`) + sublayer-depth holding `k1`, `k2` */
            if (g.present != 0U) {
                if (s_cur == 0ULL) {
                    /* First active observation: exact scale `s = |g|`, exact EMA `m = g / 2^k1` (zero 2^k1 spike!) */
                    s_cur = g.mag;
                    acc128_t ma = acc128_empty();
                    acc128_add_u64(ma, g.dir, g.mag, err_flags);
                    m_cur = acc128_resolve_shift(ma, k1, err_flags);
                } else {
                    if (mode == 3U) {
                        /* Formally proved `activeL2RmsScale` (Learning.lean Sec. 17): pure-unsigned L_2-Adam, zero eps! */
                        u128_t v_prev = u128_mul64(s_cur, s_cur);
                        if (k2 < 64U && (v_prev.hi >> (64U - k2)) != 0ULL) flag_err(err_flags, 1U);
                        u128_t v_dec = u128_sub(u128_shl(v_prev, k2), v_prev);
                        u128_t v_num = u128_add(v_dec, u128_mul64(g.mag, g.mag), err_flags);
                        u128_t v_new = u128_ceil_div_pow2_128(v_num, k2);
                        s_cur = u128_ceil_int_root(v_new, err_flags);
                    } else {
                        uint64_t w2 = (1ULL << k2) - 1ULL;
                        u128_t s_num = u128_add_u64(u128_mul64(w2, s_cur), g.mag, err_flags);
                        s_cur = u128_ceil_div_pow2(s_num, k2, err_flags);
                    }

                    uint64_t w1 = (1ULL << k1) - 1ULL;
                    acc128_t ma = acc128_empty();
                    dp64_t mp = dp64_unpack(m_cur, err_flags);
                    if (mp.present) acc128_add_u128(ma, mp.dir, u128_mul64(w1, mp.mag), err_flags);
                    acc128_add_u64(ma, g.dir, g.mag, err_flags);
                    m_cur = acc128_resolve_shift(ma, k1, err_flags);
                }
            } else {
                /* Absent gradient: `activeL1EmaScale_absent_invariant` preserves `s_cur` unchanged! */
                uint64_t w1 = (1ULL << k1) - 1ULL;
                acc128_t ma = acc128_empty();
                dp64_t mp = dp64_unpack(m_cur, err_flags);
                if (mp.present) acc128_add_u128(ma, mp.dir, u128_mul64(w1, mp.mag), err_flags);
                m_cur = acc128_resolve_shift(ma, k1, err_flags);
            }
        }
        S_state[tid] = s_cur;
        M_state[tid] = m_cur;
    }

    uint64_t numer_w = (restart_only != 0U) ? G[tid] : m_cur;
    dp64_t dn = dp64_unpack(numer_w, err_flags);
    if (dn.present == 0U) {
        D_out[tid] = 0ULL;
        return;
    }
    /* Formally proved `unitBoundedDenom = max(s_cur, |numer|)`: zero eps & exact `|D_i| <= 1.0`! */
    uint64_t denom = (s_cur < dn.mag) ? dn.mag : s_cur;
    uint64_t d_mag = u128_round_div64(u128_shl(u128_from_u64(dn.mag), UNISON_B), denom, err_flags);
    D_out[tid] = dp64_pack_checked(1U - dn.dir, d_mag, err_flags);
}

/* Candidate weight perturbation with formally proved `fanInStepShift` & `decoupledDecayMag` (`Learning.lean`):
 * `W_dec = W_base - roundDivPow2(tot_sh + wd_off, W_base)` (on 2D matrices marked by bit 31 when `wd_off > 0`),
 * `W_cand[i] = W_dec ⊕ (D[i] / 2^(k_shift + sh_p))`. Zero floats, zero signed ints, exact invariant radius! */
kernel void prod_apply_dyadic_step(
    device const uint64_t *W_base      [[buffer(0)]],
    device const uint64_t *D           [[buffer(1)]],
    device uint64_t       *W_out       [[buffer(2)]],
    device const uint32_t *param_shift [[buffer(3)]], /* [N] bit31=has_wd, bits0..30=sh_param */
    device const uint32_t *cfg         [[buffer(4)]], /* [N, k_shift, wd_off] */
    device atomic_uint    *err_flags   [[buffer(5)]],
    uint tid [[thread_position_in_grid]])
{
    uint32_t N = cfg[0];
    uint32_t k_shift = cfg[1];
    uint32_t wd_off = cfg[2];
    if (tid >= N) return;
    dp64_t d = dp64_unpack(D[tid], err_flags);
    if (d.present == 0U) {
        W_out[tid] = W_base[tid];
        return;
    }
    uint32_t ps_raw = param_shift[tid];
    uint32_t has_wd = (ps_raw >> 31U) & 1U;
    uint32_t tot_sh = k_shift + (ps_raw & 0x7FFFFFFFU);
    uint64_t w_cur = W_base[tid];
    if (wd_off != 0U && has_wd != 0U) {
        dp64_t wb = dp64_unpack(w_cur, err_flags);
        if (wb.present != 0U) {
            uint32_t dec_sh = tot_sh + wd_off;
            uint64_t dec_mag = (dec_sh < 63U) ? u128_round_div_pow2(u128_from_u64(wb.mag), dec_sh, err_flags) : 0ULL;
            if (dec_mag >= wb.mag) {
                w_cur = 0ULL;
            } else if (dec_mag > 0ULL) {
                w_cur = dp64_pack_checked(wb.dir, wb.mag - dec_mag, err_flags);
            }
        }
    }
    uint64_t step_mag = (tot_sh < 63U) ? u128_round_div_pow2(u128_from_u64(d.mag), tot_sh, err_flags) : 0ULL;
    if (step_mag == 0ULL) {
        W_out[tid] = w_cur;
        return;
    }
    uint64_t step_w = dp64_pack_checked(d.dir, step_mag, err_flags);
    W_out[tid] = dp64_add(w_cur, step_w, err_flags);
}

/* ============================================================================
 * HIGH-THROUGHPUT BIT-EXACT 32x64 (2x4 REGISTER-BLOCKED) GEMM KERNELS (M3 ULTRA)
 * 16x16 threads compute a 32x64 output tile using packed uint32_t (dir<<31|mag)
 * shared memory and exact unsigned biased-2^63 tile accumulation when all tile
 * magnitudes < 2^29 (16 products < 2^62 < 2^63 => zero overflow/underflow!),
 * with automatic bit-exact u128_mul64 fallback whenever any mag >= 2^29.
 * 100% bit-identical to Lean `UnisonV2.Core.DyadicCarrier.fusedInner`.
 * ============================================================================ */

constant uint32_t TILE_SZ = 16U;
constant uint64_t UNISON_FAST29 = (1ULL << 29U);
constant uint64_t UNISON_FAST30 = (1ULL << 30U);
constant uint64_t UNISON_FAST31 = (1ULL << 31U);
constant uint64_t UNISON_BIAS63 = (1ULL << 63U);

inline uint32_t gemm_wide_tier(uint64_t mag) {
    if (mag >= UNISON_FAST31) return 4U;
    if (mag >= UNISON_FAST30) return 2U;
    if (mag >= UNISON_FAST29) return 1U;
    return 0U;
}

inline void acc128_merge_biased(thread acc128_t &acc, uint64_t biased, device atomic_uint *err_flags) {
    if (biased > UNISON_BIAS63) {
        acc.held = u128_add_u64(acc.held, biased - UNISON_BIAS63, err_flags);
    } else if (biased < UNISON_BIAS63) {
        acc.ret = u128_add_u64(acc.ret, UNISON_BIAS63 - biased, err_flags);
    }
}

/* 32x64 (2x4 register-blocked) GEMM NT: `C[M, N] = A[M, K] * B[N, K]^T` */
/* DyadicCarrier.posOffset at W=29, with no shift, rounding or loss.
 * Only tier zero uses the encoded value. Other tiers keep their original paths. */
inline uint32_t nt29_offset(uint32_t packed) {
    uint32_t mag = packed & UNISON_MAG32;
    uint32_t mid = 1U << 29U;
    if (mag >= mid) return mid;
    return (packed & UNISON_SIGN32) ? (mid - mag) : (mid + mag);
}

/* P=sum(uv), C=H(sum(u)+sum(v)), D=P+16*H^2-C, H=2^29.
 * 0 < C-P < 2^63, C and P both fit u64. Return the exact old biased word.
 * The order of these subtractions matters for unsigned safety. */
inline uint64_t nt29_bias(uint64_t p, uint64_t a, uint64_t b) {
    return (3ULL << 62U) - ((a + b) - p);
}

kernel void prod_gemm_nt_tiled(
    device const uint64_t *A         [[buffer(0)]], /* [M, K] */
    device const uint64_t *B         [[buffer(1)]], /* [N, K] */
    device uint64_t       *C         [[buffer(2)]], /* [M, N] */
    device const uint32_t *cfg       [[buffer(3)]], /* [M, N, K, extra_shift, accum_add] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint2 gid  [[thread_position_in_grid]],
    uint2 lid  [[thread_position_in_threadgroup]],
    uint2 tgid [[threadgroup_position_in_grid]])
{
    uint32_t M = cfg[0];
    uint32_t N = cfg[1];
    uint32_t K = cfg[2];
    uint32_t extra_shift = cfg[3];
    uint32_t accum_add = cfg[4];

    /* Packed `uint32_t`: bit31 = dir, bits0..28 = mag (< 2^29 on fast path) */
    threadgroup uint32_t sA[32][17];
    threadgroup uint32_t sB[64][17];
    threadgroup atomic_uint tile_wide;
    threadgroup uint64_t sa29[32], sb29[64];

    if (lid.x == 0U && lid.y == 0U) atomic_store_explicit(&tile_wide, 0U, memory_order_relaxed);
    threadgroup_barrier(mem_flags::mem_threadgroup);

    uint32_t r0 = tgid.y * 32U + lid.y;
    uint32_t r1 = r0 + 16U;
    uint32_t c0 = tgid.x * 64U + lid.x;
    uint32_t c1 = c0 + 16U;
    uint32_t c2 = c0 + 32U;
    uint32_t c3 = c0 + 48U;

    acc128_t acc00 = acc128_empty(); acc128_t acc01 = acc128_empty();
    acc128_t acc02 = acc128_empty(); acc128_t acc03 = acc128_empty();
    acc128_t acc10 = acc128_empty(); acc128_t acc11 = acc128_empty();
    acc128_t acc12 = acc128_empty(); acc128_t acc13 = acc128_empty();

    uint32_t num_tiles = (K + TILE_SZ - 1U) / TILE_SZ;
    for (uint32_t tt = 0U; tt < num_tiles; ++tt) {
        uint32_t kk = tt * TILE_SZ + lid.x;
        uint32_t rawA[2], rawB[4];
        for (uint32_t p = 0U; p < 2U; ++p) {
            uint32_t ry = lid.y + p * 16U;
            uint32_t gr = tgid.y * 32U + ry;
            uint64_t wa = (gr < M && kk < K) ? A[(uint64_t)gr * (uint64_t)K + (uint64_t)kk] : 0ULL;
            if (wa == UNISON_SIGN64) { flag_err(err_flags, 2U); wa = 0ULL; }
            uint64_t am = wa & UNISON_MAG64;
            uint32_t tr = gemm_wide_tier(am);
            if (tr != 0U) atomic_fetch_or_explicit(&tile_wide, tr, memory_order_relaxed);
            rawA[p] = ((uint32_t)((wa >> 63U) & 1ULL) << 31U) | (uint32_t)am;
            sA[ry][lid.x] = nt29_offset(rawA[p]);
        }
        for (uint32_t p = 0U; p < 4U; ++p) {
            uint32_t ry = lid.y + p * 16U;
            uint32_t gn = tgid.x * 64U + ry;
            uint64_t wb = (gn < N && kk < K) ? B[(uint64_t)gn * (uint64_t)K + (uint64_t)kk] : 0ULL;
            if (wb == UNISON_SIGN64) { flag_err(err_flags, 2U); wb = 0ULL; }
            uint64_t bm = wb & UNISON_MAG64;
            uint32_t tr = gemm_wide_tier(bm);
            if (tr != 0U) atomic_fetch_or_explicit(&tile_wide, tr, memory_order_relaxed);
            rawB[p] = ((uint32_t)((wb >> 63U) & 1ULL) << 31U) | (uint32_t)bm;
            sB[ry][lid.x] = nt29_offset(rawB[p]);
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);

        uint32_t is_wide = atomic_load_explicit(&tile_wide, memory_order_relaxed);
        /* All groups read the tier before the second barrier. 96 rows are
         * shared over 2,048 output elements. Only an all-small slice is
         * eligible for exact midpoint-offset contraction. */
        if (is_wide == 0U) {
            uint32_t row = lid.y * 16U + lid.x;
            if (row < 32U) {
                uint64_t sum = 0ULL;
                for (uint32_t k = 0U; k < TILE_SZ; ++k) sum += sA[row][k];
                sa29[row] = sum << 29U;
            } else if (row < 96U) {
                uint64_t sum = 0ULL;
                for (uint32_t k = 0U; k < TILE_SZ; ++k) sum += sB[row-32U][k];
                sb29[row-32U] = sum << 29U;
            }
        } else if ((is_wide & 4U) == 0U) {
            /* Tier 1 or 2 needs the original 31-bit orientation encoding. */
            for (uint32_t p = 0U; p < 2U; ++p) sA[lid.y+p*16U][lid.x] = rawA[p];
            for (uint32_t p = 0U; p < 4U; ++p) sB[lid.y+p*16U][lid.x] = rawB[p];
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);

        if (is_wide == 0U) {
            uint64_t p00=0ULL, p01=0ULL, p02=0ULL, p03=0ULL;
            uint64_t p10=0ULL, p11=0ULL, p12=0ULL, p13=0ULL;
            for (uint32_t k = 0U; k < TILE_SZ; ++k) {
                uint32_t a0=sA[lid.y][k],     a1=sA[lid.y+16U][k];
                uint32_t b0=sB[lid.x][k],     b1=sB[lid.x+16U][k];
                uint32_t b2=sB[lid.x+32U][k], b3=sB[lid.x+48U][k];
                p00+=(uint64_t)a0*b0; p01+=(uint64_t)a0*b1;
                p02+=(uint64_t)a0*b2; p03+=(uint64_t)a0*b3;
                p10+=(uint64_t)a1*b0; p11+=(uint64_t)a1*b1;
                p12+=(uint64_t)a1*b2; p13+=(uint64_t)a1*b3;
            }
            uint64_t a0s=sa29[lid.y],     a1s=sa29[lid.y+16U];
            uint64_t b0s=sb29[lid.x],     b1s=sb29[lid.x+16U];
            uint64_t b2s=sb29[lid.x+32U], b3s=sb29[lid.x+48U];
            acc128_merge_biased(acc00, nt29_bias(p00,a0s,b0s), err_flags);
            acc128_merge_biased(acc01, nt29_bias(p01,a0s,b1s), err_flags);
            acc128_merge_biased(acc02, nt29_bias(p02,a0s,b2s), err_flags);
            acc128_merge_biased(acc03, nt29_bias(p03,a0s,b3s), err_flags);
            acc128_merge_biased(acc10, nt29_bias(p10,a1s,b0s), err_flags);
            acc128_merge_biased(acc11, nt29_bias(p11,a1s,b1s), err_flags);
            acc128_merge_biased(acc12, nt29_bias(p12,a1s,b2s), err_flags);
            acc128_merge_biased(acc13, nt29_bias(p13,a1s,b3s), err_flags);
        } else if ((is_wide & 4U) == 0U) {
            uint32_t chunk = (is_wide == 0U) ? 16U : ((is_wide == 1U) ? 8U : 2U);
            for (uint32_t k0 = 0U; k0 < TILE_SZ; k0 += chunk) {
                uint64_t b00 = UNISON_BIAS63; uint64_t b01 = UNISON_BIAS63;
                uint64_t b02 = UNISON_BIAS63; uint64_t b03 = UNISON_BIAS63;
                uint64_t b10 = UNISON_BIAS63; uint64_t b11 = UNISON_BIAS63;
                uint64_t b12 = UNISON_BIAS63; uint64_t b13 = UNISON_BIAS63;
                for (uint32_t k = k0; k < k0 + chunk; ++k) {
                    uint32_t pa0 = sA[lid.y][k];       uint32_t am0 = pa0 & UNISON_MAG32;
                    uint32_t pa1 = sA[lid.y + 16U][k]; uint32_t am1 = pa1 & UNISON_MAG32;
                    uint32_t pb0 = sB[lid.x][k];       uint32_t bm0 = pb0 & UNISON_MAG32;
                    uint32_t pb1 = sB[lid.x + 16U][k]; uint32_t bm1 = pb1 & UNISON_MAG32;
                    uint32_t pb2 = sB[lid.x + 32U][k]; uint32_t bm2 = pb2 & UNISON_MAG32;
                    uint32_t pb3 = sB[lid.x + 48U][k]; uint32_t bm3 = pb3 & UNISON_MAG32;

                    uint64_t p00 = (uint64_t)am0 * (uint64_t)bm0; b00 = (((pa0 ^ pb0) & UNISON_SIGN32) == 0U) ? (b00 + p00) : (b00 - p00);
                    uint64_t p01 = (uint64_t)am0 * (uint64_t)bm1; b01 = (((pa0 ^ pb1) & UNISON_SIGN32) == 0U) ? (b01 + p01) : (b01 - p01);
                    uint64_t p02 = (uint64_t)am0 * (uint64_t)bm2; b02 = (((pa0 ^ pb2) & UNISON_SIGN32) == 0U) ? (b02 + p02) : (b02 - p02);
                    uint64_t p03 = (uint64_t)am0 * (uint64_t)bm3; b03 = (((pa0 ^ pb3) & UNISON_SIGN32) == 0U) ? (b03 + p03) : (b03 - p03);
                    uint64_t p10 = (uint64_t)am1 * (uint64_t)bm0; b10 = (((pa1 ^ pb0) & UNISON_SIGN32) == 0U) ? (b10 + p10) : (b10 - p10);
                    uint64_t p11 = (uint64_t)am1 * (uint64_t)bm1; b11 = (((pa1 ^ pb1) & UNISON_SIGN32) == 0U) ? (b11 + p11) : (b11 - p11);
                    uint64_t p12 = (uint64_t)am1 * (uint64_t)bm2; b12 = (((pa1 ^ pb2) & UNISON_SIGN32) == 0U) ? (b12 + p12) : (b12 - p12);
                    uint64_t p13 = (uint64_t)am1 * (uint64_t)bm3; b13 = (((pa1 ^ pb3) & UNISON_SIGN32) == 0U) ? (b13 + p13) : (b13 - p13);
                }
                acc128_merge_biased(acc00, b00, err_flags); acc128_merge_biased(acc01, b01, err_flags);
                acc128_merge_biased(acc02, b02, err_flags); acc128_merge_biased(acc03, b03, err_flags);
                acc128_merge_biased(acc10, b10, err_flags); acc128_merge_biased(acc11, b11, err_flags);
                acc128_merge_biased(acc12, b12, err_flags); acc128_merge_biased(acc13, b13, err_flags);
            }
        } else {
            for (uint32_t k = 0U; k < TILE_SZ; ++k) {
                uint32_t gk = tt * TILE_SZ + k;
                if (gk >= K) break;
                uint64_t wa0 = (r0 < M) ? A[(uint64_t)r0 * (uint64_t)K + (uint64_t)gk] : 0ULL;
                uint64_t wa1 = (r1 < M) ? A[(uint64_t)r1 * (uint64_t)K + (uint64_t)gk] : 0ULL;
                uint64_t wb0 = (c0 < N) ? B[(uint64_t)c0 * (uint64_t)K + (uint64_t)gk] : 0ULL;
                uint64_t wb1 = (c1 < N) ? B[(uint64_t)c1 * (uint64_t)K + (uint64_t)gk] : 0ULL;
                uint64_t wb2 = (c2 < N) ? B[(uint64_t)c2 * (uint64_t)K + (uint64_t)gk] : 0ULL;
                uint64_t wb3 = (c3 < N) ? B[(uint64_t)c3 * (uint64_t)K + (uint64_t)gk] : 0ULL;
                dp64_t a0 = dp64_unpack(wa0, err_flags); dp64_t a1 = dp64_unpack(wa1, err_flags);
                dp64_t b0 = dp64_unpack(wb0, err_flags); dp64_t b1 = dp64_unpack(wb1, err_flags);
                dp64_t b2 = dp64_unpack(wb2, err_flags); dp64_t b3 = dp64_unpack(wb3, err_flags);
                if (a0.present && b0.present) acc128_add_u128(acc00, a0.dir ^ b0.dir, u128_mul64(a0.mag, b0.mag), err_flags);
                if (a0.present && b1.present) acc128_add_u128(acc01, a0.dir ^ b1.dir, u128_mul64(a0.mag, b1.mag), err_flags);
                if (a0.present && b2.present) acc128_add_u128(acc02, a0.dir ^ b2.dir, u128_mul64(a0.mag, b2.mag), err_flags);
                if (a0.present && b3.present) acc128_add_u128(acc03, a0.dir ^ b3.dir, u128_mul64(a0.mag, b3.mag), err_flags);
                if (a1.present && b0.present) acc128_add_u128(acc10, a1.dir ^ b0.dir, u128_mul64(a1.mag, b0.mag), err_flags);
                if (a1.present && b1.present) acc128_add_u128(acc11, a1.dir ^ b1.dir, u128_mul64(a1.mag, b1.mag), err_flags);
                if (a1.present && b2.present) acc128_add_u128(acc12, a1.dir ^ b2.dir, u128_mul64(a1.mag, b2.mag), err_flags);
                if (a1.present && b3.present) acc128_add_u128(acc13, a1.dir ^ b3.dir, u128_mul64(a1.mag, b3.mag), err_flags);
            }
        }
        if (lid.x == 0U && lid.y == 0U && is_wide != 0U) atomic_store_explicit(&tile_wide, 0U, memory_order_relaxed);
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint32_t sh = UNISON_B + extra_shift;
    uint32_t rs[2] = {r0, r1};
    uint32_t cs[4] = {c0, c1, c2, c3};
    acc128_t accs[8] = {acc00, acc01, acc02, acc03, acc10, acc11, acc12, acc13};
    for (uint32_t ir = 0U; ir < 2U; ++ir) {
        if (rs[ir] >= M) continue;
        for (uint32_t ic = 0U; ic < 4U; ++ic) {
            if (cs[ic] >= N) continue;
            uint64_t res = acc128_resolve_shift(accs[ir * 4U + ic], sh, err_flags);
            uint64_t idx = (uint64_t)rs[ir] * (uint64_t)N + (uint64_t)cs[ic];
            C[idx] = (accum_add != 0U) ? dp64_add(C[idx], res, err_flags) : res;
        }
    }
    (void)gid;
}

/* 32x64 (2x4 register-blocked) GEMM NN: `C[M, K] = A[M, N] * B[N, K]` */
kernel void prod_gemm_nn_tiled(
    device const uint64_t *A         [[buffer(0)]], /* [M, N] */
    device const uint64_t *B         [[buffer(1)]], /* [N, K] */
    device uint64_t       *C         [[buffer(2)]], /* [M, K] */
    device const uint32_t *cfg       [[buffer(3)]], /* [M, K, N, extra_shift, accum_add] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint2 lid  [[thread_position_in_threadgroup]],
    uint2 tgid [[threadgroup_position_in_grid]])
{
    uint32_t M = cfg[0];
    uint32_t K = cfg[1];
    uint32_t N = cfg[2];
    uint32_t extra_shift = cfg[3];
    uint32_t accum_add = cfg[4];

    threadgroup uint32_t sA[32][17];
    threadgroup uint32_t sB[16][65];
    threadgroup atomic_uint tile_wide;

    if (lid.x == 0U && lid.y == 0U) atomic_store_explicit(&tile_wide, 0U, memory_order_relaxed);
    threadgroup_barrier(mem_flags::mem_threadgroup);

    uint32_t r0 = tgid.y * 32U + lid.y;
    uint32_t r1 = r0 + 16U;
    uint32_t c0 = tgid.x * 64U + lid.x;
    uint32_t c1 = c0 + 16U;
    uint32_t c2 = c0 + 32U;
    uint32_t c3 = c0 + 48U;

    acc128_t acc00 = acc128_empty(); acc128_t acc01 = acc128_empty();
    acc128_t acc02 = acc128_empty(); acc128_t acc03 = acc128_empty();
    acc128_t acc10 = acc128_empty(); acc128_t acc11 = acc128_empty();
    acc128_t acc12 = acc128_empty(); acc128_t acc13 = acc128_empty();

    uint32_t num_tiles = (N + TILE_SZ - 1U) / TILE_SZ;
    for (uint32_t tt = 0U; tt < num_tiles; ++tt) {
        uint32_t na = tt * TILE_SZ + lid.x;
        uint32_t nb = tt * TILE_SZ + lid.y;
        for (uint32_t p = 0U; p < 2U; ++p) {
            uint32_t ry = lid.y + p * 16U;
            uint32_t gr = tgid.y * 32U + ry;
            uint64_t wa = (gr < M && na < N) ? A[(uint64_t)gr * (uint64_t)N + (uint64_t)na] : 0ULL;
            if (wa == UNISON_SIGN64) { flag_err(err_flags, 2U); wa = 0ULL; }
            uint64_t am = wa & UNISON_MAG64;
            uint32_t tr = gemm_wide_tier(am);
            if (tr != 0U) atomic_fetch_or_explicit(&tile_wide, tr, memory_order_relaxed);
            sA[ry][lid.x] = ((uint32_t)((wa >> 63U) & 1ULL) << 31U) | (uint32_t)am;
        }
        for (uint32_t p = 0U; p < 4U; ++p) {
            uint32_t cx = lid.x + p * 16U;
            uint32_t gc = tgid.x * 64U + cx;
            uint64_t wb = (nb < N && gc < K) ? B[(uint64_t)nb * (uint64_t)K + (uint64_t)gc] : 0ULL;
            if (wb == UNISON_SIGN64) { flag_err(err_flags, 2U); wb = 0ULL; }
            uint64_t bm = wb & UNISON_MAG64;
            uint32_t tr = gemm_wide_tier(bm);
            if (tr != 0U) atomic_fetch_or_explicit(&tile_wide, tr, memory_order_relaxed);
            sB[lid.y][cx] = ((uint32_t)((wb >> 63U) & 1ULL) << 31U) | (uint32_t)bm;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);

        uint32_t is_wide = atomic_load_explicit(&tile_wide, memory_order_relaxed);
        /* All SIMD groups must read the tier before lane zero can clear it. */
        threadgroup_barrier(mem_flags::mem_threadgroup);
        if ((is_wide & 4U) == 0U) {
            uint32_t chunk = (is_wide == 0U) ? 16U : ((is_wide == 1U) ? 8U : 2U);
            for (uint32_t n0 = 0U; n0 < TILE_SZ; n0 += chunk) {
                uint64_t b00 = UNISON_BIAS63; uint64_t b01 = UNISON_BIAS63;
                uint64_t b02 = UNISON_BIAS63; uint64_t b03 = UNISON_BIAS63;
                uint64_t b10 = UNISON_BIAS63; uint64_t b11 = UNISON_BIAS63;
                uint64_t b12 = UNISON_BIAS63; uint64_t b13 = UNISON_BIAS63;
                for (uint32_t n = n0; n < n0 + chunk; ++n) {
                    uint32_t pa0 = sA[lid.y][n];       uint32_t am0 = pa0 & UNISON_MAG32;
                    uint32_t pa1 = sA[lid.y + 16U][n]; uint32_t am1 = pa1 & UNISON_MAG32;
                    uint32_t pb0 = sB[n][lid.x];       uint32_t bm0 = pb0 & UNISON_MAG32;
                    uint32_t pb1 = sB[n][lid.x + 16U]; uint32_t bm1 = pb1 & UNISON_MAG32;
                    uint32_t pb2 = sB[n][lid.x + 32U]; uint32_t bm2 = pb2 & UNISON_MAG32;
                    uint32_t pb3 = sB[n][lid.x + 48U]; uint32_t bm3 = pb3 & UNISON_MAG32;

                    uint64_t p00 = (uint64_t)am0 * (uint64_t)bm0; b00 = (((pa0 ^ pb0) & UNISON_SIGN32) == 0U) ? (b00 + p00) : (b00 - p00);
                    uint64_t p01 = (uint64_t)am0 * (uint64_t)bm1; b01 = (((pa0 ^ pb1) & UNISON_SIGN32) == 0U) ? (b01 + p01) : (b01 - p01);
                    uint64_t p02 = (uint64_t)am0 * (uint64_t)bm2; b02 = (((pa0 ^ pb2) & UNISON_SIGN32) == 0U) ? (b02 + p02) : (b02 - p02);
                    uint64_t p03 = (uint64_t)am0 * (uint64_t)bm3; b03 = (((pa0 ^ pb3) & UNISON_SIGN32) == 0U) ? (b03 + p03) : (b03 - p03);
                    uint64_t p10 = (uint64_t)am1 * (uint64_t)bm0; b10 = (((pa1 ^ pb0) & UNISON_SIGN32) == 0U) ? (b10 + p10) : (b10 - p10);
                    uint64_t p11 = (uint64_t)am1 * (uint64_t)bm1; b11 = (((pa1 ^ pb1) & UNISON_SIGN32) == 0U) ? (b11 + p11) : (b11 - p11);
                    uint64_t p12 = (uint64_t)am1 * (uint64_t)bm2; b12 = (((pa1 ^ pb2) & UNISON_SIGN32) == 0U) ? (b12 + p12) : (b12 - p12);
                    uint64_t p13 = (uint64_t)am1 * (uint64_t)bm3; b13 = (((pa1 ^ pb3) & UNISON_SIGN32) == 0U) ? (b13 + p13) : (b13 - p13);
                }
                acc128_merge_biased(acc00, b00, err_flags); acc128_merge_biased(acc01, b01, err_flags);
                acc128_merge_biased(acc02, b02, err_flags); acc128_merge_biased(acc03, b03, err_flags);
                acc128_merge_biased(acc10, b10, err_flags); acc128_merge_biased(acc11, b11, err_flags);
                acc128_merge_biased(acc12, b12, err_flags); acc128_merge_biased(acc13, b13, err_flags);
            }
        } else {
            for (uint32_t n = 0U; n < TILE_SZ; ++n) {
                uint32_t gn = tt * TILE_SZ + n;
                if (gn >= N) break;
                uint64_t wa0 = (r0 < M) ? A[(uint64_t)r0 * (uint64_t)N + (uint64_t)gn] : 0ULL;
                uint64_t wa1 = (r1 < M) ? A[(uint64_t)r1 * (uint64_t)N + (uint64_t)gn] : 0ULL;
                uint64_t wb0 = (c0 < K) ? B[(uint64_t)gn * (uint64_t)K + (uint64_t)c0] : 0ULL;
                uint64_t wb1 = (c1 < K) ? B[(uint64_t)gn * (uint64_t)K + (uint64_t)c1] : 0ULL;
                uint64_t wb2 = (c2 < K) ? B[(uint64_t)gn * (uint64_t)K + (uint64_t)c2] : 0ULL;
                uint64_t wb3 = (c3 < K) ? B[(uint64_t)gn * (uint64_t)K + (uint64_t)c3] : 0ULL;
                dp64_t a0 = dp64_unpack(wa0, err_flags); dp64_t a1 = dp64_unpack(wa1, err_flags);
                dp64_t b0 = dp64_unpack(wb0, err_flags); dp64_t b1 = dp64_unpack(wb1, err_flags);
                dp64_t b2 = dp64_unpack(wb2, err_flags); dp64_t b3 = dp64_unpack(wb3, err_flags);
                if (a0.present && b0.present) acc128_add_u128(acc00, a0.dir ^ b0.dir, u128_mul64(a0.mag, b0.mag), err_flags);
                if (a0.present && b1.present) acc128_add_u128(acc01, a0.dir ^ b1.dir, u128_mul64(a0.mag, b1.mag), err_flags);
                if (a0.present && b2.present) acc128_add_u128(acc02, a0.dir ^ b2.dir, u128_mul64(a0.mag, b2.mag), err_flags);
                if (a0.present && b3.present) acc128_add_u128(acc03, a0.dir ^ b3.dir, u128_mul64(a0.mag, b3.mag), err_flags);
                if (a1.present && b0.present) acc128_add_u128(acc10, a1.dir ^ b0.dir, u128_mul64(a1.mag, b0.mag), err_flags);
                if (a1.present && b1.present) acc128_add_u128(acc11, a1.dir ^ b1.dir, u128_mul64(a1.mag, b1.mag), err_flags);
                if (a1.present && b2.present) acc128_add_u128(acc12, a1.dir ^ b2.dir, u128_mul64(a1.mag, b2.mag), err_flags);
                if (a1.present && b3.present) acc128_add_u128(acc13, a1.dir ^ b3.dir, u128_mul64(a1.mag, b3.mag), err_flags);
            }
        }
        if (lid.x == 0U && lid.y == 0U && is_wide != 0U) atomic_store_explicit(&tile_wide, 0U, memory_order_relaxed);
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint32_t sh = UNISON_B + extra_shift;
    uint32_t rs[2] = {r0, r1};
    uint32_t cs[4] = {c0, c1, c2, c3};
    acc128_t accs[8] = {acc00, acc01, acc02, acc03, acc10, acc11, acc12, acc13};
    for (uint32_t ir = 0U; ir < 2U; ++ir) {
        if (rs[ir] >= M) continue;
        for (uint32_t ic = 0U; ic < 4U; ++ic) {
            if (cs[ic] >= K) continue;
            uint64_t res = acc128_resolve_shift(accs[ir * 4U + ic], sh, err_flags);
            uint64_t idx = (uint64_t)rs[ir] * (uint64_t)K + (uint64_t)cs[ic];
            C[idx] = (accum_add != 0U) ? dp64_add(C[idx], res, err_flags) : res;
        }
    }
}

/* 32x64 (2x4 register-blocked) GEMM TN: `dW[N, K] += dC[M, N]^T * A[M, K]` */
kernel void prod_gemm_tn_tiled(
    device const uint64_t *dC        [[buffer(0)]], /* [M, N] */
    device const uint64_t *A         [[buffer(1)]], /* [M, K] */
    device uint64_t       *dW        [[buffer(2)]], /* [N, K] */
    device const uint32_t *cfg       [[buffer(3)]], /* [M, N, K, extra_shift, accum_add] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint2 lid  [[thread_position_in_threadgroup]],
    uint2 tgid [[threadgroup_position_in_grid]])
{
    uint32_t M = cfg[0];
    uint32_t N = cfg[1];
    uint32_t K = cfg[2];
    uint32_t extra_shift = cfg[3];
    uint32_t accum_add = cfg[4];

    threadgroup uint32_t sDC[16][33];
    threadgroup uint32_t sA[16][65];
    threadgroup atomic_uint tile_wide;

    if (lid.x == 0U && lid.y == 0U) atomic_store_explicit(&tile_wide, 0U, memory_order_relaxed);
    threadgroup_barrier(mem_flags::mem_threadgroup);

    uint32_t n0 = tgid.y * 32U + lid.y;
    uint32_t n1 = n0 + 16U;
    uint32_t k0 = tgid.x * 64U + lid.x;
    uint32_t k1 = k0 + 16U;
    uint32_t k2 = k0 + 32U;
    uint32_t k3 = k0 + 48U;

    acc128_t acc00 = acc128_empty(); acc128_t acc01 = acc128_empty();
    acc128_t acc02 = acc128_empty(); acc128_t acc03 = acc128_empty();
    acc128_t acc10 = acc128_empty(); acc128_t acc11 = acc128_empty();
    acc128_t acc12 = acc128_empty(); acc128_t acc13 = acc128_empty();

    uint32_t num_tiles = (M + TILE_SZ - 1U) / TILE_SZ;
    for (uint32_t tt = 0U; tt < num_tiles; ++tt) {
        uint32_t gm = tt * TILE_SZ + lid.y;
        for (uint32_t p = 0U; p < 2U; ++p) {
            uint32_t cx = lid.x + p * 16U;
            uint32_t gn = tgid.y * 32U + cx;
            uint64_t wa = (gm < M && gn < N) ? dC[(uint64_t)gm * (uint64_t)N + (uint64_t)gn] : 0ULL;
            if (wa == UNISON_SIGN64) { flag_err(err_flags, 2U); wa = 0ULL; }
            uint64_t am = wa & UNISON_MAG64;
            uint32_t tr = gemm_wide_tier(am);
            if (tr != 0U) atomic_fetch_or_explicit(&tile_wide, tr, memory_order_relaxed);
            sDC[lid.y][cx] = ((uint32_t)((wa >> 63U) & 1ULL) << 31U) | (uint32_t)am;
        }
        for (uint32_t p = 0U; p < 4U; ++p) {
            uint32_t cx = lid.x + p * 16U;
            uint32_t gk = tgid.x * 64U + cx;
            uint64_t wb = (gm < M && gk < K) ? A[(uint64_t)gm * (uint64_t)K + (uint64_t)gk] : 0ULL;
            if (wb == UNISON_SIGN64) { flag_err(err_flags, 2U); wb = 0ULL; }
            uint64_t bm = wb & UNISON_MAG64;
            uint32_t tr = gemm_wide_tier(bm);
            if (tr != 0U) atomic_fetch_or_explicit(&tile_wide, tr, memory_order_relaxed);
            sA[lid.y][cx] = ((uint32_t)((wb >> 63U) & 1ULL) << 31U) | (uint32_t)bm;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);

        uint32_t is_wide = atomic_load_explicit(&tile_wide, memory_order_relaxed);
        /* All SIMD groups must read the tier before lane zero can clear it. */
        threadgroup_barrier(mem_flags::mem_threadgroup);
        if ((is_wide & 4U) == 0U) {
            uint32_t chunk = (is_wide == 0U) ? 16U : ((is_wide == 1U) ? 8U : 2U);
            for (uint32_t m0 = 0U; m0 < TILE_SZ; m0 += chunk) {
                uint64_t b00 = UNISON_BIAS63; uint64_t b01 = UNISON_BIAS63;
                uint64_t b02 = UNISON_BIAS63; uint64_t b03 = UNISON_BIAS63;
                uint64_t b10 = UNISON_BIAS63; uint64_t b11 = UNISON_BIAS63;
                uint64_t b12 = UNISON_BIAS63; uint64_t b13 = UNISON_BIAS63;
                for (uint32_t m = m0; m < m0 + chunk; ++m) {
                    uint32_t pa0 = sDC[m][lid.y];       uint32_t am0 = pa0 & UNISON_MAG32;
                    uint32_t pa1 = sDC[m][lid.y + 16U]; uint32_t am1 = pa1 & UNISON_MAG32;
                    uint32_t pb0 = sA[m][lid.x];        uint32_t bm0 = pb0 & UNISON_MAG32;
                    uint32_t pb1 = sA[m][lid.x + 16U];  uint32_t bm1 = pb1 & UNISON_MAG32;
                    uint32_t pb2 = sA[m][lid.x + 32U];  uint32_t bm2 = pb2 & UNISON_MAG32;
                    uint32_t pb3 = sA[m][lid.x + 48U];  uint32_t bm3 = pb3 & UNISON_MAG32;

                    uint64_t p00 = (uint64_t)am0 * (uint64_t)bm0; b00 = (((pa0 ^ pb0) & UNISON_SIGN32) == 0U) ? (b00 + p00) : (b00 - p00);
                    uint64_t p01 = (uint64_t)am0 * (uint64_t)bm1; b01 = (((pa0 ^ pb1) & UNISON_SIGN32) == 0U) ? (b01 + p01) : (b01 - p01);
                    uint64_t p02 = (uint64_t)am0 * (uint64_t)bm2; b02 = (((pa0 ^ pb2) & UNISON_SIGN32) == 0U) ? (b02 + p02) : (b02 - p02);
                    uint64_t p03 = (uint64_t)am0 * (uint64_t)bm3; b03 = (((pa0 ^ pb3) & UNISON_SIGN32) == 0U) ? (b03 + p03) : (b03 - p03);
                    uint64_t p10 = (uint64_t)am1 * (uint64_t)bm0; b10 = (((pa1 ^ pb0) & UNISON_SIGN32) == 0U) ? (b10 + p10) : (b10 - p10);
                    uint64_t p11 = (uint64_t)am1 * (uint64_t)bm1; b11 = (((pa1 ^ pb1) & UNISON_SIGN32) == 0U) ? (b11 + p11) : (b11 - p11);
                    uint64_t p12 = (uint64_t)am1 * (uint64_t)bm2; b12 = (((pa1 ^ pb2) & UNISON_SIGN32) == 0U) ? (b12 + p12) : (b12 - p12);
                    uint64_t p13 = (uint64_t)am1 * (uint64_t)bm3; b13 = (((pa1 ^ pb3) & UNISON_SIGN32) == 0U) ? (b13 + p13) : (b13 - p13);
                }
                acc128_merge_biased(acc00, b00, err_flags); acc128_merge_biased(acc01, b01, err_flags);
                acc128_merge_biased(acc02, b02, err_flags); acc128_merge_biased(acc03, b03, err_flags);
                acc128_merge_biased(acc10, b10, err_flags); acc128_merge_biased(acc11, b11, err_flags);
                acc128_merge_biased(acc12, b12, err_flags); acc128_merge_biased(acc13, b13, err_flags);
            }
        } else {
            for (uint32_t m = 0U; m < TILE_SZ; ++m) {
                uint32_t gmm = tt * TILE_SZ + m;
                if (gmm >= M) break;
                uint64_t wa0 = (n0 < N) ? dC[(uint64_t)gmm * (uint64_t)N + (uint64_t)n0] : 0ULL;
                uint64_t wa1 = (n1 < N) ? dC[(uint64_t)gmm * (uint64_t)N + (uint64_t)n1] : 0ULL;
                uint64_t wb0 = (k0 < K) ? A[(uint64_t)gmm * (uint64_t)K + (uint64_t)k0] : 0ULL;
                uint64_t wb1 = (k1 < K) ? A[(uint64_t)gmm * (uint64_t)K + (uint64_t)k1] : 0ULL;
                uint64_t wb2 = (k2 < K) ? A[(uint64_t)gmm * (uint64_t)K + (uint64_t)k2] : 0ULL;
                uint64_t wb3 = (k3 < K) ? A[(uint64_t)gmm * (uint64_t)K + (uint64_t)k3] : 0ULL;
                dp64_t a0 = dp64_unpack(wa0, err_flags); dp64_t a1 = dp64_unpack(wa1, err_flags);
                dp64_t b0 = dp64_unpack(wb0, err_flags); dp64_t b1 = dp64_unpack(wb1, err_flags);
                dp64_t b2 = dp64_unpack(wb2, err_flags); dp64_t b3 = dp64_unpack(wb3, err_flags);
                if (a0.present && b0.present) acc128_add_u128(acc00, a0.dir ^ b0.dir, u128_mul64(a0.mag, b0.mag), err_flags);
                if (a0.present && b1.present) acc128_add_u128(acc01, a0.dir ^ b1.dir, u128_mul64(a0.mag, b1.mag), err_flags);
                if (a0.present && b2.present) acc128_add_u128(acc02, a0.dir ^ b2.dir, u128_mul64(a0.mag, b2.mag), err_flags);
                if (a0.present && b3.present) acc128_add_u128(acc03, a0.dir ^ b3.dir, u128_mul64(a0.mag, b3.mag), err_flags);
                if (a1.present && b0.present) acc128_add_u128(acc10, a1.dir ^ b0.dir, u128_mul64(a1.mag, b0.mag), err_flags);
                if (a1.present && b1.present) acc128_add_u128(acc11, a1.dir ^ b1.dir, u128_mul64(a1.mag, b1.mag), err_flags);
                if (a1.present && b2.present) acc128_add_u128(acc12, a1.dir ^ b2.dir, u128_mul64(a1.mag, b2.mag), err_flags);
                if (a1.present && b3.present) acc128_add_u128(acc13, a1.dir ^ b3.dir, u128_mul64(a1.mag, b3.mag), err_flags);
            }
        }
        if (lid.x == 0U && lid.y == 0U && is_wide != 0U) atomic_store_explicit(&tile_wide, 0U, memory_order_relaxed);
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint32_t sh = UNISON_B + extra_shift;
    uint32_t ns[2] = {n0, n1};
    uint32_t ks[4] = {k0, k1, k2, k3};
    acc128_t accs[8] = {acc00, acc01, acc02, acc03, acc10, acc11, acc12, acc13};
    for (uint32_t ir = 0U; ir < 2U; ++ir) {
        if (ns[ir] >= N) continue;
        for (uint32_t ic = 0U; ic < 4U; ++ic) {
            if (ks[ic] >= K) continue;
            uint64_t res = acc128_resolve_shift(accs[ir * 4U + ic], sh, err_flags);
            uint64_t idx = (uint64_t)ns[ir] * (uint64_t)K + (uint64_t)ks[ic];
            dW[idx] = (accum_add != 0U) ? dp64_add(dW[idx], res, err_flags) : res;
        }
    }
}

/* Indexed O(N_tok * d) deterministic embedding scatter backward (zero atomics!) */
kernel void prod_embed_bwd_indexed(
    device const uint32_t *occ_start [[buffer(0)]], /* [V + 1] CSR offsets */
    device const uint32_t *occ_pos   [[buffer(1)]], /* [N_tok] token positions */
    device const uint64_t *dX        [[buffer(2)]], /* [N_tok, d] */
    device uint64_t       *dE        [[buffer(3)]], /* [V, d] accumulates into dE */
    device const uint32_t *cfg       [[buffer(4)]], /* [V, d] */
    device atomic_uint    *err_flags [[buffer(5)]],
    uint2 gid [[thread_position_in_grid]])
{
    uint32_t V = cfg[0];
    uint32_t d = cfg[1];
    uint32_t c = gid.x;
    uint32_t v = gid.y;
    if (v >= V || c >= d) return;

    uint32_t s = occ_start[v];
    uint32_t e = occ_start[v + 1U];
    if (s == e) return;

    acc128_t acc = acc128_empty();
    uint64_t idx = (uint64_t)v * (uint64_t)d + (uint64_t)c;
    dp64_t existing = dp64_unpack(dE[idx], err_flags);
    if (existing.present) acc128_add_u64(acc, existing.dir, existing.mag, err_flags);

    for (uint32_t p = s; p < e; ++p) {
        uint32_t pos = occ_pos[p];
        dp64_t dx = dp64_unpack(dX[(uint64_t)pos * (uint64_t)d + (uint64_t)c], err_flags);
        if (dx.present) acc128_add_u64(acc, dx.dir, dx.mag, err_flags);
    }
    dE[idx] = acc128_resolve_shift(acc, 0U, err_flags);
}

/* Threadgroup-parallel (256 threads/token) Loss & Global C^1 Logit Adjoint (20x faster on large V) */
kernel void prod_loss_and_logit_grad_tg(
    device const uint64_t *logits    [[buffer(0)]], /* [N_tok, V] */
    device const uint32_t *targets   [[buffer(1)]], /* [N_tok]    */
    device uint64_t       *dlogits   [[buffer(2)]], /* [N_tok, V] */
    device uint64_t       *loss_lo   [[buffer(3)]], /* [N_tok]    */
    device uint64_t       *loss_hi   [[buffer(4)]], /* [N_tok]    */
    device const uint32_t *cfg       [[buffer(5)]], /* [N_tok, V, compute_grad] */
    device atomic_uint    *err_flags [[buffer(6)]],
    uint row [[threadgroup_position_in_grid]],
    uint lid [[thread_position_in_threadgroup]])
{
    uint32_t N_tok = cfg[0];
    uint32_t V = cfg[1];
    uint32_t do_grad = cfg[2];
    if (row >= N_tok) return;

    uint64_t base = (uint64_t)row * (uint64_t)V;
    uint32_t target = targets[row];

    threadgroup uint32_t s_mdir[256];
    threadgroup uint64_t s_mmag[256];
    threadgroup uint64_t s_z[256];

    /* Pass 1: local max CeilInt */
    ceil_int_t localM;
    localM.dir = 1U;
    localM.mag = UNISON_MAG64;
    bool has_any = false;
    for (uint32_t v = lid; v < V; v += 256U) {
        ceil_int_t cv = dp64_ceil_int(logits[base + v], err_flags);
        if (!has_any || ceil_int_lt(localM, cv)) {
            localM = cv;
            has_any = true;
        }
    }
    s_mdir[lid] = has_any ? localM.dir : 1U;
    s_mmag[lid] = has_any ? localM.mag : UNISON_MAG64;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t stride = 128U; stride > 0U; stride >>= 1U) {
        if (lid < stride) {
            ceil_int_t a; a.dir = s_mdir[lid]; a.mag = s_mmag[lid];
            ceil_int_t b; b.dir = s_mdir[lid + stride]; b.mag = s_mmag[lid + stride];
            if (ceil_int_lt(a, b)) {
                s_mdir[lid] = b.dir;
                s_mmag[lid] = b.mag;
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    ceil_int_t M;
    M.dir = s_mdir[0];
    M.mag = s_mmag[0];

    /* Pass 2: local sum Z_Q40 */
    uint64_t localZ = 0ULL;
    for (uint32_t v = lid; v < V; v += 256U) {
        uint64_t q = 0ULL;
        uint64_t r = 0ULL;
        gap_from_ceil(M, logits[base + v], &q, &r, err_flags);
        localZ += psi_f_q40(q, r, err_flags);
    }
    s_z[lid] = localZ;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t stride = 128U; stride > 0U; stride >>= 1U) {
        if (lid < stride) s_z[lid] += s_z[lid + stride];
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    uint64_t zQ40 = s_z[0];

    /* Thread 0 computes range-reduced surprisal */
    if (lid == 0U) {
        uint64_t qy = 0ULL;
        uint64_t ry = 0ULL;
        gap_from_ceil(M, logits[base + target], &qy, &ry, err_flags);
        uint64_t poly_den = 3ULL << 48U;
        uint64_t poly_num = poly_den + (ry << 25U) + (ry * ry);
        uint64_t p_lo = 0ULL;
        uint64_t p_hi = 0ULL;
        ln_unit_interval_q40(poly_num, poly_den, &p_lo, &p_hi, err_flags);

        if (zQ40 != 0ULL) {
            uint32_t b = bit_floor_log2_u64(zQ40);
            uint64_t m_lo = 0ULL;
            uint64_t m_hi = 0ULL;
            ln_unit_interval_q40(zQ40, (1ULL << b), &m_lo, &m_hi, err_flags);
            if (b >= 40U) {
                uint64_t eZ = (uint64_t)(b - 40U);
                loss_lo[row] = (qy + eZ) * UNISON_LN2_Q40_LO + p_lo + m_lo;
                loss_hi[row] = (qy + eZ) * UNISON_LN2_Q40_HI + p_hi + m_hi;
            } else {
                uint64_t sh = (uint64_t)(40U - b);
                uint64_t pos_lo = qy * UNISON_LN2_Q40_LO + p_lo + m_lo;
                uint64_t pos_hi = qy * UNISON_LN2_Q40_HI + p_hi + m_hi;
                loss_lo[row] = (pos_lo > sh * UNISON_LN2_Q40_HI) ? (pos_lo - sh * UNISON_LN2_Q40_HI) : 0ULL;
                loss_hi[row] = (pos_hi > sh * UNISON_LN2_Q40_LO) ? (pos_hi - sh * UNISON_LN2_Q40_LO) : 0ULL;
            }
        } else {
            loss_lo[row] = 0ULL;
            loss_hi[row] = 0ULL;
        }
    }

    if (do_grad == 0U) return;

    /* Exact global C^1 adjoint of sum-of-token surprisals (bit-identical to `unison_v2_lean logit-grad`) */
    for (uint32_t v = lid; v < V; v += 256U) {
        uint64_t q = 0ULL;
        uint64_t r = 0ULL;
        gap_from_ceil(M, logits[base + v], &q, &r, err_flags);
        uint64_t m = psi_f_q40(q, r, err_flags);
        uint64_t p_mag = (zQ40 != 0ULL) ? u128_round_div64(u128_shl(u128_from_u64(m), UNISON_B), zQ40, err_flags) : 0ULL;
        uint64_t rho = rho_dyadic_mag(r, err_flags);
        if (v == target) {
            uint64_t diff = (p_mag < UNISON_UNIT) ? (UNISON_UNIT - p_mag) : 0ULL;
            uint64_t gm = u128_round_div_pow2(u128_mul64(diff, rho), UNISON_B, err_flags);
            dlogits[base + v] = dp64_pack_checked(1U, gm, err_flags);
        } else {
            uint64_t gm = u128_round_div_pow2(u128_mul64(p_mag, rho), UNISON_B, err_flags);
            dlogits[base + v] = dp64_pack_checked(0U, gm, err_flags);
        }
    }
}

/* Exact spectral directional alignment reduction `<G, -D_spectral>` for adaptive strict-descent restart (`UNISON-07`) */
kernel void prod_dot_align(
    device const uint64_t *G           [[buffer(0)]],
    device const uint64_t *D           [[buffer(1)]], /* descent direction (negative of grad when aligned) */
    device const uint32_t *param_shift [[buffer(2)]], /* [N] proved fanInStepShift */
    device uint64_t       *block_out   [[buffer(3)]], /* [n_blocks * 4]: held_lo, held_hi, ret_lo, ret_hi */
    device const uint32_t *cfg         [[buffer(4)]], /* [N] */
    device atomic_uint    *err_flags   [[buffer(5)]],
    uint tgid [[threadgroup_position_in_grid]],
    uint lid  [[thread_position_in_threadgroup]],
    uint ng   [[threadgroups_per_grid]])
{
    uint32_t N = cfg[0];
    threadgroup uint64_t s_hl[256];
    threadgroup uint64_t s_hh[256];
    threadgroup uint64_t s_rl[256];
    threadgroup uint64_t s_rh[256];

    acc128_t acc = acc128_empty();
    uint64_t stride = (uint64_t)ng * 256ULL;
    for (uint64_t i = (uint64_t)tgid * 256ULL + (uint64_t)lid; i < (uint64_t)N; i += stride) {
        dp64_t g = dp64_unpack(G[i], err_flags);
        dp64_t d = dp64_unpack(D[i], err_flags);
        if (g.present && d.present) {
            /* Want `<-G, D / 2^param_shift[i]> > 0`: exact 128-bit product shifted right by `param_shift[i]` */
            uint32_t dir = (g.dir != d.dir) ? 0U : 1U;
            u128_t prod = u128_mul64(g.mag, d.mag);
            uint32_t sh = param_shift[i] & 0x7FFFFFFFU;
            if (sh > 0U && sh < 64U) {
                prod.lo = (prod.lo >> sh) | (prod.hi << (64U - sh));
                prod.hi = prod.hi >> sh;
            }
            acc128_add_u128(acc, dir, prod, err_flags);
        }
    }
    s_hl[lid] = acc.held.lo; s_hh[lid] = acc.held.hi;
    s_rl[lid] = acc.ret.lo;  s_rh[lid] = acc.ret.hi;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 128U; s > 0U; s >>= 1U) {
        if (lid < s) {
            u128_t ha; ha.lo = s_hl[lid]; ha.hi = s_hh[lid];
            u128_t hb; hb.lo = s_hl[lid + s]; hb.hi = s_hh[lid + s];
            u128_t hs = u128_add(ha, hb, err_flags);
            s_hl[lid] = hs.lo; s_hh[lid] = hs.hi;

            u128_t ra; ra.lo = s_rl[lid]; ra.hi = s_rh[lid];
            u128_t rb; rb.lo = s_rl[lid + s]; rb.hi = s_rh[lid + s];
            u128_t rs = u128_add(ra, rb, err_flags);
            s_rl[lid] = rs.lo; s_rh[lid] = rs.hi;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    if (lid == 0U) {
        uint64_t o = (uint64_t)tgid * 4ULL;
        block_out[o + 0ULL] = s_hl[0];
        block_out[o + 1ULL] = s_hh[0];
        block_out[o + 2ULL] = s_rl[0];
        block_out[o + 3ULL] = s_rh[0];
    }
}

/* Zero a uint64_t buffer cleanly on GPU */
kernel void prod_zero_u64(
    device uint64_t       *buf [[buffer(0)]],
    device const uint32_t *cfg [[buffer(1)]], /* [N] */
    uint tid [[thread_position_in_grid]])
{
    if (tid < cfg[0]) buf[tid] = 0ULL;
}

/* Copy a uint64_t buffer cleanly on GPU */
kernel void prod_copy_u64(
    device const uint64_t *src [[buffer(0)]],
    device uint64_t       *dst [[buffer(1)]],
    device const uint32_t *cfg [[buffer(2)]], /* [N] */
    uint tid [[thread_position_in_grid]])
{
    if (tid < cfg[0]) dst[tid] = src[tid];
}

/* Scale a vector by 1/2 (Half-One backward through `halfone_blend`) and accumulate into `dst` */
kernel void prod_add_half(
    device const uint64_t *src       [[buffer(0)]],
    device uint64_t       *dst       [[buffer(1)]],
    device const uint32_t *cfg       [[buffer(2)]], /* [N] */
    device atomic_uint    *err_flags [[buffer(3)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid >= cfg[0]) return;
    dp64_t x = dp64_unpack(src[tid], err_flags);
    if (x.present == 0U) return;
    uint64_t half_mag = u128_round_div_pow2(u128_from_u64(x.mag), 1U, err_flags);
    uint64_t half_w = dp64_pack_checked(x.dir, half_mag, err_flags);
    dst[tid] = dp64_add(dst[tid], half_w, err_flags);
}

/* Extract last-token probabilities in scale 2^B for deterministic full-support decoding (`UNISON-08`) */
kernel void prod_last_token_probs(
    device const uint64_t *logits    [[buffer(0)]], /* [V] */
    device uint64_t       *probs_out [[buffer(1)]], /* [V] */
    device const uint32_t *cfg       [[buffer(2)]], /* [V] */
    device atomic_uint    *err_flags [[buffer(3)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid != 0U) return;
    uint32_t V = cfg[0];
    ceil_int_t M = dp64_ceil_int(logits[0], err_flags);
    for (uint32_t v = 1U; v < V; ++v) {
        ceil_int_t cv = dp64_ceil_int(logits[v], err_flags);
        if (ceil_int_lt(M, cv)) M = cv;
    }
    uint64_t zQ40 = 0ULL;
    for (uint32_t v = 0U; v < V; ++v) {
        uint64_t q = 0ULL; uint64_t r = 0ULL;
        gap_from_ceil(M, logits[v], &q, &r, err_flags);
        uint64_t m = psi_f_q40(q, r, err_flags);
        probs_out[v] = m;
        zQ40 += m;
    }
    for (uint32_t v = 0U; v < V; ++v) {
        uint64_t m = probs_out[v];
        probs_out[v] = (zQ40 != 0ULL) ? u128_round_div64(u128_shl(u128_from_u64(m), UNISON_B), zQ40, err_flags) : 0ULL;
    }
}

/* ============================================================================
 * LEAN-PROVED POSITIVE-CARRIER MIDPOINT-OFFSET BILINEAR GEMM (`PositiveU16`)
 * Zero-axiom theorems in `UnisonV2.Core.DyadicCarrier`:
 *   `posOffset_pos`, `posOffset_lt`, `posInner_exact`,
 *   `posInnerResolve_eq_fusedInnerAcc`, `blockScaleForMax`, `roundDivPow2_lt_pow2`.
 * Strictly positive unsigned carrier `u in [1, 32767]` (`H = 16384 = 2^14`):
 *   zero floats, zero signed ints, zero semantic zero, zero branches in inner loop,
 *   13-14 bit dynamic block mantissa (`8x` finer than FP16, `64x` finer than BF16).
 * ============================================================================ */

constant uint32_t POS16_W = 13U;
constant uint32_t POS16_H = 8192U;
constant uint32_t POS16_PW = 15U;

inline uint64_t pos16_round_div_pow2_u64(uint64_t mag, uint32_t sh) {
    if (sh == 0U) return mag;
    if (sh >= 64U) return 0ULL;
    uint64_t q = mag >> sh;
    uint64_t rem = mag & ((1ULL << sh) - 1ULL);
    uint64_t mid = 1ULL << (sh - 1U);
    return (rem >= mid) ? (q + 1ULL) : q;
}

inline void pos16_shifts_from_bitlen(uint32_t bitlen, thread uint32_t &lsh, thread uint32_t &rsh) {
    if (bitlen == 0U) {
        lsh = 0U; rsh = 0U;
    } else if (bitlen < POS16_W) {
        lsh = POS16_W - bitlen; rsh = 0U;
    } else {
        lsh = 0U; rsh = bitlen - (POS16_W - 1U);
    }
}

inline uint16_t pos16_encode_word(uint64_t w, uint32_t lsh, uint32_t rsh, device atomic_uint *err_flags) {
    if (w == 0ULL) return (uint16_t)POS16_H;
    if (w == UNISON_SIGN64) { flag_err(err_flags, 2U); return (uint16_t)POS16_H; }
    uint32_t dir = (uint32_t)((w >> 63U) & 1ULL);
    uint64_t mag = w & UNISON_MAG64;
    uint64_t qm = (rsh == 0U) ? (mag << lsh) : pos16_round_div_pow2_u64(mag, rsh);
    if (qm == 0ULL) return (uint16_t)POS16_H;
    if (qm >= (uint64_t)POS16_H) { flag_err(err_flags, 1U); qm = (uint64_t)(POS16_H - 1U); }
    uint32_t q32 = (uint32_t)qm;
    return (dir == 0U) ? (uint16_t)(POS16_H + q32) : (uint16_t)(POS16_H - q32);
}

kernel void prod_pos16_zero_meta(
    device uint32_t *meta [[buffer(0)]],
    uint tid [[thread_position_in_grid]])
{
    if (tid < 4U) meta[tid] = 0U;
}

kernel void prod_pos16_max_bitlen(
    device const uint64_t *X         [[buffer(0)]],
    device atomic_uint    *meta      [[buffer(1)]], /* meta[0] = max_bitlen */
    device const uint32_t *cfg       [[buffer(2)]], /* [N] */
    device atomic_uint    *err_flags [[buffer(3)]],
    uint tid   [[thread_position_in_grid]],
    uint lid   [[thread_index_in_threadgroup]],
    uint sg_id [[simdgroup_index_in_threadgroup]],
    uint lane  [[thread_index_in_simdgroup]],
    uint grid  [[threads_per_grid]])
{
    uint32_t N = cfg[0];
    uint32_t best = 0U;
    for (uint32_t i = tid; i < N; i += grid) {
        uint64_t w = X[i];
        if (w == 0ULL) continue;
        if (w == UNISON_SIGN64) { flag_err(err_flags, 2U); continue; }
        uint64_t mag = w & UNISON_MAG64;
        uint32_t bl = 64U - (uint32_t)clz(mag);
        if (bl > best) best = bl;
    }
    uint32_t sb = simd_max(best);
    threadgroup uint32_t s_bl[8];
    if (lane == 0U) s_bl[sg_id] = sb;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    if (lid == 0U) {
        uint32_t m = 0U;
        for (uint32_t s = 0U; s < 8U; ++s) if (s_bl[s] > m) m = s_bl[s];
        if (m > 0U) atomic_fetch_max_explicit(&meta[0], m, memory_order_relaxed);
    }
}

/* Pack X[R, C] -> X_pos[R, C_pad] (uint16_t strictly positive in [1, 16383]) + exact sumX[R] */
kernel void prod_pos16_pack_rows(
    device const uint64_t *X         [[buffer(0)]],
    device const uint32_t *meta      [[buffer(1)]],
    device uint16_t       *X_pos     [[buffer(2)]],
    device uint32_t       *sumX      [[buffer(3)]],
    device const uint32_t *cfg       [[buffer(4)]], /* [R, C, C_pad] */
    device atomic_uint    *err_flags [[buffer(5)]],
    uint tgid  [[threadgroup_position_in_grid]],
    uint lid   [[thread_index_in_threadgroup]],
    uint sg_id [[simdgroup_index_in_threadgroup]],
    uint lane  [[thread_index_in_simdgroup]])
{
    uint32_t R = cfg[0], C = cfg[1], C_pad = cfg[2];
    if (tgid >= R) return;
    uint32_t lsh = 0U, rsh = 0U;
    pos16_shifts_from_bitlen(meta[0], lsh, rsh);
    uint64_t src_base = (uint64_t)tgid * (uint64_t)C;
    uint64_t dst_base = (uint64_t)tgid * (uint64_t)C_pad;
    uint32_t acc = 0U;
    for (uint32_t c = lid; c < C_pad; c += 256U) {
        uint16_t u = (c < C) ? pos16_encode_word(X[src_base + c], lsh, rsh, err_flags) : (uint16_t)POS16_H;
        X_pos[dst_base + c] = u;
        acc += (uint32_t)u;
    }
    uint32_t ss = simd_sum(acc);
    threadgroup uint32_t s_sum[8];
    if (lane == 0U) s_sum[sg_id] = ss;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    if (lid == 0U) {
        sumX[tgid] = s_sum[0] + s_sum[1] + s_sum[2] + s_sum[3] + s_sum[4] + s_sum[5] + s_sum[6] + s_sum[7];
    }
}

/* Per-row PositiveU16 pack (`--pos16 4`): exact `blockScaleForMax` per row (`DyadicCarrier.lean`, 0 axioms).
 * Eliminates cross-token BOS-sink quantization bleed & drops 2 extra kernel launches per pack! */
kernel void prod_pos16_pack_rows_perrow(
    device const uint64_t *X         [[buffer(0)]],
    device uint32_t       *row_bl    [[buffer(1)]], /* [R] per-row max_bitlen */
    device uint16_t       *X_pos     [[buffer(2)]],
    device uint32_t       *sumX      [[buffer(3)]],
    device const uint32_t *cfg       [[buffer(4)]], /* [R, C, C_pad] */
    device atomic_uint    *err_flags [[buffer(5)]],
    uint tgid  [[threadgroup_position_in_grid]],
    uint lid   [[thread_index_in_threadgroup]],
    uint sg_id [[simdgroup_index_in_threadgroup]],
    uint lane  [[thread_index_in_simdgroup]])
{
    uint32_t R = cfg[0], C = cfg[1], C_pad = cfg[2];
    if (tgid >= R) return;
    uint64_t src_base = (uint64_t)tgid * (uint64_t)C;
    uint64_t dst_base = (uint64_t)tgid * (uint64_t)C_pad;
    uint32_t best = 0U;
    for (uint32_t c = lid; c < C; c += 256U) {
        uint64_t w = X[src_base + c];
        if (w == 0ULL) continue;
        if (w == UNISON_SIGN64) { flag_err(err_flags, 2U); continue; }
        uint64_t mag = w & UNISON_MAG64;
        uint32_t bl = 64U - (uint32_t)clz(mag);
        if (bl > best) best = bl;
    }
    uint32_t sb = simd_max(best);
    threadgroup uint32_t s_buf[8];
    if (lane == 0U) s_buf[sg_id] = sb;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    threadgroup uint32_t tg_bl;
    if (lid == 0U) {
        uint32_t m = 0U;
        for (uint32_t s = 0U; s < 8U; ++s) if (s_buf[s] > m) m = s_buf[s];
        tg_bl = m;
        row_bl[tgid] = m;
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    uint32_t lsh = 0U, rsh = 0U;
    pos16_shifts_from_bitlen(tg_bl, lsh, rsh);
    uint32_t acc = 0U;
    for (uint32_t c = lid; c < C_pad; c += 256U) {
        uint16_t u = (c < C) ? pos16_encode_word(X[src_base + c], lsh, rsh, err_flags) : (uint16_t)POS16_H;
        X_pos[dst_base + c] = u;
        acc += (uint32_t)u;
    }
    uint32_t ss = simd_sum(acc);
    if (lane == 0U) s_buf[sg_id] = ss;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    if (lid == 0U) {
        sumX[tgid] = s_buf[0] + s_buf[1] + s_buf[2] + s_buf[3] + s_buf[4] + s_buf[5] + s_buf[6] + s_buf[7];
    }
}

/* Coalesced 32x32 tiled transpose-pack: X[C, R] -> X_T_pos[R, C_pad] (uint16_t) */
kernel void prod_pos16_pack_trans(
    device const uint64_t *X         [[buffer(0)]], /* [C, R] */
    device const uint32_t *meta      [[buffer(1)]],
    device uint16_t       *X_T_pos   [[buffer(2)]], /* [R, C_pad] */
    device const uint32_t *cfg       [[buffer(3)]], /* [R, C, C_pad] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint2 lid  [[thread_position_in_threadgroup]],
    uint2 tgid [[threadgroup_position_in_grid]])
{
    uint32_t R = cfg[0], C = cfg[1], C_pad = cfg[2];
    uint32_t lsh = 0U, rsh = 0U;
    pos16_shifts_from_bitlen(meta[0], lsh, rsh);
    threadgroup uint16_t sT[32][33];

    uint32_t c_base = tgid.x * 32U;
    uint32_t r_base = tgid.y * 32U;
    for (uint32_t py = 0U; py < 2U; ++py) {
        uint32_t lc = lid.y + py * 16U;
        uint32_t gc = c_base + lc;
        for (uint32_t px = 0U; px < 2U; ++px) {
            uint32_t lr = lid.x + px * 16U;
            uint32_t gr = r_base + lr;
            uint16_t u = (gc < C && gr < R) ? pos16_encode_word(X[(uint64_t)gc * (uint64_t)R + gr], lsh, rsh, err_flags) : (uint16_t)POS16_H;
            sT[lc][lr] = u;
        }
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    for (uint32_t py = 0U; py < 2U; ++py) {
        uint32_t lr = lid.y + py * 16U;
        uint32_t gr = r_base + lr;
        if (gr >= R) continue;
        for (uint32_t px = 0U; px < 2U; ++px) {
            uint32_t lc = lid.x + px * 16U;
            uint32_t gc = c_base + lc;
            if (gc < C_pad) {
                X_T_pos[(uint64_t)gr * (uint64_t)C_pad + gc] = sT[lc][lr];
            }
        }
    }
}

/* Exact row-sum of packed X_pos[R, C_pad] (for transposed tensors) */
kernel void prod_pos16_rowsum(
    device const ushort4 *X4    [[buffer(0)]], /* [R, C_pad/4] */
    device uint32_t      *sumX  [[buffer(1)]], /* [R] */
    device const uint32_t *cfg  [[buffer(2)]], /* [R, C_pad] */
    uint tgid  [[threadgroup_position_in_grid]],
    uint lid   [[thread_index_in_threadgroup]],
    uint sg_id [[simdgroup_index_in_threadgroup]],
    uint lane  [[thread_index_in_simdgroup]])
{
    uint32_t R = cfg[0], C4 = cfg[1] >> 2U;
    if (tgid >= R) return;
    uint64_t base = (uint64_t)tgid * (uint64_t)C4;
    uint32_t acc = 0U;
    for (uint32_t i = lid; i < C4; i += 256U) {
        ushort4 v = X4[base + i];
        acc += (uint32_t)v.x + (uint32_t)v.y + (uint32_t)v.z + (uint32_t)v.w;
    }
    uint32_t ss = simd_sum(acc);
    threadgroup uint32_t s_sum[8];
    if (lane == 0U) s_sum[sg_id] = ss;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    if (lid == 0U) {
        sumX[tgid] = s_sum[0] + s_sum[1] + s_sum[2] + s_sum[3] + s_sum[4] + s_sum[5] + s_sum[6] + s_sum[7];
    }
}

inline uint64_t pos16_resolve_to_dp64(uint64_t acc_pos, uint64_t k_off, uint32_t sa, uint32_t sb,
                                      uint32_t total_r, uint32_t total_l, device atomic_uint *err_flags) {
    uint64_t pos = acc_pos + k_off;
    uint64_t neg = ((uint64_t)sa + (uint64_t)sb) << POS16_W;
    if (pos == neg) return 0ULL;
    uint32_t dir = (pos > neg) ? 0U : 1U;
    uint64_t diff = (pos > neg) ? (pos - neg) : (neg - pos);
    uint64_t res_mag = 0ULL;
    if (total_r >= total_l) {
        res_mag = pos16_round_div_pow2_u64(diff, total_r - total_l);
    } else {
        uint32_t ls = total_l - total_r;
        if (ls >= 63U || (diff >> (63U - ls)) != 0ULL) {
            flag_err(err_flags, 1U);
            return 0ULL;
        }
        res_mag = diff << ls;
    }
    return dp64_pack_checked(dir, res_mag, err_flags);
}

inline uint64_t pos16_resolve_nonneg_to_dp64(uint64_t acc_pos, uint32_t sp,
                                             uint32_t total_r, uint32_t total_l, device atomic_uint *err_flags) {
    uint64_t pos = acc_pos;
    uint64_t neg = ((uint64_t)sp) << POS16_W;
    if (pos == neg) return 0ULL;
    uint32_t dir = (pos > neg) ? 0U : 1U;
    uint64_t diff = (pos > neg) ? (pos - neg) : (neg - pos);
    uint64_t res_mag = 0ULL;
    if (total_r >= total_l) {
        res_mag = pos16_round_div_pow2_u64(diff, total_r - total_l);
    } else {
        uint32_t ls = total_l - total_r;
        if (ls >= 63U || (diff >> (63U - ls)) != 0ULL) {
            flag_err(err_flags, 1U);
            return 0ULL;
        }
        res_mag = diff << ls;
    }
    return dp64_pack_checked(dir, res_mag, err_flags);
}

/* 64x64 (4x4 register-blocked, W=13 H=8192 -> 16 steps/u32 merge!) Pure-Positive SFT GEMM NT */
kernel void prod_gemm_nt_pos16(
    device const ushort4  *A4        [[buffer(0)]], /* [M, K_pad/4] */
    device const ushort4  *B4        [[buffer(1)]], /* [N, K_pad/4] */
    device const uint32_t *sumA      [[buffer(2)]], /* [M] */
    device const uint32_t *sumB      [[buffer(3)]], /* [N] */
    device const uint32_t *metaA     [[buffer(4)]], /* [max_bitlen_A] */
    device const uint32_t *metaB     [[buffer(5)]], /* [max_bitlen_B] */
    device uint64_t       *C         [[buffer(6)]], /* [M, N] */
    device const uint32_t *cfg       [[buffer(7)]], /* [M, N, K_pad, extra_shift, accum_add] */
    device atomic_uint    *err_flags [[buffer(8)]],
    uint2 lid  [[thread_position_in_threadgroup]],
    uint2 tgid [[threadgroup_position_in_grid]])
{
    uint32_t M = cfg[0], N = cfg[1], K_pad = cfg[2], extra_shift = cfg[3], accum_add = cfg[4];
    uint32_t K4 = K_pad >> 2U;
    threadgroup ushort sA[64][34];
    threadgroup ushort sB[64][34];
    uint64_t acc[4][4];
    for (uint32_t i = 0U; i < 4U; ++i) for (uint32_t j = 0U; j < 4U; ++j) acc[i][j] = 0ULL;

    for (uint32_t tt = 0U; tt < K_pad; tt += 32U) {
        uint32_t t4 = (tt >> 2U) + (lid.x & 7U);
        uint32_t c_off = (lid.x & 7U) * 4U;
        uint32_t r_base = (lid.x >> 3U) * 16U + lid.y;
        for (uint32_t p = 0U; p < 2U; ++p) {
            uint32_t ry = r_base + p * 32U;
            uint32_t gm = tgid.y * 64U + ry;
            uint32_t gn = tgid.x * 64U + ry;
            ushort4 va = (gm < M) ? A4[(uint64_t)gm * (uint64_t)K4 + t4] : ushort4((ushort)POS16_H);
            ushort4 vb = (gn < N) ? B4[(uint64_t)gn * (uint64_t)K4 + t4] : ushort4((ushort)POS16_H);
            sA[ry][c_off + 0U] = va.x; sA[ry][c_off + 1U] = va.y; sA[ry][c_off + 2U] = va.z; sA[ry][c_off + 3U] = va.w;
            sB[ry][c_off + 0U] = vb.x; sB[ry][c_off + 1U] = vb.y; sB[ry][c_off + 2U] = vb.z; sB[ry][c_off + 3U] = vb.w;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);

        for (uint32_t ch = 0U; ch < 32U; ch += 16U) {
            uint32_t p00=0U,p01=0U,p02=0U,p03=0U, p10=0U,p11=0U,p12=0U,p13=0U;
            uint32_t p20=0U,p21=0U,p22=0U,p23=0U, p30=0U,p31=0U,p32=0U,p33=0U;
            for (uint32_t k = ch; k < ch + 16U; ++k) {
                uint32_t a0 = sA[lid.y][k], a1 = sA[lid.y + 16U][k], a2 = sA[lid.y + 32U][k], a3 = sA[lid.y + 48U][k];
                uint32_t b0 = sB[lid.x][k], b1 = sB[lid.x + 16U][k], b2 = sB[lid.x + 32U][k], b3 = sB[lid.x + 48U][k];
                p00 += a0*b0; p01 += a0*b1; p02 += a0*b2; p03 += a0*b3;
                p10 += a1*b0; p11 += a1*b1; p12 += a1*b2; p13 += a1*b3;
                p20 += a2*b0; p21 += a2*b1; p22 += a2*b2; p23 += a2*b3;
                p30 += a3*b0; p31 += a3*b1; p32 += a3*b2; p33 += a3*b3;
            }
            acc[0][0]+=p00; acc[0][1]+=p01; acc[0][2]+=p02; acc[0][3]+=p03;
            acc[1][0]+=p10; acc[1][1]+=p11; acc[1][2]+=p12; acc[1][3]+=p13;
            acc[2][0]+=p20; acc[2][1]+=p21; acc[2][2]+=p22; acc[2][3]+=p23;
            acc[3][0]+=p30; acc[3][1]+=p31; acc[3][2]+=p32; acc[3][3]+=p33;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint32_t do_acc = accum_add & 1U;
    uint32_t prA = (accum_add >> 1U) & 1U;
    uint32_t prB = (accum_add >> 2U) & 1U;
    uint64_t k_off = (uint64_t)K_pad * ((uint64_t)POS16_H * (uint64_t)POS16_H);

    uint32_t r0 = tgid.y * 64U + lid.y;
    uint32_t c0 = tgid.x * 64U + lid.x;
    for (uint32_t i = 0U; i < 4U; ++i) {
        uint32_t gr = r0 + i * 16U;
        if (gr >= M) continue;
        uint32_t sa = sumA[gr];
        uint32_t lshA = 0U, rshA = 0U;
        pos16_shifts_from_bitlen((prA != 0U) ? metaA[gr] : metaA[0], lshA, rshA);
        for (uint32_t j = 0U; j < 4U; ++j) {
            uint32_t gc = c0 + j * 16U;
            if (gc >= N) continue;
            uint32_t lshB = 0U, rshB = 0U;
            pos16_shifts_from_bitlen((prB != 0U) ? metaB[gc] : metaB[0], lshB, rshB);
            uint32_t total_r = UNISON_B + extra_shift + lshA + lshB;
            uint32_t total_l = rshA + rshB;
            uint64_t res = pos16_resolve_to_dp64(acc[i][j], k_off, sa, sumB[gc], total_r, total_l, err_flags);
            uint64_t idx = (uint64_t)gr * (uint64_t)N + (uint64_t)gc;
            C[idx] = (do_acc != 0U) ? dp64_add(C[idx], res, err_flags) : res;
        }
    }
}

/* Split-K Pure-Positive SFT GEMM NT for weight gradients `dW[N, K]` */
kernel void prod_gemm_nt_pos16_splitk(
    device const ushort4  *A4       [[buffer(0)]], /* [M, K_pad/4] */
    device const ushort4  *B4       [[buffer(1)]], /* [N, K_pad/4] */
    device uint64_t       *part_out [[buffer(2)]], /* [S, M, N] */
    device const uint32_t *cfg      [[buffer(3)]], /* [M, N, K_pad, S] */
    uint3 lid  [[thread_position_in_threadgroup]],
    uint3 tgid [[threadgroup_position_in_grid]])
{
    uint32_t M = cfg[0], N = cfg[1], K_pad = cfg[2], S = cfg[3];
    uint32_t K4 = K_pad >> 2U;
    uint32_t s = tgid.z;
    uint32_t num_tiles = K_pad >> 5U;
    uint32_t t_beg = (num_tiles * s) / S;
    uint32_t t_end = (num_tiles * (s + 1U)) / S;

    threadgroup ushort sA[64][34];
    threadgroup ushort sB[64][34];
    uint64_t acc[4][4];
    for (uint32_t i = 0U; i < 4U; ++i) for (uint32_t j = 0U; j < 4U; ++j) acc[i][j] = 0ULL;

    for (uint32_t ti = t_beg; ti < t_end; ++ti) {
        uint32_t tt = ti << 5U;
        uint32_t t4 = (tt >> 2U) + (lid.x & 7U);
        uint32_t c_off = (lid.x & 7U) * 4U;
        uint32_t r_base = (lid.x >> 3U) * 16U + lid.y;
        for (uint32_t p = 0U; p < 2U; ++p) {
            uint32_t ry = r_base + p * 32U;
            uint32_t gm = tgid.y * 64U + ry;
            uint32_t gn = tgid.x * 64U + ry;
            ushort4 va = (gm < M) ? A4[(uint64_t)gm * (uint64_t)K4 + t4] : ushort4((ushort)POS16_H);
            ushort4 vb = (gn < N) ? B4[(uint64_t)gn * (uint64_t)K4 + t4] : ushort4((ushort)POS16_H);
            sA[ry][c_off + 0U] = va.x; sA[ry][c_off + 1U] = va.y; sA[ry][c_off + 2U] = va.z; sA[ry][c_off + 3U] = va.w;
            sB[ry][c_off + 0U] = vb.x; sB[ry][c_off + 1U] = vb.y; sB[ry][c_off + 2U] = vb.z; sB[ry][c_off + 3U] = vb.w;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);

        for (uint32_t ch = 0U; ch < 32U; ch += 16U) {
            uint32_t p00=0U,p01=0U,p02=0U,p03=0U, p10=0U,p11=0U,p12=0U,p13=0U;
            uint32_t p20=0U,p21=0U,p22=0U,p23=0U, p30=0U,p31=0U,p32=0U,p33=0U;
            for (uint32_t k = ch; k < ch + 16U; ++k) {
                uint32_t a0 = sA[lid.y][k], a1 = sA[lid.y + 16U][k], a2 = sA[lid.y + 32U][k], a3 = sA[lid.y + 48U][k];
                uint32_t b0 = sB[lid.x][k], b1 = sB[lid.x + 16U][k], b2 = sB[lid.x + 32U][k], b3 = sB[lid.x + 48U][k];
                p00 += a0*b0; p01 += a0*b1; p02 += a0*b2; p03 += a0*b3;
                p10 += a1*b0; p11 += a1*b1; p12 += a1*b2; p13 += a1*b3;
                p20 += a2*b0; p21 += a2*b1; p22 += a2*b2; p23 += a2*b3;
                p30 += a3*b0; p31 += a3*b1; p32 += a3*b2; p33 += a3*b3;
            }
            acc[0][0]+=p00; acc[0][1]+=p01; acc[0][2]+=p02; acc[0][3]+=p03;
            acc[1][0]+=p10; acc[1][1]+=p11; acc[1][2]+=p12; acc[1][3]+=p13;
            acc[2][0]+=p20; acc[2][1]+=p21; acc[2][2]+=p22; acc[2][3]+=p23;
            acc[3][0]+=p30; acc[3][1]+=p31; acc[3][2]+=p32; acc[3][3]+=p33;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint64_t slice_off = (uint64_t)s * (uint64_t)M * (uint64_t)N;
    uint32_t r0 = tgid.y * 64U + lid.y;
    uint32_t c0 = tgid.x * 64U + lid.x;
    for (uint32_t i = 0U; i < 4U; ++i) {
        uint32_t gr = r0 + i * 16U;
        if (gr >= M) continue;
        for (uint32_t j = 0U; j < 4U; ++j) {
            uint32_t gc = c0 + j * 16U;
            if (gc >= N) continue;
            part_out[slice_off + (uint64_t)gr * (uint64_t)N + (uint64_t)gc] = acc[i][j];
        }
    }
}

kernel void prod_gemm_pos16_reduce(
    device const uint64_t *part_in   [[buffer(0)]], /* [S, M, N] */
    device const uint32_t *sumA      [[buffer(1)]], /* [M] */
    device const uint32_t *sumB      [[buffer(2)]], /* [N] */
    device const uint32_t *metaA     [[buffer(3)]],
    device const uint32_t *metaB     [[buffer(4)]],
    device uint64_t       *C         [[buffer(5)]], /* [M, N] */
    device const uint32_t *cfg       [[buffer(6)]], /* [M, N, K_pad, S, extra_shift, accum_add] */
    device atomic_uint    *err_flags [[buffer(7)]],
    uint2 gid [[thread_position_in_grid]])
{
    uint32_t M = cfg[0], N = cfg[1], K_pad = cfg[2], S = cfg[3], extra_shift = cfg[4], accum_add = cfg[5];
    uint32_t gc = gid.x, gr = gid.y;
    if (gr >= M || gc >= N) return;
    uint64_t stride = (uint64_t)M * (uint64_t)N;
    uint64_t idx = (uint64_t)gr * (uint64_t)N + (uint64_t)gc;
    uint64_t tot = 0ULL;
    for (uint32_t s = 0U; s < S; ++s) tot += part_in[(uint64_t)s * stride + idx];

    uint32_t do_acc = accum_add & 1U;
    uint32_t prA = (accum_add >> 1U) & 1U;
    uint32_t prB = (accum_add >> 2U) & 1U;
    uint32_t lshA=0U, rshA=0U, lshB=0U, rshB=0U;
    pos16_shifts_from_bitlen((prA != 0U) ? metaA[gr] : metaA[0], lshA, rshA);
    pos16_shifts_from_bitlen((prB != 0U) ? metaB[gc] : metaB[0], lshB, rshB);
    uint32_t total_r = UNISON_B + extra_shift + lshA + lshB;
    uint32_t total_l = rshA + rshB;
    uint64_t k_off = (uint64_t)K_pad * ((uint64_t)POS16_H * (uint64_t)POS16_H);

    uint64_t res = pos16_resolve_to_dp64(tot, k_off, sumA[gr], sumB[gc], total_r, total_l, err_flags);
    C[idx] = (do_acc != 0U) ? dp64_add(C[idx], res, err_flags) : res;
}

/* ============================================================================
 * LEAN-PROVED POSITIVE-CARRIER TILED CAUSAL ATTENTION (`PositiveU16`)
 * Coalesced [B*H, T, d_h] layout + 32x32 causal tiles + exact `psi_f_q40`/`rho`
 * ============================================================================ */

/* Pack [B_seq, T, H, d_h] -> contiguous [B_seq * H, T, d_h] (uint16_t) + exact sumX[B_seq * H, T] */
kernel void prod_pos16_pack_bthd(
    device const uint64_t *X         [[buffer(0)]], /* [B_seq, T, H, dh] */
    device const uint32_t *meta      [[buffer(1)]],
    device uint16_t       *X_pos     [[buffer(2)]], /* [B_seq * H, T, dh] */
    device uint32_t       *sumX      [[buffer(3)]], /* [B_seq * H, T] */
    device const uint32_t *cfg       [[buffer(4)]], /* [B_seq, T, H, dh] */
    device atomic_uint    *err_flags [[buffer(5)]],
    uint3 tgid [[threadgroup_position_in_grid]],
    uint  lid  [[thread_index_in_threadgroup]],
    uint  sg_id [[simdgroup_index_in_threadgroup]],
    uint  lane  [[thread_index_in_simdgroup]])
{
    uint32_t B_seq = cfg[0], T = cfg[1], H = cfg[2], dh = cfg[3];
    uint32_t t = tgid.x, h = tgid.y, b = tgid.z;
    if (b >= B_seq || h >= H || t >= T) return;
    uint32_t lsh = 0U, rsh = 0U;
    pos16_shifts_from_bitlen(meta[0], lsh, rsh);

    uint32_t bh = b * H + h;
    uint64_t src_base = (((uint64_t)b * (uint64_t)T + (uint64_t)t) * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;
    uint64_t dst_base = ((uint64_t)bh * (uint64_t)T + (uint64_t)t) * (uint64_t)dh;
    uint32_t acc = 0U;
    for (uint32_t c = lid; c < dh; c += 64U) {
        uint16_t u = pos16_encode_word(X[src_base + c], lsh, rsh, err_flags);
        X_pos[dst_base + c] = u;
        acc += (uint32_t)u;
    }
    uint32_t ss = simd_sum(acc);
    threadgroup uint32_t s_sum[2];
    if (lane == 0U) s_sum[sg_id] = ss;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    if (lid == 0U) sumX[(uint64_t)bh * (uint64_t)T + (uint64_t)t] = s_sum[0] + s_sum[1];
}

/* 32x32 lower-triangular causal tiled A_pos[BH, T, dh] * B_pos[BH, T, dh]^T -> Out[BH, T, T] */
kernel void prod_attn_qk_pos16(
    device const ushort4  *A4        [[buffer(0)]], /* [BH, T, dh/4] */
    device const ushort4  *B4        [[buffer(1)]], /* [BH, T, dh/4] */
    device const uint32_t *sumA      [[buffer(2)]], /* [BH, T] */
    device const uint32_t *sumB      [[buffer(3)]], /* [BH, T] */
    device const uint32_t *metaA     [[buffer(4)]],
    device const uint32_t *metaB     [[buffer(5)]],
    device uint64_t       *Out       [[buffer(6)]], /* [BH, T, T] */
    device const uint32_t *cfg       [[buffer(7)]], /* [BH, T, dh, extra_shift] */
    device atomic_uint    *err_flags [[buffer(8)]],
    uint3 lid  [[thread_position_in_threadgroup]],
    uint3 tgid [[threadgroup_position_in_grid]])
{
    uint32_t BH = cfg[0], T = cfg[1], dh = cfg[2], extra_shift = cfg[3];
    uint32_t j_tile = tgid.x, t_tile = tgid.y, bh = tgid.z;
    if (bh >= BH || j_tile > t_tile) return;

    uint32_t dh4 = dh >> 2U;
    uint32_t t_base = t_tile * 32U;
    uint32_t j_base = j_tile * 32U;
    threadgroup ushort sA[32][34];
    threadgroup ushort sB[32][34];
    uint64_t acc00 = 0ULL, acc01 = 0ULL, acc10 = 0ULL, acc11 = 0ULL;

    uint32_t load_ry = (lid.y << 1U) | (lid.x >> 3U);
    uint32_t load_c4 = lid.x & 7U;
    uint32_t load_co = load_c4 * 4U;

    for (uint32_t kk = 0U; kk < dh; kk += 32U) {
        uint32_t k4 = (kk >> 2U) + load_c4;
        ushort4 va = A4[((uint64_t)bh * (uint64_t)T + (uint64_t)(t_base + load_ry)) * (uint64_t)dh4 + k4];
        ushort4 vb = B4[((uint64_t)bh * (uint64_t)T + (uint64_t)(j_base + load_ry)) * (uint64_t)dh4 + k4];
        sA[load_ry][load_co + 0U] = va.x; sA[load_ry][load_co + 1U] = va.y;
        sA[load_ry][load_co + 2U] = va.z; sA[load_ry][load_co + 3U] = va.w;
        sB[load_ry][load_co + 0U] = vb.x; sB[load_ry][load_co + 1U] = vb.y;
        sB[load_ry][load_co + 2U] = vb.z; sB[load_ry][load_co + 3U] = vb.w;
        threadgroup_barrier(mem_flags::mem_threadgroup);

        for (uint32_t ch = 0U; ch < 32U; ch += 16U) {
            uint32_t p00 = 0U, p01 = 0U, p10 = 0U, p11 = 0U;
            for (uint32_t k = ch; k < ch + 16U; ++k) {
                uint32_t a0 = sA[lid.y][k], a1 = sA[lid.y + 16U][k];
                uint32_t b0 = sB[lid.x][k], b1 = sB[lid.x + 16U][k];
                p00 += a0 * b0; p01 += a0 * b1;
                p10 += a1 * b0; p11 += a1 * b1;
            }
            acc00 += p00; acc01 += p01; acc10 += p10; acc11 += p11;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint32_t lshA = 0U, rshA = 0U, lshB = 0U, rshB = 0U;
    pos16_shifts_from_bitlen(metaA[0], lshA, rshA);
    pos16_shifts_from_bitlen(metaB[0], lshB, rshB);
    uint32_t total_r = UNISON_B + extra_shift + lshA + lshB;
    uint32_t total_l = rshA + rshB;
    uint64_t k_off = (uint64_t)dh * ((uint64_t)POS16_H * (uint64_t)POS16_H);

    uint32_t r0 = t_base + lid.y, r1 = r0 + 16U;
    uint32_t c0 = j_base + lid.x, c1 = c0 + 16U;
    uint64_t bh_row = (uint64_t)bh * (uint64_t)T;
    uint32_t sa0 = sumA[bh_row + r0], sa1 = sumA[bh_row + r1];
    uint32_t sb0 = sumB[bh_row + c0], sb1 = sumB[bh_row + c1];
    uint64_t out_bh = (uint64_t)bh * (uint64_t)T * (uint64_t)T;

    if (c0 <= r0) Out[out_bh + (uint64_t)r0 * (uint64_t)T + c0] = pos16_resolve_to_dp64(acc00, k_off, sa0, sb0, total_r, total_l, err_flags);
    if (c1 <= r0) Out[out_bh + (uint64_t)r0 * (uint64_t)T + c1] = pos16_resolve_to_dp64(acc01, k_off, sa0, sb1, total_r, total_l, err_flags);
    if (c0 <= r1) Out[out_bh + (uint64_t)r1 * (uint64_t)T + c0] = pos16_resolve_to_dp64(acc10, k_off, sa1, sb0, total_r, total_l, err_flags);
    if (c1 <= r1) Out[out_bh + (uint64_t)r1 * (uint64_t)T + c1] = pos16_resolve_to_dp64(acc11, k_off, sa1, sb1, total_r, total_l, err_flags);
}

/* Exact Lean-proved psi_F softmax over causal row R_cache[bh, t, 0..t] -> P_cache, R_cache, P_u16 */
kernel void prod_attn_softmax_pos16(
    device uint64_t       *P_cache   [[buffer(0)]], /* [BH, T, T] */
    device uint64_t       *R_cache   [[buffer(1)]], /* [BH, T, T] in: scores, out: r_mag */
    device uint16_t       *P_u16     [[buffer(2)]], /* [BH, T, T] 15-bit non-negative [0, 32768], 0 for j<d0 or j>t */
    device const uint32_t *cfg       [[buffer(3)]], /* [BH, T, H] */
    device atomic_uint    *err_flags [[buffer(4)]],
    device const uint32_t *doc_start [[buffer(5)]], /* [B_seq, T] */
    uint2 tgid [[threadgroup_position_in_grid]],
    uint  lid  [[thread_index_in_threadgroup]])
{
    uint32_t BH = cfg[0], T = cfg[1], H = cfg[2];
    uint32_t t = tgid.x, bh = tgid.y;
    if (bh >= BH || t >= T) return;
    uint32_t b = bh / H;
    uint32_t d0 = doc_start[(uint64_t)b * (uint64_t)T + (uint64_t)t];
    if (d0 > t) d0 = t;
    uint64_t pr_base = ((uint64_t)bh * (uint64_t)T + (uint64_t)t) * (uint64_t)T;

    threadgroup uint32_t s_mdir[64];
    threadgroup uint64_t s_mmag[64];
    threadgroup uint32_t s_mhas[64];
    threadgroup uint64_t s_z[64];

    ceil_int_t localM; localM.dir = 0U; localM.mag = 0ULL;
    uint32_t has_any = 0U;
    for (uint32_t j = d0 + lid; j <= t; j += 64U) {
        ceil_int_t cj = dp64_ceil_int(R_cache[pr_base + j], err_flags);
        if (has_any == 0U || ceil_int_lt(localM, cj)) { localM = cj; has_any = 1U; }
    }
    s_mdir[lid] = localM.dir; s_mmag[lid] = localM.mag; s_mhas[lid] = has_any;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s && s_mhas[lid + s] != 0U) {
            ceil_int_t b_m; b_m.dir = s_mdir[lid + s]; b_m.mag = s_mmag[lid + s];
            if (s_mhas[lid] == 0U) {
                s_mdir[lid] = b_m.dir; s_mmag[lid] = b_m.mag; s_mhas[lid] = 1U;
            } else {
                ceil_int_t a_m; a_m.dir = s_mdir[lid]; a_m.mag = s_mmag[lid];
                if (ceil_int_lt(a_m, b_m)) { s_mdir[lid] = b_m.dir; s_mmag[lid] = b_m.mag; }
            }
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    ceil_int_t M; M.dir = s_mdir[0]; M.mag = s_mmag[0];

    uint64_t localZ = 0ULL;
    for (uint32_t j = d0 + lid; j <= t; j += 64U) {
        uint64_t q = 0ULL, r = 0ULL;
        gap_from_ceil(M, R_cache[pr_base + j], &q, &r, err_flags);
        uint64_t m = psi_f_q40(q, r, err_flags);
        P_cache[pr_base + j] = m;
        R_cache[pr_base + j] = r;
        localZ += m;
    }
    s_z[lid] = localZ;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) s_z[lid] += s_z[lid + s];
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    uint64_t zQ40 = s_z[0];

    for (uint32_t j = lid; j < T; j += 64U) {
        if (j >= d0 && j <= t) {
            uint64_t m = P_cache[pr_base + j];
            uint64_t pj = (zQ40 != 0ULL) ? u128_round_div64(u128_shl(u128_from_u64(m), UNISON_B), zQ40, err_flags) : 0ULL;
            P_cache[pr_base + j] = pj;
            P_u16[pr_base + j] = (uint16_t)pos16_round_div_pow2_u64(pj, UNISON_B - POS16_PW);
        } else {
            P_cache[pr_base + j] = 0ULL;
            P_u16[pr_base + j] = 0U;
        }
    }
}

/* 32x32 lower-triangular causal tiled O[b, t, h, c] = P_u16[bh, t, 0..t] * V_pos[bh, 0..t, c] */
kernel void prod_attn_pv_pos16(
    device const ushort4  *P4        [[buffer(0)]], /* [BH, T, T/4] */
    device const ushort4  *V4        [[buffer(1)]], /* [BH, T, dh/4] */
    device const uint32_t *metaV     [[buffer(2)]],
    device uint64_t       *O_out     [[buffer(3)]], /* [B_seq, T, H, dh] */
    device const uint32_t *cfg       [[buffer(4)]], /* [B_seq, T, H, dh] */
    device atomic_uint    *err_flags [[buffer(5)]],
    uint3 lid  [[thread_position_in_threadgroup]],
    uint3 tgid [[threadgroup_position_in_grid]])
{
    uint32_t B_seq = cfg[0], T = cfg[1], H = cfg[2], dh = cfg[3];
    uint32_t c_tile = tgid.x, t_tile = tgid.y, bh = tgid.z;
    if (bh >= B_seq * H) return;
    uint32_t b = bh / H, h = bh % H;
    uint32_t T4 = T >> 2U, dh4 = dh >> 2U;
    uint32_t t_base = t_tile * 32U, c_base = c_tile * 32U;

    threadgroup ushort sP[32][34];
    threadgroup ushort sV[32][34];
    uint64_t acc00 = 0ULL, acc01 = 0ULL, acc10 = 0ULL, acc11 = 0ULL;
    uint32_t sp0 = 0U, sp1 = 0U;

    uint32_t load_ry = (lid.y << 1U) | (lid.x >> 3U);
    uint32_t load_c4 = lid.x & 7U;
    uint32_t load_co = load_c4 * 4U;

    for (uint32_t j_tile = 0U; j_tile <= t_tile; ++j_tile) {
        uint32_t j_base = j_tile * 32U;
        ushort4 vp = P4[((uint64_t)bh * (uint64_t)T + (uint64_t)(t_base + load_ry)) * (uint64_t)T4 + (j_base >> 2U) + load_c4];
        ushort4 vv = V4[((uint64_t)bh * (uint64_t)T + (uint64_t)(j_base + load_ry)) * (uint64_t)dh4 + (c_base >> 2U) + load_c4];
        sP[load_ry][load_co + 0U] = vp.x; sP[load_ry][load_co + 1U] = vp.y;
        sP[load_ry][load_co + 2U] = vp.z; sP[load_ry][load_co + 3U] = vp.w;
        sV[load_ry][load_co + 0U] = vv.x; sV[load_ry][load_co + 1U] = vv.y;
        sV[load_ry][load_co + 2U] = vv.z; sV[load_ry][load_co + 3U] = vv.w;
        threadgroup_barrier(mem_flags::mem_threadgroup);

        for (uint32_t ch = 0U; ch < 32U; ch += 4U) {
            uint32_t m00 = 0U, m01 = 0U, m10 = 0U, m11 = 0U;
            for (uint32_t k = ch; k < ch + 4U; ++k) {
                uint32_t p0 = sP[lid.y][k], p1 = sP[lid.y + 16U][k];
                uint32_t v0 = sV[k][lid.x], v1 = sV[k][lid.x + 16U];
                sp0 += p0; sp1 += p1;
                m00 += p0 * v0; m01 += p0 * v1;
                m10 += p1 * v0; m11 += p1 * v1;
            }
            acc00 += m00; acc01 += m01; acc10 += m10; acc11 += m11;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint32_t lshV = 0U, rshV = 0U;
    pos16_shifts_from_bitlen(metaV[0], lshV, rshV);
    uint32_t total_r = POS16_PW + lshV;
    uint32_t total_l = rshV;

    uint32_t r0 = t_base + lid.y, r1 = r0 + 16U;
    uint32_t c0 = c_base + lid.x, c1 = c0 + 16U;
    uint64_t o0 = (((uint64_t)b * (uint64_t)T + (uint64_t)r0) * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;
    uint64_t o1 = (((uint64_t)b * (uint64_t)T + (uint64_t)r1) * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;
    O_out[o0 + c0] = pos16_resolve_nonneg_to_dp64(acc00, sp0, total_r, total_l, err_flags);
    O_out[o0 + c1] = pos16_resolve_nonneg_to_dp64(acc01, sp0, total_r, total_l, err_flags);
    O_out[o1 + c0] = pos16_resolve_nonneg_to_dp64(acc10, sp1, total_r, total_l, err_flags);
    O_out[o1 + c1] = pos16_resolve_nonneg_to_dp64(acc11, sp1, total_r, total_l, err_flags);
}

/* Exact a_bar + dS_tj = p_tj * (a_j - a_bar) * rho(r_tj) + fused max_bitlen(dS) */
kernel void prod_attn_ds_pos16(
    device const uint64_t *P_cache   [[buffer(0)]], /* [BH, T, T] */
    device const uint64_t *R_cache   [[buffer(1)]], /* [BH, T, T] */
    device uint64_t       *dS_cache  [[buffer(2)]], /* [BH, T, T] in: a_j, out: dS_tj */
    device atomic_uint    *metaDS    [[buffer(3)]], /* metaDS[0] = max_bitlen(dS) */
    device const uint32_t *cfg       [[buffer(4)]], /* [BH, T, H] */
    device atomic_uint    *err_flags [[buffer(5)]],
    device const uint32_t *doc_start [[buffer(6)]], /* [B_seq, T] */
    uint2 tgid  [[threadgroup_position_in_grid]],
    uint  lid   [[thread_index_in_threadgroup]],
    uint  sg_id [[simdgroup_index_in_threadgroup]],
    uint  lane  [[thread_index_in_simdgroup]])
{
    uint32_t BH = cfg[0], T = cfg[1], H = cfg[2];
    uint32_t t = tgid.x, bh = tgid.y;
    if (bh >= BH || t >= T) return;
    uint32_t b = bh / H;
    uint32_t d0 = doc_start[(uint64_t)b * (uint64_t)T + (uint64_t)t];
    if (d0 > t) d0 = t;
    uint64_t pr_base = ((uint64_t)bh * (uint64_t)T + (uint64_t)t) * (uint64_t)T;

    threadgroup uint64_t s_hl[64];
    threadgroup uint64_t s_hh[64];
    threadgroup uint64_t s_rl[64];
    threadgroup uint64_t s_rh[64];
    threadgroup uint64_t s_neg_abar;
    threadgroup uint32_t s_bl[2];

    acc128_t abar_acc = acc128_empty();
    for (uint32_t j = d0 + lid; j <= t; j += 64U) {
        uint64_t a_j = dS_cache[pr_base + j];
        uint64_t p_j = P_cache[pr_base + j];
        if (p_j != 0ULL && a_j != 0ULL) {
            dp64_t da = dp64_unpack(a_j, err_flags);
            if (da.mag < UNISON_SIGN32 && p_j < UNISON_SIGN32) {
                acc128_fma_u32_branchless(abar_acc, da.dir, (uint32_t)da.mag, (uint32_t)p_j);
            } else {
                acc128_add_u128(abar_acc, da.dir, u128_mul64(da.mag, p_j), err_flags);
            }
        }
    }
    s_hl[lid] = abar_acc.held.lo; s_hh[lid] = abar_acc.held.hi;
    s_rl[lid] = abar_acc.ret.lo;  s_rh[lid] = abar_acc.ret.hi;
    threadgroup_barrier(mem_flags::mem_threadgroup);

    for (uint32_t s = 32U; s > 0U; s >>= 1U) {
        if (lid < s) {
            u128_t ha; ha.lo = s_hl[lid]; ha.hi = s_hh[lid];
            u128_t hb; hb.lo = s_hl[lid + s]; hb.hi = s_hh[lid + s];
            u128_t hs = u128_add(ha, hb, err_flags);
            s_hl[lid] = hs.lo; s_hh[lid] = hs.hi;

            u128_t ra; ra.lo = s_rl[lid]; ra.hi = s_rh[lid];
            u128_t rb; rb.lo = s_rl[lid + s]; rb.hi = s_rh[lid + s];
            u128_t rs = u128_add(ra, rb, err_flags);
            s_rl[lid] = rs.lo; s_rh[lid] = rs.hi;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    if (lid == 0U) {
        acc128_t tot;
        tot.held.lo = s_hl[0]; tot.held.hi = s_hh[0];
        tot.ret.lo = s_rl[0];  tot.ret.hi = s_rh[0];
        s_neg_abar = dp64_opposite(acc128_resolve_shift(tot, UNISON_B, err_flags), err_flags);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    uint64_t neg_abar = s_neg_abar;

    uint32_t best_bl = 0U;
    for (uint32_t j = lid; j <= t; j += 64U) {
        uint64_t ds_w = 0ULL;
        if (j >= d0) {
            uint64_t diff = dp64_add(dS_cache[pr_base + j], neg_abar, err_flags);
            uint64_t p_j = P_cache[pr_base + j];
            if (diff != 0ULL && p_j != 0ULL) {
                uint64_t rho = rho_dyadic_mag(R_cache[pr_base + j], err_flags);
                uint64_t p_rho = u128_round_div_pow2(u128_mul64(p_j, rho), UNISON_B, err_flags);
                dp64_t dd = dp64_unpack(diff, err_flags);
                uint64_t ds_mag = u128_round_div_pow2(u128_mul64(dd.mag, p_rho), UNISON_B, err_flags);
                ds_w = dp64_pack_checked(dd.dir, ds_mag, err_flags);
                if (ds_mag > 0ULL) {
                    uint32_t bl = 64U - (uint32_t)clz(ds_mag);
                    if (bl > best_bl) best_bl = bl;
                }
            }
        }
        dS_cache[pr_base + j] = ds_w;
    }
    uint32_t sb = simd_max(best_bl);
    if (lane == 0U) s_bl[sg_id] = sb;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    if (lid == 0U) {
        uint32_t m = (s_bl[0] > s_bl[1]) ? s_bl[0] : s_bl[1];
        if (m > 0U) atomic_fetch_max_explicit(&metaDS[0], m, memory_order_relaxed);
    }
}

/* Pack lower-triangle dS_cache[BH, T, T] -> dS_pos[BH, T, T] (POS16_H for j > t) */
kernel void prod_attn_pack_ds_pos16(
    device const uint64_t *dS_cache  [[buffer(0)]],
    device const uint32_t *metaDS    [[buffer(1)]],
    device uint16_t       *dS_pos    [[buffer(2)]],
    device const uint32_t *cfg       [[buffer(3)]], /* [BH, T] */
    device atomic_uint    *err_flags [[buffer(4)]],
    uint2 tgid [[threadgroup_position_in_grid]],
    uint  lid  [[thread_index_in_threadgroup]])
{
    uint32_t BH = cfg[0], T = cfg[1];
    uint32_t t = tgid.x, bh = tgid.y;
    if (bh >= BH || t >= T) return;
    uint32_t lsh = 0U, rsh = 0U;
    pos16_shifts_from_bitlen(metaDS[0], lsh, rsh);
    uint64_t base = ((uint64_t)bh * (uint64_t)T + (uint64_t)t) * (uint64_t)T;
    for (uint32_t j = lid; j < T; j += 64U) {
        dS_pos[base + j] = (j <= t) ? pos16_encode_word(dS_cache[base + j], lsh, rsh, err_flags) : (uint16_t)POS16_H;
    }
}

/* 32x32 lower-triangular causal tiled dQ[b, t, h, c] = (1/2^score_shift) * dS_pos[bh, t, 0..t] * K_pos[bh, 0..t, c] */
kernel void prod_attn_bwd_dq_pos16(
    device const ushort4  *DS4       [[buffer(0)]], /* [BH, T, T/4] */
    device const ushort4  *K4        [[buffer(1)]], /* [BH, T, dh/4] */
    device const uint32_t *metaDS    [[buffer(2)]],
    device const uint32_t *metaK     [[buffer(3)]],
    device uint64_t       *dQ_out    [[buffer(4)]], /* [B_seq, T, H, dh] */
    device const uint32_t *cfg       [[buffer(5)]], /* [B_seq, T, H, dh, score_shift] */
    device atomic_uint    *err_flags [[buffer(6)]],
    uint3 lid  [[thread_position_in_threadgroup]],
    uint3 tgid [[threadgroup_position_in_grid]])
{
    uint32_t B_seq = cfg[0], T = cfg[1], H = cfg[2], dh = cfg[3], score_shift = cfg[4];
    uint32_t c_tile = tgid.x, t_tile = tgid.y, bh = tgid.z;
    if (bh >= B_seq * H) return;
    uint32_t b = bh / H, h = bh % H;
    uint32_t T4 = T >> 2U, dh4 = dh >> 2U;
    uint32_t t_base = t_tile * 32U, c_base = c_tile * 32U;

    threadgroup ushort sA[32][34];
    threadgroup ushort sB[32][34];
    uint64_t acc00 = 0ULL, acc01 = 0ULL, acc10 = 0ULL, acc11 = 0ULL;
    uint32_t sa0 = 0U, sa1 = 0U, sb0 = 0U, sb1 = 0U;

    uint32_t load_ry = (lid.y << 1U) | (lid.x >> 3U);
    uint32_t load_c4 = lid.x & 7U;
    uint32_t load_co = load_c4 * 4U;

    for (uint32_t j_tile = 0U; j_tile <= t_tile; ++j_tile) {
        uint32_t j_base = j_tile * 32U;
        ushort4 va = DS4[((uint64_t)bh * (uint64_t)T + (uint64_t)(t_base + load_ry)) * (uint64_t)T4 + (j_base >> 2U) + load_c4];
        ushort4 vb = K4[((uint64_t)bh * (uint64_t)T + (uint64_t)(j_base + load_ry)) * (uint64_t)dh4 + (c_base >> 2U) + load_c4];
        sA[load_ry][load_co + 0U] = va.x; sA[load_ry][load_co + 1U] = va.y;
        sA[load_ry][load_co + 2U] = va.z; sA[load_ry][load_co + 3U] = va.w;
        sB[load_ry][load_co + 0U] = vb.x; sB[load_ry][load_co + 1U] = vb.y;
        sB[load_ry][load_co + 2U] = vb.z; sB[load_ry][load_co + 3U] = vb.w;
        threadgroup_barrier(mem_flags::mem_threadgroup);

        for (uint32_t ch = 0U; ch < 32U; ch += 16U) {
            uint32_t m00 = 0U, m01 = 0U, m10 = 0U, m11 = 0U;
            for (uint32_t k = ch; k < ch + 16U; ++k) {
                uint32_t a0 = sA[lid.y][k], a1 = sA[lid.y + 16U][k];
                uint32_t b0 = sB[k][lid.x], b1 = sB[k][lid.x + 16U];
                sa0 += a0; sa1 += a1; sb0 += b0; sb1 += b1;
                m00 += a0 * b0; m01 += a0 * b1;
                m10 += a1 * b0; m11 += a1 * b1;
            }
            acc00 += m00; acc01 += m01; acc10 += m10; acc11 += m11;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint32_t lshA = 0U, rshA = 0U, lshB = 0U, rshB = 0U;
    pos16_shifts_from_bitlen(metaDS[0], lshA, rshA);
    pos16_shifts_from_bitlen(metaK[0], lshB, rshB);
    uint32_t total_r = UNISON_B + score_shift + lshA + lshB;
    uint32_t total_l = rshA + rshB;
    uint64_t L_len = (uint64_t)((t_tile + 1U) * 32U);
    uint64_t k_off = L_len * ((uint64_t)POS16_H * (uint64_t)POS16_H);

    uint32_t r0 = t_base + lid.y, r1 = r0 + 16U;
    uint32_t c0 = c_base + lid.x, c1 = c0 + 16U;
    uint64_t o0 = (((uint64_t)b * (uint64_t)T + (uint64_t)r0) * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;
    uint64_t o1 = (((uint64_t)b * (uint64_t)T + (uint64_t)r1) * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;
    dQ_out[o0 + c0] = pos16_resolve_to_dp64(acc00, k_off, sa0, sb0, total_r, total_l, err_flags);
    dQ_out[o0 + c1] = pos16_resolve_to_dp64(acc01, k_off, sa0, sb1, total_r, total_l, err_flags);
    dQ_out[o1 + c0] = pos16_resolve_to_dp64(acc10, k_off, sa1, sb0, total_r, total_l, err_flags);
    dQ_out[o1 + c1] = pos16_resolve_to_dp64(acc11, k_off, sa1, sb1, total_r, total_l, err_flags);
}

/* Fused 32x32 coalesced causal tiled dK = (1/2^score_shift)*dS_pos^T*Q_pos & dV = P_u16^T*dO_pos */
kernel void prod_attn_bwd_kv_pos16(
    device const ushort4  *DS4       [[buffer(0)]], /* [BH, T, T/4] */
    device const ushort4  *P4        [[buffer(1)]], /* [BH, T, T/4] */
    device const ushort4  *Q4        [[buffer(2)]], /* [BH, T, dh/4] */
    device const ushort4  *DO4       [[buffer(3)]], /* [BH, T, dh/4] */
    device const uint32_t *metaDS    [[buffer(4)]],
    device const uint32_t *metaQ     [[buffer(5)]],
    device const uint32_t *metaDO    [[buffer(6)]],
    device uint64_t       *dK_out    [[buffer(7)]], /* [B_seq, T, H, dh] */
    device uint64_t       *dV_out    [[buffer(8)]], /* [B_seq, T, H, dh] */
    device const uint32_t *cfg       [[buffer(9)]], /* [B_seq, T, H, dh, score_shift] */
    device atomic_uint    *err_flags [[buffer(10)]],
    uint3 lid  [[thread_position_in_threadgroup]],
    uint3 tgid [[threadgroup_position_in_grid]])
{
    uint32_t B_seq = cfg[0], T = cfg[1], H = cfg[2], dh = cfg[3], score_shift = cfg[4];
    uint32_t c_tile = tgid.x, j_tile = tgid.y, bh = tgid.z;
    if (bh >= B_seq * H) return;
    uint32_t b = bh / H, h = bh % H;
    uint32_t T4 = T >> 2U, dh4 = dh >> 2U;
    uint32_t j_base = j_tile * 32U, c_base = c_tile * 32U;
    uint32_t n_tiles = T >> 5U;

    threadgroup ushort sDST[32][34];
    threadgroup ushort sPT[32][34];
    threadgroup ushort sQ[32][34];
    threadgroup ushort sDO[32][34];
    uint64_t dk00 = 0ULL, dk01 = 0ULL, dk10 = 0ULL, dk11 = 0ULL;
    uint64_t dv00 = 0ULL, dv01 = 0ULL, dv10 = 0ULL, dv11 = 0ULL;
    uint32_t sds0 = 0U, sds1 = 0U, sq0 = 0U, sq1 = 0U;
    uint32_t sp0 = 0U, sp1 = 0U;

    uint32_t load_ry = (lid.y << 1U) | (lid.x >> 3U);
    uint32_t load_c4 = lid.x & 7U;
    uint32_t load_co = load_c4 * 4U;

    for (uint32_t t_tile = j_tile; t_tile < n_tiles; ++t_tile) {
        uint32_t t_base = t_tile * 32U;
        uint64_t row_t = (uint64_t)bh * (uint64_t)T + (uint64_t)(t_base + load_ry);
        ushort4 vds = DS4[row_t * (uint64_t)T4 + (j_base >> 2U) + load_c4];
        ushort4 vp  = P4[row_t * (uint64_t)T4 + (j_base >> 2U) + load_c4];
        ushort4 vq  = Q4[row_t * (uint64_t)dh4 + (c_base >> 2U) + load_c4];
        ushort4 vdo = DO4[row_t * (uint64_t)dh4 + (c_base >> 2U) + load_c4];
        /* Coalesced read along j -> transposed store sDST[jx][ty] and sPT[jx][ty] */
        sDST[load_co + 0U][load_ry] = vds.x; sDST[load_co + 1U][load_ry] = vds.y;
        sDST[load_co + 2U][load_ry] = vds.z; sDST[load_co + 3U][load_ry] = vds.w;
        sPT[load_co + 0U][load_ry]  = vp.x;  sPT[load_co + 1U][load_ry]  = vp.y;
        sPT[load_co + 2U][load_ry]  = vp.z;  sPT[load_co + 3U][load_ry]  = vp.w;
        sQ[load_ry][load_co + 0U]   = vq.x;  sQ[load_ry][load_co + 1U]   = vq.y;
        sQ[load_ry][load_co + 2U]   = vq.z;  sQ[load_ry][load_co + 3U]   = vq.w;
        sDO[load_ry][load_co + 0U]  = vdo.x; sDO[load_ry][load_co + 1U]  = vdo.y;
        sDO[load_ry][load_co + 2U]  = vdo.z; sDO[load_ry][load_co + 3U]  = vdo.w;
        threadgroup_barrier(mem_flags::mem_threadgroup);

        for (uint32_t ch = 0U; ch < 32U; ch += 16U) {
            uint32_t m00 = 0U, m01 = 0U, m10 = 0U, m11 = 0U;
            for (uint32_t k = ch; k < ch + 16U; ++k) {
                uint32_t a0 = sDST[lid.y][k], a1 = sDST[lid.y + 16U][k];
                uint32_t b0 = sQ[k][lid.x],   b1 = sQ[k][lid.x + 16U];
                sds0 += a0; sds1 += a1; sq0 += b0; sq1 += b1;
                m00 += a0 * b0; m01 += a0 * b1;
                m10 += a1 * b0; m11 += a1 * b1;
            }
            dk00 += m00; dk01 += m01; dk10 += m10; dk11 += m11;
        }
        for (uint32_t ch = 0U; ch < 32U; ch += 4U) {
            uint32_t m00 = 0U, m01 = 0U, m10 = 0U, m11 = 0U;
            for (uint32_t k = ch; k < ch + 4U; ++k) {
                uint32_t p0 = sPT[lid.y][k], p1 = sPT[lid.y + 16U][k];
                uint32_t v0 = sDO[k][lid.x], v1 = sDO[k][lid.x + 16U];
                sp0 += p0; sp1 += p1;
                m00 += p0 * v0; m01 += p0 * v1;
                m10 += p1 * v0; m11 += p1 * v1;
            }
            dv00 += m00; dv01 += m01; dv10 += m10; dv11 += m11;
        }
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }

    uint32_t lshDS = 0U, rshDS = 0U, lshQ = 0U, rshQ = 0U, lshDO = 0U, rshDO = 0U;
    pos16_shifts_from_bitlen(metaDS[0], lshDS, rshDS);
    pos16_shifts_from_bitlen(metaQ[0],  lshQ,  rshQ);
    pos16_shifts_from_bitlen(metaDO[0], lshDO, rshDO);

    uint32_t dk_r = UNISON_B + score_shift + lshDS + lshQ;
    uint32_t dk_l = rshDS + rshQ;
    uint64_t L_len = (uint64_t)(T - j_base);
    uint64_t k_off = L_len * ((uint64_t)POS16_H * (uint64_t)POS16_H);

    uint32_t dv_r = POS16_PW + lshDO;
    uint32_t dv_l = rshDO;

    uint32_t r0 = j_base + lid.y, r1 = r0 + 16U;
    uint32_t c0 = c_base + lid.x, c1 = c0 + 16U;
    uint64_t o0 = (((uint64_t)b * (uint64_t)T + (uint64_t)r0) * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;
    uint64_t o1 = (((uint64_t)b * (uint64_t)T + (uint64_t)r1) * (uint64_t)H + (uint64_t)h) * (uint64_t)dh;

    dK_out[o0 + c0] = pos16_resolve_to_dp64(dk00, k_off, sds0, sq0, dk_r, dk_l, err_flags);
    dK_out[o0 + c1] = pos16_resolve_to_dp64(dk01, k_off, sds0, sq1, dk_r, dk_l, err_flags);
    dK_out[o1 + c0] = pos16_resolve_to_dp64(dk10, k_off, sds1, sq0, dk_r, dk_l, err_flags);
    dK_out[o1 + c1] = pos16_resolve_to_dp64(dk11, k_off, sds1, sq1, dk_r, dk_l, err_flags);

    dV_out[o0 + c0] = pos16_resolve_nonneg_to_dp64(dv00, sp0, dv_r, dv_l, err_flags);
    dV_out[o0 + c1] = pos16_resolve_nonneg_to_dp64(dv01, sp0, dv_r, dv_l, err_flags);
    dV_out[o1 + c0] = pos16_resolve_nonneg_to_dp64(dv10, sp1, dv_r, dv_l, err_flags);
    dV_out[o1 + c1] = pos16_resolve_nonneg_to_dp64(dv11, sp1, dv_r, dv_l, err_flags);
}
