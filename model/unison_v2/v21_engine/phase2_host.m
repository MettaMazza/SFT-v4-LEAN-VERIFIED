#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#include <stdint.h>
#include <string.h>
#include <mach/mach_time.h>
#include <unistd.h>

static void clean_exit(uint32_t rc) {
    fflush(stdout);
    fflush(stderr);
    _exit(rc);
}

/*
 * Unison v2 — Complete Pure-Unsigned Apple M3 Ultra Metal Trainer, Benchmarker & Generator
 *
 * Strictly zero floats, zero doubles, zero halfs, zero signed integers
 * (except the single OS ABI `main` signature line marked `OS_ABI_ENTRY`).
 *
 * Implements the exact formally proved architecture (`SFT-COMP-UNISON-001` .. `008`):
 * - `B = 24`, `W = 63` master `uint64_t` + `W = 31` fast-path GEMM + 128-bit exact accumulation,
 * - Power-of-2 dimensions (`d`, `H`, `d_h = d/H`, `d_ffn`, `T`, `V`),
 * - Exact Lean-generated rational-pi `ComplexFibre` phase table (loaded directly from `unison_v2_lean`),
 * - Pre-LN `CausalAttentionParts.normalize` + learnable `gamma = held 1`,
 * - Structural causal multi-head attention (`j <= t`, `1/8` shift, `M = ceil(s_max)`, `psi_F`),
 * - GPU-parallel `B`-tap Half-One re-entry scan + 2-act tied-weight `SelfModelDepth` SFT-GLU FFN closure,
 * - Exact global C^1 reverse-mode adjoint through every layer (including 2-act re-entry BPTT),
 * - Deterministic WHT + odd-orbit initialization (`UNISON-07`, zero PRNG),
 * - Zero-`sqrt`/zero-`eps` rational `L_1`-EMA (Option A cumulative mean + Half-One, Option B depth `k1/k2`)
 *   + exact `<G, -D>` adaptive strict-descent restart + `AIXLearning` 3-point uphill-vs-overshoot
 *   dyadic line search (`{unchanged, k*-1, k*, k*+1}`) with non-overlapping Q40 interval descent,
 * - Deterministic full-support cycle-guarded decoding (`UNISON-08`, zero top-k/top-p/temp/rep_penalty).
 */

static const uint32_t U2_B      = 24U;
static const uint64_t U2_UNIT   = (1ULL << 24U);
static const uint64_t U2_SIGN64 = (1ULL << 63U);
static const uint64_t U2_MAG64  = ((1ULL << 63U) - 1ULL);
static const uint64_t U2_MAGIC  = 0x554E49534F4E5632ULL; /* "UNISONV2" */

typedef struct {
    uint32_t d;
    uint32_t L;
    uint32_t H;
    uint32_t d_ffn;
    uint32_t T;
    uint32_t V;
    uint32_t score_shift;
    uint32_t logit_shift;
    uint32_t opt_mode; /* 0 = Option A (cum mean + Half-One), 1 = Option B (depth k1/k2), 2 = Polarity Descent (Dyadic Lion, Sec 16) */
    uint32_t k1;
    uint32_t k2;
    uint32_t step_policy; /* 0..7 + 8 = parsevalForwardO1Shift, 9 = muP readout, 10 = Complete muP, 11 = residualCompensatedParsevalShift */
    uint32_t arch_mode;   /* 0 = legacy sft_glu/unscaled; 1 = Fold-Sigmoid + Parseval; 2 = + Untied Bent-Walsh W_out */
    uint32_t ffn_acts;    /* 2 = 2-Act tied FFN (default), 1 = fast 1-Act Fold-GLU FFN */
    uint32_t zero_init_proj; /* 0 = WHT +/-1.0 init, 1 = absent-projection W_out/W_O/W_down init */
    uint32_t wd_off;      /* 0 = no decay, >0 = decoupled dyadic decay offset (lambda = 2^-wd_off on 2D matrices) */
    uint32_t doc_iso;     /* 0 = legacy unmasked window, 1 = Lean-proved [EOS]=260 DocIsolation */
    uint32_t no_reentry;  /* 0 = B-Tap Re-Entry ON, 1 = B-Tap Re-Entry OFF (direct Pre-LN FFN ablation) */
    uint32_t v21_flags;   /* bit0=rms_norm, bit1=fold_swiglu, bit2=uncrushed_res, bit3=fixed_gf (arch_mode=3 sets 15) */
} ModelCfg;

static void write_out(NSString *s) {
    [[NSFileHandle fileHandleWithStandardOutput] writeData:[s dataUsingEncoding:NSUTF8StringEncoding]];
}

static void write_err(NSString *s) {
    [[NSFileHandle fileHandleWithStandardError] writeData:[s dataUsingEncoding:NSUTF8StringEncoding]];
}

static uint64_t parse_u64(NSString *s) {
    NSUInteger n = [s length];
    uint64_t v = 0ULL;
    for (NSUInteger i = 0U; i < n; ++i) {
        unichar c = [s characterAtIndex:i];
        if (c >= 48U && c <= 57U) v = v * 10ULL + (uint64_t)(c - 48U);
    }
    return v;
}

static uint32_t parse_u32(NSString *s) { return (uint32_t)parse_u64(s); }

static uint32_t log2_pow2(uint32_t x) {
    uint32_t r = 0U;
    while (x > 1U) { x >>= 1U; r += 1U; }
    return r;
}

static uint32_t bit_floor_log2(uint32_t x) {
    uint32_t r = 0U;
    while (x >= 2U) { x >>= 1U; r += 1U; }
    return r;
}

static uint32_t bit_floor_log2_u64(uint64_t x) {
    uint32_t r = 0U;
    while (x >= 2ULL) { x >>= 1U; r += 1U; }
    return r;
}

static uint32_t bit_floor_log2_u128(__uint128_t x) {
    uint32_t r = 0U;
    while (x >= (__uint128_t)2U) { x >>= 1U; r += 1U; }
    return r;
}

static uint32_t half_depth_shift(uint32_t dim) {
    return (log2_pow2(dim) + 1U) / 2U;
}

static uint32_t qk_score_shift(uint32_t dh) {
    uint32_t h = half_depth_shift(dh);
    return (h > 1U) ? (h - 1U) : 1U;
}

static uint32_t residual_depth_shift(uint32_t L) {
    if (L == 0U) return 0U;
    uint32_t lg = bit_floor_log2(2U * L - 1U) + 1U;
    return (lg + 1U) / 2U;
}

/* Exact `UnisonV2.Core.Learning.initWhtWeight` (zero PRNG) */
static uint64_t init_wht_weight(uint32_t bits, uint32_t stride, uint32_t offset,
                                uint32_t scale_shift, uint32_t row, uint32_t col) {
    uint32_t mask = (1U << bits) - 1U;
    uint32_t pr = ((2U * stride + 1U) * row + offset) & mask;
    uint32_t pc = ((2U * stride + 3U) * col + offset + 1U) & mask;
    uint32_t x = pr & pc;
    uint32_t parity = 0U;
    for (uint32_t i = 0U; i < bits; ++i) {
        parity ^= (x & 1U);
        x >>= 1U;
    }
    uint64_t mag = (scale_shift <= U2_B) ? (1ULL << (U2_B - scale_shift)) : 1ULL;
    return (parity != 0U) ? (U2_SIGN64 | mag) : mag;
}

/* Exact `UnisonV2.Core.Learning.initBentWhtWeight` (zero PRNG, zero self-echo untied output head) */
static uint64_t init_bent_wht_weight(uint32_t bits, uint32_t stride, uint32_t offset,
                                     uint32_t scale_shift, uint32_t row, uint32_t col) {
    uint32_t mask = (1U << bits) - 1U;
    uint32_t pr = ((2U * stride + 1U) * row + offset) & mask;
    uint32_t pc = ((2U * stride + 3U) * col + offset + 1U) & mask;
    uint32_t x = (pr & pc) ^ ((col * (col + 1U)) >> 1U);
    uint32_t parity = 0U;
    for (uint32_t i = 0U; i < bits; ++i) {
        parity ^= (x & 1U);
        x >>= 1U;
    }
    uint64_t mag = (scale_shift <= U2_B) ? (1ULL << (U2_B - scale_shift)) : 1ULL;
    return (parity != 0U) ? (U2_SIGN64 | mag) : mag;
}

/* Exact decimal display of Q40 integer as `INT.FRAC6` (zero floats!) */
static NSString *q40_to_decimal6(uint64_t q40) {
    uint64_t whole = q40 >> 40U;
    uint64_t rem = q40 & ((1ULL << 40U) - 1ULL);
    /* frac6 = (rem * 1000000) >> 40 (exact integer arithmetic: rem < 2^40, rem*1e6 < 2^60!) */
    uint64_t frac6 = (rem * 1000000ULL) >> 40U;
    return [NSString stringWithFormat:@"%llu.%06llu", whole, frac6];
}

typedef struct {
    id<MTLDevice> dev;
    id<MTLCommandQueue> queue;
    id<MTLComputePipelineState> gemm_nt;
    id<MTLComputePipelineState> gemm_nn;
    id<MTLComputePipelineState> gemm_tn;
    id<MTLComputePipelineState> l1_norm_fwd;
    id<MTLComputePipelineState> l1_norm_bwd;
    id<MTLComputePipelineState> phase_rot;
    id<MTLComputePipelineState> attn_fwd;
    id<MTLComputePipelineState> attn_bwd_q;
    id<MTLComputePipelineState> attn_bwd_kv;
    id<MTLComputePipelineState> glu_fwd;
    id<MTLComputePipelineState> glu_bwd;
    id<MTLComputePipelineState> rms_norm_fwd;
    id<MTLComputePipelineState> rms_norm_bwd;
    id<MTLComputePipelineState> fold_glu_fwd;
    id<MTLComputePipelineState> fold_glu_bwd;
    id<MTLComputePipelineState> fold_swiglu_fwd;
    id<MTLComputePipelineState> fold_swiglu_bwd;
    id<MTLComputePipelineState> reentry_fwd;
    id<MTLComputePipelineState> reentry_bwd;
    id<MTLComputePipelineState> halfone_blend;
    id<MTLComputePipelineState> vec_add;
    id<MTLComputePipelineState> add_half;
    id<MTLComputePipelineState> loss_grad_tg;
    id<MTLComputePipelineState> embed_fwd;
    id<MTLComputePipelineState> embed_bwd_idx;
    id<MTLComputePipelineState> reduce_rows;
    id<MTLComputePipelineState> l1_ema_dir;
    id<MTLComputePipelineState> dot_align;
    id<MTLComputePipelineState> apply_step;
    id<MTLComputePipelineState> zero_u64;
    id<MTLComputePipelineState> copy_u64;
    id<MTLComputePipelineState> last_probs;
    /* Lean-proved PositiveU16 Midpoint-Offset Bilinear GEMM (`DyadicCarrier.lean`, 0 axioms) */
    id<MTLComputePipelineState> pos16_zero_meta;
    id<MTLComputePipelineState> pos16_max_bitlen;
    id<MTLComputePipelineState> pos16_pack_rows;
    id<MTLComputePipelineState> pos16_pack_rows_pr;
    id<MTLComputePipelineState> pos16_pack_trans;
    id<MTLComputePipelineState> pos16_rowsum;
    id<MTLComputePipelineState> pos16_gemm_nt;
    id<MTLComputePipelineState> pos16_gemm_splitk;
    id<MTLComputePipelineState> pos16_gemm_reduce;
    id<MTLComputePipelineState> pos16_pack_bthd;
    id<MTLComputePipelineState> pos16_attn_qk;
    id<MTLComputePipelineState> pos16_attn_softmax;
    id<MTLComputePipelineState> pos16_attn_pv;
    id<MTLComputePipelineState> pos16_attn_ds;
    id<MTLComputePipelineState> pos16_attn_pack_ds;
    id<MTLComputePipelineState> pos16_attn_bwd_dq;
    id<MTLComputePipelineState> pos16_attn_bwd_kv;
    id<MTLBuffer> pos_A;
    id<MTLBuffer> pos_B;
    id<MTLBuffer> pos_sumA;
    id<MTLBuffer> pos_sumB;
    id<MTLBuffer> pos_metaA;
    id<MTLBuffer> pos_metaB;
    id<MTLBuffer> pos_part;
    id<MTLBuffer> attn_Q_pos;
    id<MTLBuffer> attn_K_pos;
    id<MTLBuffer> attn_V_pos;
    id<MTLBuffer> attn_DO_pos;
    id<MTLBuffer> attn_DS_pos;
    id<MTLBuffer> attn_sumQ;
    id<MTLBuffer> attn_sumK;
    id<MTLBuffer> attn_metaQ;
    id<MTLBuffer> attn_metaK;
    id<MTLBuffer> attn_metaV;
    id<MTLBuffer> attn_metaDO;
    id<MTLBuffer> attn_metaDS;
    size_t pos_part_cap;
    uint32_t use_pos16;
    id<MTLBuffer> err_buf;
} MetalCtx;

static id<MTLComputePipelineState> build_pso(id<MTLDevice> dev, id<MTLLibrary> lib, NSString *name) {
    id<MTLFunction> fn = [lib newFunctionWithName:name];
    if (!fn) { write_err([NSString stringWithFormat:@"ERR: missing kernel %@\n", name]); exit(1U); }
    NSError *err = nil;
    id<MTLComputePipelineState> pso = [dev newComputePipelineStateWithFunction:fn error:&err];
    if (!pso) { write_err([NSString stringWithFormat:@"ERR: PSO %@: %@\n", name, err]); exit(1U); }
    return pso;
}

static void init_metal_ctx(MetalCtx *ctx, NSString *metalPath) {
    ctx->dev = MTLCreateSystemDefaultDevice();
    if (!ctx->dev) { write_err(@"ERR: no Metal GPU\n"); exit(1U); }
    NSError *err = nil;
    NSString *src = [NSString stringWithContentsOfFile:metalPath encoding:NSUTF8StringEncoding error:&err];
    if (!src) { write_err([NSString stringWithFormat:@"ERR: read %@: %@\n", metalPath, err]); exit(1U); }
    id<MTLLibrary> lib = [ctx->dev newLibraryWithSource:src options:nil error:&err];
    if (!lib) { write_err([NSString stringWithFormat:@"ERR: Metal compile: %@\n", err]); exit(1U); }
    ctx->queue         = [ctx->dev newCommandQueue];
    ctx->gemm_nt       = build_pso(ctx->dev, lib, @"prod_gemm_nt_tiled");
    ctx->gemm_nn       = build_pso(ctx->dev, lib, @"prod_gemm_nn_tiled");
    ctx->gemm_tn       = build_pso(ctx->dev, lib, @"prod_gemm_tn_tiled");
    ctx->l1_norm_fwd   = build_pso(ctx->dev, lib, @"prod_l1_norm_fwd");
    ctx->l1_norm_bwd   = build_pso(ctx->dev, lib, @"prod_l1_norm_bwd");
    ctx->phase_rot     = build_pso(ctx->dev, lib, @"prod_phase_rot");
    ctx->attn_fwd      = build_pso(ctx->dev, lib, @"prod_causal_attn_fwd");
    ctx->attn_bwd_q    = build_pso(ctx->dev, lib, @"prod_causal_attn_bwd_q");
    ctx->attn_bwd_kv   = build_pso(ctx->dev, lib, @"prod_causal_attn_bwd_kv");
    ctx->glu_fwd       = build_pso(ctx->dev, lib, @"prod_sft_glu_fwd");
    ctx->glu_bwd       = build_pso(ctx->dev, lib, @"prod_sft_glu_bwd");
    ctx->rms_norm_fwd    = build_pso(ctx->dev, lib, @"prod_rms_norm_fwd");
    ctx->rms_norm_bwd    = build_pso(ctx->dev, lib, @"prod_rms_norm_bwd");
    ctx->fold_glu_fwd    = build_pso(ctx->dev, lib, @"prod_fold_glu_fwd");
    ctx->fold_glu_bwd    = build_pso(ctx->dev, lib, @"prod_fold_glu_bwd");
    ctx->fold_swiglu_fwd = build_pso(ctx->dev, lib, @"prod_fold_swiglu_fwd");
    ctx->fold_swiglu_bwd = build_pso(ctx->dev, lib, @"prod_fold_swiglu_bwd");
    ctx->reentry_fwd   = build_pso(ctx->dev, lib, @"prod_reentry_btap_fwd");
    ctx->reentry_bwd   = build_pso(ctx->dev, lib, @"prod_reentry_btap_bwd");
    ctx->halfone_blend = build_pso(ctx->dev, lib, @"prod_halfone_blend");
    ctx->vec_add       = build_pso(ctx->dev, lib, @"prod_vec_add");
    ctx->add_half      = build_pso(ctx->dev, lib, @"prod_add_half");
    ctx->loss_grad_tg  = build_pso(ctx->dev, lib, @"prod_loss_and_logit_grad_tg");
    ctx->embed_fwd     = build_pso(ctx->dev, lib, @"prod_embed_fwd");
    ctx->embed_bwd_idx = build_pso(ctx->dev, lib, @"prod_embed_bwd_indexed");
    ctx->reduce_rows   = build_pso(ctx->dev, lib, @"prod_reduce_rows");
    ctx->l1_ema_dir    = build_pso(ctx->dev, lib, @"prod_l1_ema_dir");
    ctx->dot_align     = build_pso(ctx->dev, lib, @"prod_dot_align");
    ctx->apply_step    = build_pso(ctx->dev, lib, @"prod_apply_dyadic_step");
    ctx->zero_u64      = build_pso(ctx->dev, lib, @"prod_zero_u64");
    ctx->copy_u64      = build_pso(ctx->dev, lib, @"prod_copy_u64");
    ctx->last_probs    = build_pso(ctx->dev, lib, @"prod_last_token_probs");
    ctx->pos16_zero_meta   = build_pso(ctx->dev, lib, @"prod_pos16_zero_meta");
    ctx->pos16_max_bitlen   = build_pso(ctx->dev, lib, @"prod_pos16_max_bitlen");
    ctx->pos16_pack_rows    = build_pso(ctx->dev, lib, @"prod_pos16_pack_rows");
    ctx->pos16_pack_rows_pr = build_pso(ctx->dev, lib, @"prod_pos16_pack_rows_perrow");
    ctx->pos16_pack_trans   = build_pso(ctx->dev, lib, @"prod_pos16_pack_trans");
    ctx->pos16_rowsum      = build_pso(ctx->dev, lib, @"prod_pos16_rowsum");
    ctx->pos16_gemm_nt     = build_pso(ctx->dev, lib, @"prod_gemm_nt_pos16");
    ctx->pos16_gemm_splitk = build_pso(ctx->dev, lib, @"prod_gemm_nt_pos16_splitk");
    ctx->pos16_gemm_reduce = build_pso(ctx->dev, lib, @"prod_gemm_pos16_reduce");
    ctx->pos16_pack_bthd    = build_pso(ctx->dev, lib, @"prod_pos16_pack_bthd");
    ctx->pos16_attn_qk      = build_pso(ctx->dev, lib, @"prod_attn_qk_pos16");
    ctx->pos16_attn_softmax = build_pso(ctx->dev, lib, @"prod_attn_softmax_pos16");
    ctx->pos16_attn_pv      = build_pso(ctx->dev, lib, @"prod_attn_pv_pos16");
    ctx->pos16_attn_ds      = build_pso(ctx->dev, lib, @"prod_attn_ds_pos16");
    ctx->pos16_attn_pack_ds = build_pso(ctx->dev, lib, @"prod_attn_pack_ds_pos16");
    ctx->pos16_attn_bwd_dq  = build_pso(ctx->dev, lib, @"prod_attn_bwd_dq_pos16");
    ctx->pos16_attn_bwd_kv  = build_pso(ctx->dev, lib, @"prod_attn_bwd_kv_pos16");
    ctx->pos_A = nil; ctx->pos_B = nil; ctx->pos_sumA = nil; ctx->pos_sumB = nil;
    ctx->pos_metaA = nil; ctx->pos_metaB = nil; ctx->pos_part = nil;
    ctx->attn_Q_pos = nil; ctx->attn_K_pos = nil; ctx->attn_V_pos = nil;
    ctx->attn_DO_pos = nil; ctx->attn_DS_pos = nil;
    ctx->attn_sumQ = nil; ctx->attn_sumK = nil;
    ctx->attn_metaQ = nil; ctx->attn_metaK = nil; ctx->attn_metaV = nil;
    ctx->attn_metaDO = nil; ctx->attn_metaDS = nil;
    ctx->pos_part_cap = 0U; ctx->use_pos16 = 0U;
    ctx->err_buf       = [ctx->dev newBufferWithLength:sizeof(uint32_t) options:MTLResourceStorageModeShared];
    *(uint32_t *)[ctx->err_buf contents] = 0U;
}

static id<MTLBuffer> alloc_u64(id<MTLDevice> dev, size_t count) {
    id<MTLBuffer> b = [dev newBufferWithLength:count * sizeof(uint64_t) options:MTLResourceStorageModeShared];
    memset([b contents], 0, count * sizeof(uint64_t));
    return b;
}

static id<MTLBuffer> alloc_u32(id<MTLDevice> dev, size_t count) {
    id<MTLBuffer> b = [dev newBufferWithLength:count * sizeof(uint32_t) options:MTLResourceStorageModeShared];
    memset([b contents], 0, count * sizeof(uint32_t));
    return b;
}

/* Flat parameter layout in one contiguous `uint64_t` buffer (`W`, `W_cand`, `G`, `M`, `S`, `D`) */
typedef struct {
    size_t off_E;      /* [V, d] input embedding */
    size_t off_Wout;   /* [V, d] output head (= off_E if arch_mode < 2; untied separate buffer if arch_mode >= 2) */
    size_t off_gf;     /* [d] final norm gamma */
    size_t layer_base[32];
    size_t layer_stride;
    size_t loff_g1;    /* [d] */
    size_t loff_wq;    /* [d, d] */
    size_t loff_wk;    /* [d, d] */
    size_t loff_wv;    /* [d, d] */
    size_t loff_wo;    /* [d, d] */
    size_t loff_g2;    /* [d] */
    size_t loff_wg;    /* [d_ffn, d] */
    size_t loff_wu;    /* [d_ffn, d] */
    size_t loff_wd;    /* [d, d_ffn] */
    size_t total_params;
} ParamLayout;

static void compute_layout(ModelCfg cfg, ParamLayout *pl) {
    size_t d = cfg.d;
    size_t df = cfg.d_ffn;
    size_t off = 0U;
    pl->off_E = off; off += (size_t)cfg.V * d;
    pl->off_gf = off; off += d;

    size_t l = 0U;
    pl->loff_g1 = l; l += d;
    pl->loff_wq = l; l += d * d;
    pl->loff_wk = l; l += d * d;
    pl->loff_wv = l; l += d * d;
    pl->loff_wo = l; l += d * d;
    pl->loff_g2 = l; l += d;
    pl->loff_wg = l; l += df * d;
    pl->loff_wu = l; l += df * d;
    pl->loff_wd = l; l += d * df;
    pl->layer_stride = l;

    for (uint32_t i = 0U; i < cfg.L; ++i) {
        pl->layer_base[i] = off;
        off += l;
    }
    if (cfg.arch_mode >= 2U) {
        pl->off_Wout = off;
        off += (size_t)cfg.V * d;
    } else {
        pl->off_Wout = pl->off_E;
    }
    pl->total_params = off;
}

static void init_model_weights(ModelCfg cfg, const ParamLayout *pl, uint64_t *W) {
    uint32_t d = cfg.d;
    uint32_t df = cfg.d_ffn;
    uint32_t bits_d = log2_pow2(d);
    uint32_t bits_df = log2_pow2(df);
    uint32_t bits_v = bit_floor_log2(cfg.V > 1U ? (cfg.V - 1U) : 1U) + 1U;
    uint32_t bits_e = (bits_v > bits_d) ? bits_v : bits_d;
    uint32_t sh_d = (cfg.arch_mode >= 1U) ? 0U : half_depth_shift(d);
    uint32_t sh_df = (cfg.arch_mode >= 1U) ? 0U : half_depth_shift(df);
    uint32_t sh_res = (cfg.arch_mode >= 1U) ? 0U : residual_depth_shift(cfg.L);

    /* Input embeddings E at O(1) scale (`scale_shift = 0`, normalized by Layer-0 Pre-LN) */
    for (uint32_t v = 0U; v < cfg.V; ++v) {
        for (uint32_t c = 0U; c < d; ++c) {
            W[pl->off_E + (size_t)v * d + c] = init_wht_weight(bits_e, 1U, 3U, 0U, v, c);
        }
    }
    /* Untied Bent-Walsh Output Head W_out (arch_mode >= 2): zero tied self-echo!
     * With `zero_init_proj != 0`, initialized to canonical SFT `DyadicPart.absent` (`0ULL`, Learning.lean Sec. 15). */
    if (cfg.arch_mode >= 2U) {
        for (uint32_t v = 0U; v < cfg.V; ++v) {
            for (uint32_t c = 0U; c < d; ++c) {
                W[pl->off_Wout + (size_t)v * d + c] = (cfg.zero_init_proj != 0U) ? 0ULL : init_bent_wht_weight(bits_e, 13U, 29U, 0U, v, c);
            }
        }
    }
    /* Final norm gamma = held 1 */
    for (uint32_t c = 0U; c < d; ++c) W[pl->off_gf + c] = U2_UNIT;

    for (uint32_t lyr = 0U; lyr < cfg.L; ++lyr) {
        size_t lb = pl->layer_base[lyr];
        uint32_t base_s = 5U + lyr * 11U;
        for (uint32_t c = 0U; c < d; ++c) {
            W[lb + pl->loff_g1 + c] = U2_UNIT;
            W[lb + pl->loff_g2 + c] = U2_UNIT;
        }
        for (uint32_t r = 0U; r < d; ++r) {
            for (uint32_t c = 0U; c < d; ++c) {
                W[lb + pl->loff_wq + (size_t)r * d + c] = init_wht_weight(bits_d, base_s + 0U, lyr + 1U, sh_d, r, c);
                W[lb + pl->loff_wk + (size_t)r * d + c] = init_wht_weight(bits_d, base_s + 2U, lyr + 3U, sh_d, r, c);
                W[lb + pl->loff_wv + (size_t)r * d + c] = init_wht_weight(bits_d, base_s + 4U, lyr + 5U, sh_d, r, c);
                W[lb + pl->loff_wo + (size_t)r * d + c] = (cfg.zero_init_proj != 0U) ? 0ULL : init_wht_weight(bits_d, base_s + 6U, lyr + 7U, sh_d + sh_res, r, c);
            }
        }
        for (uint32_t r = 0U; r < df; ++r) {
            for (uint32_t c = 0U; c < d; ++c) {
                W[lb + pl->loff_wg + (size_t)r * d + c] = init_wht_weight(bits_df, base_s + 8U, lyr + 11U, sh_d, r, c);
                W[lb + pl->loff_wu + (size_t)r * d + c] = init_wht_weight(bits_df, base_s + 10U, lyr + 13U, sh_d, r, c);
            }
        }
        for (uint32_t r = 0U; r < d; ++r) {
            for (uint32_t c = 0U; c < df; ++c) {
                W[lb + pl->loff_wd + (size_t)r * df + c] = (cfg.zero_init_proj != 0U) ? 0ULL : init_wht_weight(bits_df, base_s + 12U, lyr + 17U, sh_df + sh_res, r, c);
            }
        }
    }
}

/* Load exact Lean-generated rational-pi `phase-table` directly from `unison_v2_lean` */
static id<MTLBuffer> load_lean_phase_table(id<MTLDevice> dev, NSString *leanBin, uint32_t T, uint32_t dh) {
    uint32_t m = log2_pow2(T);
    uint32_t P = dh >> 1U;
    NSTask *task = [[NSTask alloc] init];
    task.executableURL = [NSURL fileURLWithPath:leanBin];
    task.arguments = @[
        @"phase-table",
        [NSString stringWithFormat:@"%u", m],
        [NSString stringWithFormat:@"%u", P],
        @"24", @"63"
    ];
    NSPipe *pipe = [NSPipe pipe];
    task.standardOutput = pipe;
    NSError *err = nil;
    if (![task launchAndReturnError:&err]) {
        write_err([NSString stringWithFormat:@"ERR: launch unison_v2_lean phase-table failed: %@\n", err]);
        exit(1U);
    }
    NSData *data = [[pipe fileHandleForReading] readDataToEndOfFile];
    [task waitUntilExit];
    if ([task terminationStatus] != 0) {
        write_err(@"ERR: unison_v2_lean phase-table returned nonzero\n");
        exit(1U);
    }
    id<MTLBuffer> buf = alloc_u64(dev, (size_t)T * (size_t)P * 2U);
    uint64_t *dst = (uint64_t *)[buf contents];
    NSString *text = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    NSArray<NSString *> *lines = [text componentsSeparatedByString:@"\n"];
    size_t idx = 0U;
    for (NSString *ln in lines) {
        NSString *tr = [ln stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if ([tr length] == 0U) continue;
        NSArray<NSString *> *toks = [tr componentsSeparatedByString:@" "];
        for (NSString *t in toks) {
            if ([t length] > 0U && idx < (size_t)T * (size_t)P * 2U) {
                dst[idx++] = parse_u64(t);
            }
        }
    }
    if (idx != (size_t)T * (size_t)P * 2U) {
        write_err([NSString stringWithFormat:@"ERR: phase-table size mismatch %zu != %zu\n", idx, (size_t)T * (size_t)P * 2U]);
        exit(1U);
    }
    return buf;
}

/* Per-layer saved activation buffers for exact global C^1 backward pass */
typedef struct {
    id<MTLBuffer> x_in;       /* [N, d] */
    id<MTLBuffer> n1;         /* [N, d] */
    id<MTLBuffer> n1_raw;     /* [N, d] */
    id<MTLBuffer> n1_sabs;    /* [N] */
    id<MTLBuffer> Q_pre;      /* [N, d] pre-QK-norm */
    id<MTLBuffer> K_pre;      /* [N, d] pre-QK-norm */
    id<MTLBuffer> Q_raw;      /* [N, d] */
    id<MTLBuffer> K_raw;      /* [N, d] */
    id<MTLBuffer> Q_sabs;     /* [N * H] */
    id<MTLBuffer> K_sabs;     /* [N * H] */
    id<MTLBuffer> Q;          /* [N, d] post-QK-norm + phase */
    id<MTLBuffer> K;          /* [N, d] post-QK-norm + phase */
    id<MTLBuffer> V;          /* [N, d] */
    id<MTLBuffer> P_attn;     /* [B_seq, H, T, T] */
    id<MTLBuffer> P_u16;      /* [B_seq, H, T, T] 15-bit packed P when use_pos16 != 0 */
    id<MTLBuffer> R_attn;     /* [B_seq, H, T, T] */
    id<MTLBuffer> attn_O;     /* [N, d] */
    id<MTLBuffer> x_mid;      /* [N, d] */
    id<MTLBuffer> H_prev;     /* [N, d] */
    /* Act 1 of SelfModelDepth 2-act FFN */
    id<MTLBuffer> f1_in;      /* [N, d] = halfOneBlend(x_mid, H_prev) */
    id<MTLBuffer> f1_n2;      /* [N, d] */
    id<MTLBuffer> f1_n2_raw;  /* [N, d] */
    id<MTLBuffer> f1_n2_sabs; /* [N] */
    id<MTLBuffer> f1_gate;    /* [N, d_ffn] */
    id<MTLBuffer> f1_up;      /* [N, d_ffn] */
    id<MTLBuffer> f1_glu;     /* [N, d_ffn] */
    id<MTLBuffer> z1;         /* [N, d] */
    /* Act 2 of SelfModelDepth 2-act FFN (tied weights!) */
    id<MTLBuffer> m2;         /* [N, d] = halfOneBlend(x_mid, z1) */
    id<MTLBuffer> f2_in;      /* [N, d] = halfOneBlend(m2, H_prev) */
    id<MTLBuffer> f2_n2;      /* [N, d] */
    id<MTLBuffer> f2_n2_raw;  /* [N, d] */
    id<MTLBuffer> f2_n2_sabs; /* [N] */
    id<MTLBuffer> f2_gate;    /* [N, d_ffn] */
    id<MTLBuffer> f2_up;      /* [N, d_ffn] */
    id<MTLBuffer> f2_glu;     /* [N, d_ffn] */
    id<MTLBuffer> z2_raw;     /* [N, d] */
    id<MTLBuffer> z2;         /* [N, d] = halfOneBlend(z1, z2_raw) */
} LayerActs;

typedef struct {
    ModelCfg cfg;
    ParamLayout pl;
    uint32_t B_seq;
    uint32_t N_tok;
    id<MTLBuffer> phase_lut;
    id<MTLBuffer> W;
    id<MTLBuffer> W_cand;
    id<MTLBuffer> G;
    id<MTLBuffer> M_opt;
    id<MTLBuffer> S_opt;
    id<MTLBuffer> D_opt;
    id<MTLBuffer> param_shifts; /* [total_params] exact proved `fanInStepShift` (UNISON-07) */
    id<MTLBuffer> tokens_buf;
    id<MTLBuffer> targets_buf;
    id<MTLBuffer> doc_start;
    id<MTLBuffer> occ_start;
    id<MTLBuffer> occ_pos;
    LayerActs acts[32];
    id<MTLBuffer> x_final;
    id<MTLBuffer> nf_out;
    id<MTLBuffer> nf_raw;
    id<MTLBuffer> nf_sabs;
    id<MTLBuffer> logits;
    id<MTLBuffer> dlogits;
    id<MTLBuffer> loss_lo;
    id<MTLBuffer> loss_hi;
    /* Scratch buffers for backward */
    id<MTLBuffer> dx;
    id<MTLBuffer> dx_mid;
    id<MTLBuffer> dz1;
    id<MTLBuffer> dz2_raw;
    id<MTLBuffer> dm2;
    id<MTLBuffer> dH;
    id<MTLBuffer> df_in;
    id<MTLBuffer> dn_tmp;
    id<MTLBuffer> dg_row;
    id<MTLBuffer> df_glu;
    id<MTLBuffer> df_gate;
    id<MTLBuffer> df_up;
    id<MTLBuffer> dQ;
    id<MTLBuffer> dK;
    id<MTLBuffer> dQ_pre;
    id<MTLBuffer> dK_pre;
    id<MTLBuffer> ones_dh; /* [dh] constant held 1 for zero-parameter QK-Norm */
    id<MTLBuffer> ones_d;  /* [d]  constant held 1 for unit-fixed Final RMSNorm (v21_flags & 8) */
    id<MTLBuffer> dV;
    id<MTLBuffer> dO;
    id<MTLBuffer> dS_attn;
    id<MTLBuffer> align_blocks;
    id<MTLBuffer> probs_last;
} ModelBuffers;

static void alloc_model_buffers(MetalCtx *ctx, ModelCfg cfg, uint32_t B_seq, NSString *leanBin, ModelBuffers *mb) {
    mb->cfg = cfg;
    compute_layout(cfg, &mb->pl);
    mb->B_seq = B_seq;
    mb->N_tok = B_seq * cfg.T;
    size_t N = mb->N_tok;
    size_t d = cfg.d;
    size_t df = cfg.d_ffn;
    size_t P = mb->pl.total_params;

    mb->phase_lut = load_lean_phase_table(ctx->dev, leanBin, cfg.T, cfg.d / cfg.H);
    mb->W      = alloc_u64(ctx->dev, P);
    mb->W_cand = alloc_u64(ctx->dev, P);
    mb->G      = alloc_u64(ctx->dev, P);
    mb->M_opt  = alloc_u64(ctx->dev, P);
    mb->S_opt  = alloc_u64(ctx->dev, P);
    mb->D_opt  = alloc_u64(ctx->dev, P);
    mb->param_shifts = alloc_u32(ctx->dev, P);
    init_model_weights(cfg, &mb->pl, (uint64_t *)[mb->W contents]);
    /* Populate formally proved per-tensor step shifts (`Learning.lean`):
     *   0 = parsevalStepShift, 1 = fanInStepShift, 2 = unifiedL1StepShift,
     *   3 = uniform UNISON-07 L1-EMA (0 shift), 4 = depthBalancedParsevalShift,
     *   5 = logitCoherentDepthParsevalShift, 6 = empiricalFisherParsevalShift,
     *   7 = empiricalFisherTraceShift */
    {
        uint32_t *ps = (uint32_t *)[mb->param_shifts contents];
        uint32_t sh_d  = half_depth_shift(cfg.d);
        uint32_t sh_df = half_depth_shift(cfg.d_ffn);
        uint32_t lg_d  = log2_pow2(cfg.d);
        uint32_t lg_df = log2_pow2(cfg.d_ffn);
        uint32_t sh_r  = residual_depth_shift(cfg.L);
        uint32_t s_E    = (cfg.step_policy == 10U) ? sh_r : ((cfg.step_policy == 1U || cfg.step_policy == 5U || cfg.step_policy == 8U || cfg.step_policy == 9U) ? sh_d : 0U);
        uint32_t s_Wout = (cfg.step_policy == 9U || cfg.step_policy == 10U) ? lg_d : s_E;
        uint32_t s_gf   = (cfg.step_policy == 5U || cfg.step_policy == 8U || cfg.step_policy == 9U) ? sh_d : 0U;
        uint32_t s_g    = (cfg.step_policy == 4U) ? sh_r : ((cfg.step_policy == 5U || cfg.step_policy == 8U || cfg.step_policy == 9U) ? (sh_d + sh_r) : 0U);
        uint32_t s_lin = sh_d;
        uint32_t s_wo  = sh_d + sh_r;
        uint32_t s_wd  = sh_df + sh_r;
        if (cfg.step_policy == 1U || cfg.step_policy == 2U || cfg.step_policy == 6U || cfg.step_policy == 7U) {
            s_lin = lg_d;
            s_wo  = lg_d + sh_r;
            s_wd  = lg_df + sh_r;
        } else if (cfg.step_policy == 3U) {
            s_lin = 0U; s_wo = 0U; s_wd = 0U;
        } else if (cfg.step_policy == 4U || cfg.step_policy == 5U) {
            s_lin = sh_d + sh_r;
            s_wo  = sh_d + 2U * sh_r;
            s_wd  = sh_df + 2U * sh_r;
        } else if (cfg.step_policy == 8U || cfg.step_policy == 9U || cfg.step_policy == 10U) {
            /* Proved `parsevalForwardO1Shift` (8) + `mupReadoutStepShift` (9) + `mupUnitFanInStepShift` (10: Complete muP). */
            s_lin = sh_d;
            s_wo  = sh_d;
            s_wd  = sh_df;
        } else if (cfg.step_policy == 11U) {
            /* Proved `residualCompensatedParsevalShift` (Learning.lean Section 16, zero free parameters):
             * 1D norm gains (`g1, g2, gf`, fan_in = 1): shift 0;
             * Embeddings / Untied Head / Standard linear projections (`E, W_out, WQ, WK, WV, Wg, Wu`): sh_d;
             * Forward-residual-damped projections (`W_O, W_down`): `sh_fanIn - sh_r`, canceling `2^(-sh_r)` identically! */
            s_E    = sh_d;
            s_Wout = sh_d;
            s_gf   = 0U;
            s_g    = 0U;
            s_lin  = sh_d;
            s_wo   = (sh_d > sh_r) ? (sh_d - sh_r) : 0U;
            s_wd   = (sh_df > sh_r) ? (sh_df - sh_r) : 0U;
        } else if (cfg.step_policy == 12U) {
            /* Proved `residualBoundaryDampedParsevalShift` (Learning.lean Section 18, zero axioms, zero free params):
             * Residual-stream boundaries (`E, W_out, W_O, W_down, g1, g2, gf`): `sh_fanIn + sh_r` (16x less Q2 at L=12);
             * Interior attention-routing & SwiGLU projections (`WQ, WK, WV, Wg, Wu`): full Parseval `sh_d`. */
            s_E    = sh_d + sh_r;
            s_Wout = sh_d + sh_r;
            s_gf   = sh_d + sh_r;
            s_g    = sh_d + sh_r;
            s_lin  = sh_d;
            s_wo   = sh_d + sh_r;
            s_wd   = sh_df + sh_r;
        }
        uint32_t wd_bit = 0x80000000U;
        for (size_t i = 0U; i < (size_t)cfg.V * d; ++i) ps[mb->pl.off_E + i] = s_E | wd_bit;
        if (cfg.arch_mode >= 2U) {
            for (size_t i = 0U; i < (size_t)cfg.V * d; ++i) ps[mb->pl.off_Wout + i] = s_Wout | wd_bit;
        }
        for (size_t i = 0U; i < d; ++i) ps[mb->pl.off_gf + i] = s_gf;
        for (uint32_t lyr = 0U; lyr < cfg.L; ++lyr) {
            size_t lb = mb->pl.layer_base[lyr];
            for (size_t i = 0U; i < d; ++i) {
                ps[lb + mb->pl.loff_g1 + i] = s_g;
                ps[lb + mb->pl.loff_g2 + i] = s_g;
            }
            for (size_t i = 0U; i < d * d; ++i) {
                ps[lb + mb->pl.loff_wq + i] = s_lin | wd_bit;
                ps[lb + mb->pl.loff_wk + i] = s_lin | wd_bit;
                ps[lb + mb->pl.loff_wv + i] = s_lin | wd_bit;
                ps[lb + mb->pl.loff_wo + i] = s_wo | wd_bit;
            }
            for (size_t i = 0U; i < df * d; ++i) {
                ps[lb + mb->pl.loff_wg + i] = s_lin | wd_bit;
                ps[lb + mb->pl.loff_wu + i] = s_lin | wd_bit;
            }
            for (size_t i = 0U; i < d * df; ++i) {
                ps[lb + mb->pl.loff_wd + i] = s_wd | wd_bit;
            }
        }
    }

    mb->tokens_buf  = alloc_u32(ctx->dev, N);
    mb->targets_buf = alloc_u32(ctx->dev, N);
    mb->doc_start   = alloc_u32(ctx->dev, N);
    mb->occ_start   = alloc_u32(ctx->dev, (size_t)cfg.V + 1U);
    mb->occ_pos     = alloc_u32(ctx->dev, N);

    for (uint32_t l = 0U; l < cfg.L; ++l) {
        LayerActs *a = &mb->acts[l];
        a->x_in       = alloc_u64(ctx->dev, N * d);
        a->n1         = alloc_u64(ctx->dev, N * d);
        a->n1_raw     = alloc_u64(ctx->dev, N * d);
        a->n1_sabs    = alloc_u64(ctx->dev, N);
        a->Q_pre      = alloc_u64(ctx->dev, N * d);
        a->K_pre      = alloc_u64(ctx->dev, N * d);
        a->Q_raw      = alloc_u64(ctx->dev, N * d);
        a->K_raw      = alloc_u64(ctx->dev, N * d);
        a->Q_sabs     = alloc_u64(ctx->dev, N * cfg.H);
        a->K_sabs     = alloc_u64(ctx->dev, N * cfg.H);
        a->Q          = alloc_u64(ctx->dev, N * d);
        a->K          = alloc_u64(ctx->dev, N * d);
        a->V          = alloc_u64(ctx->dev, N * d);
        a->P_attn     = alloc_u64(ctx->dev, (size_t)B_seq * cfg.H * cfg.T * cfg.T);
        a->P_u16      = (ctx->use_pos16 != 0U)
                      ? [ctx->dev newBufferWithLength:(size_t)B_seq * cfg.H * cfg.T * cfg.T * sizeof(uint16_t) options:MTLResourceStorageModeShared]
                      : nil;
        a->R_attn     = alloc_u64(ctx->dev, (size_t)B_seq * cfg.H * cfg.T * cfg.T);
        a->attn_O     = alloc_u64(ctx->dev, N * d);
        a->x_mid      = alloc_u64(ctx->dev, N * d);
        a->H_prev     = alloc_u64(ctx->dev, N * d);
        a->f1_in      = alloc_u64(ctx->dev, N * d);
        a->f1_n2      = alloc_u64(ctx->dev, N * d);
        a->f1_n2_raw  = alloc_u64(ctx->dev, N * d);
        a->f1_n2_sabs = alloc_u64(ctx->dev, N);
        a->f1_gate    = alloc_u64(ctx->dev, N * df);
        a->f1_up      = alloc_u64(ctx->dev, N * df);
        a->f1_glu     = alloc_u64(ctx->dev, N * df);
        a->z1         = alloc_u64(ctx->dev, N * d);
        if (cfg.ffn_acts != 1U) {
            a->m2         = alloc_u64(ctx->dev, N * d);
            a->f2_in      = alloc_u64(ctx->dev, N * d);
            a->f2_n2      = alloc_u64(ctx->dev, N * d);
            a->f2_n2_raw  = alloc_u64(ctx->dev, N * d);
            a->f2_n2_sabs = alloc_u64(ctx->dev, N);
            a->f2_gate    = alloc_u64(ctx->dev, N * df);
            a->f2_up      = alloc_u64(ctx->dev, N * df);
            a->f2_glu     = alloc_u64(ctx->dev, N * df);
            a->z2_raw     = alloc_u64(ctx->dev, N * d);
            a->z2         = alloc_u64(ctx->dev, N * d);
        } else {
            a->m2 = nil; a->f2_in = nil; a->f2_n2 = nil; a->f2_n2_raw = nil; a->f2_n2_sabs = nil;
            a->f2_gate = nil; a->f2_up = nil; a->f2_glu = nil; a->z2_raw = nil; a->z2 = nil;
        }
    }

    mb->x_final      = alloc_u64(ctx->dev, N * d);
    mb->nf_out       = alloc_u64(ctx->dev, N * d);
    mb->nf_raw       = alloc_u64(ctx->dev, N * d);
    mb->nf_sabs      = alloc_u64(ctx->dev, N);
    mb->logits       = alloc_u64(ctx->dev, N * cfg.V);
    mb->dlogits      = alloc_u64(ctx->dev, N * cfg.V);
    mb->loss_lo      = alloc_u64(ctx->dev, N);
    mb->loss_hi      = alloc_u64(ctx->dev, N);
    mb->dx           = alloc_u64(ctx->dev, N * d);
    mb->dx_mid       = alloc_u64(ctx->dev, N * d);
    mb->dz1          = alloc_u64(ctx->dev, N * d);
    mb->dz2_raw      = alloc_u64(ctx->dev, N * d);
    mb->dm2          = alloc_u64(ctx->dev, N * d);
    mb->dH           = alloc_u64(ctx->dev, N * d);
    mb->df_in        = alloc_u64(ctx->dev, N * d);
    mb->dn_tmp       = alloc_u64(ctx->dev, N * d);
    mb->dg_row       = alloc_u64(ctx->dev, N * d);
    mb->df_glu       = alloc_u64(ctx->dev, N * df);
    mb->df_gate      = alloc_u64(ctx->dev, N * df);
    mb->df_up        = alloc_u64(ctx->dev, N * df);
    mb->dQ           = alloc_u64(ctx->dev, N * d);
    mb->dK           = alloc_u64(ctx->dev, N * d);
    mb->dQ_pre       = alloc_u64(ctx->dev, N * d);
    mb->dK_pre       = alloc_u64(ctx->dev, N * d);
    mb->ones_dh      = alloc_u64(ctx->dev, cfg.d / cfg.H);
    {
        uint64_t *o = (uint64_t *)[mb->ones_dh contents];
        for (uint32_t c = 0U; c < cfg.d / cfg.H; ++c) o[c] = U2_UNIT;
    }
    mb->ones_d       = alloc_u64(ctx->dev, cfg.d);
    {
        uint64_t *od = (uint64_t *)[mb->ones_d contents];
        for (uint32_t c = 0U; c < cfg.d; ++c) od[c] = U2_UNIT;
    }
    mb->dV           = alloc_u64(ctx->dev, N * d);
    mb->dO           = alloc_u64(ctx->dev, N * d);
    mb->dS_attn      = alloc_u64(ctx->dev, (size_t)B_seq * cfg.H * cfg.T * cfg.T);
    mb->align_blocks = alloc_u64(ctx->dev, 256U * 4U);
    mb->probs_last   = alloc_u64(ctx->dev, cfg.V);
    if (ctx->use_pos16 != 0U) {
        size_t max_w = (cfg.d_ffn > cfg.V) ? cfg.d_ffn : cfg.V;
        if (cfg.d > max_w) max_w = cfg.d;
        size_t max_r = (N > max_w) ? N : max_w;
        size_t n_pad = (N + 31U) & ~(size_t)31U;
        size_t w_pad = (max_w + 31U) & ~(size_t)31U;
        size_t a_elems = n_pad * w_pad;
        size_t b_elems = (max_w > cfg.d ? max_w : cfg.d) * ((n_pad > w_pad) ? n_pad : w_pad);
        if (a_elems < b_elems) a_elems = b_elems;
        ctx->pos_A     = [ctx->dev newBufferWithLength:a_elems * sizeof(uint16_t) options:MTLResourceStorageModeShared];
        ctx->pos_B     = [ctx->dev newBufferWithLength:a_elems * sizeof(uint16_t) options:MTLResourceStorageModeShared];
        size_t meta_r = (max_r < 4U) ? 4U : max_r;
        ctx->pos_sumA  = alloc_u32(ctx->dev, max_r);
        ctx->pos_sumB  = alloc_u32(ctx->dev, max_r);
        ctx->pos_metaA = alloc_u32(ctx->dev, meta_r);
        ctx->pos_metaB = alloc_u32(ctx->dev, meta_r);
        size_t mat_max = (size_t)cfg.d_ffn * (size_t)cfg.d;
        if ((size_t)cfg.V * (size_t)cfg.d > mat_max) mat_max = (size_t)cfg.V * (size_t)cfg.d;
        ctx->pos_part_cap = 8U * mat_max;
        ctx->pos_part  = alloc_u64(ctx->dev, ctx->pos_part_cap);
        size_t attn_vec_bytes = N * d * sizeof(uint16_t);
        size_t attn_mat_bytes = (size_t)B_seq * cfg.H * cfg.T * cfg.T * sizeof(uint16_t);
        size_t attn_rows = (size_t)B_seq * cfg.H * cfg.T;
        ctx->attn_Q_pos  = [ctx->dev newBufferWithLength:attn_vec_bytes options:MTLResourceStorageModeShared];
        ctx->attn_K_pos  = [ctx->dev newBufferWithLength:attn_vec_bytes options:MTLResourceStorageModeShared];
        ctx->attn_V_pos  = [ctx->dev newBufferWithLength:attn_vec_bytes options:MTLResourceStorageModeShared];
        ctx->attn_DO_pos = [ctx->dev newBufferWithLength:attn_vec_bytes options:MTLResourceStorageModeShared];
        ctx->attn_DS_pos = [ctx->dev newBufferWithLength:attn_mat_bytes options:MTLResourceStorageModeShared];
        ctx->attn_sumQ   = alloc_u32(ctx->dev, attn_rows);
        ctx->attn_sumK   = alloc_u32(ctx->dev, attn_rows);
        ctx->attn_metaQ  = alloc_u32(ctx->dev, 4U);
        ctx->attn_metaK  = alloc_u32(ctx->dev, 4U);
        ctx->attn_metaV  = alloc_u32(ctx->dev, 4U);
        ctx->attn_metaDO = alloc_u32(ctx->dev, 4U);
        ctx->attn_metaDS = alloc_u32(ctx->dev, 4U);
    }
}

/* Exact `UnisonV2.Core.Learning.empiricalFisherParsevalShift` (`policy = 6`, zero free parameters):
 * Computes per-tensor mean empirical L_1 scale `S_g = (1 / count_g) * sum(S_opt[g])`,
 * finds global minimum positive `s_ref = min(S_g)`, and sets
 *   `shift_g = halfDepthShift(log2(fan_in_g)) + (bitFloorLog2(S_g) - bitFloorLog2(s_ref))`. */
static void update_empirical_fisher_shifts(ModelBuffers *mb, uint32_t log_shifts) {
    ModelCfg cfg = mb->cfg;
    const ParamLayout *pl = &mb->pl;
    const uint64_t *S = (const uint64_t *)[mb->S_opt contents];
    uint32_t *ps = (uint32_t *)[mb->param_shifts contents];
    size_t d = cfg.d;
    size_t df = cfg.d_ffn;
    uint32_t sh_d = half_depth_shift(cfg.d);
    uint32_t sh_df = half_depth_shift(cfg.d_ffn);

    uint32_t max_ng = 3U + 9U * 32U;
    size_t bases[3U + 9U * 32U];
    size_t counts[3U + 9U * 32U];
    uint32_t sh_fans[3U + 9U * 32U];
    uint32_t has_wds[3U + 9U * 32U];
    uint64_t mean_s[3U + 9U * 32U];
    uint32_t out_sh[3U + 9U * 32U];
    (void)max_ng;

    uint32_t gi = 0U;
    bases[gi] = pl->off_E;  counts[gi] = (size_t)cfg.V * d; sh_fans[gi] = 0U; has_wds[gi] = 1U; gi += 1U;
    bases[gi] = pl->off_gf; counts[gi] = d;                 sh_fans[gi] = 0U; has_wds[gi] = 0U; gi += 1U;
    for (uint32_t l = 0U; l < cfg.L; ++l) {
        size_t lb = pl->layer_base[l];
        bases[gi] = lb + pl->loff_g1; counts[gi] = d;      sh_fans[gi] = 0U;    has_wds[gi] = 0U; gi += 1U;
        bases[gi] = lb + pl->loff_wq; counts[gi] = d * d;  sh_fans[gi] = sh_d;  has_wds[gi] = 1U; gi += 1U;
        bases[gi] = lb + pl->loff_wk; counts[gi] = d * d;  sh_fans[gi] = sh_d;  has_wds[gi] = 1U; gi += 1U;
        bases[gi] = lb + pl->loff_wv; counts[gi] = d * d;  sh_fans[gi] = sh_d;  has_wds[gi] = 1U; gi += 1U;
        bases[gi] = lb + pl->loff_wo; counts[gi] = d * d;  sh_fans[gi] = sh_d;  has_wds[gi] = 1U; gi += 1U;
        bases[gi] = lb + pl->loff_g2; counts[gi] = d;      sh_fans[gi] = 0U;    has_wds[gi] = 0U; gi += 1U;
        bases[gi] = lb + pl->loff_wg; counts[gi] = df * d; sh_fans[gi] = sh_d;  has_wds[gi] = 1U; gi += 1U;
        bases[gi] = lb + pl->loff_wu; counts[gi] = df * d; sh_fans[gi] = sh_d;  has_wds[gi] = 1U; gi += 1U;
        bases[gi] = lb + pl->loff_wd; counts[gi] = d * df; sh_fans[gi] = sh_df; has_wds[gi] = 1U; gi += 1U;
    }
    if (cfg.arch_mode >= 2U) {
        bases[gi] = pl->off_Wout; counts[gi] = (size_t)cfg.V * d; sh_fans[gi] = sh_d; has_wds[gi] = 1U; gi += 1U;
    }
    uint32_t ng = gi;

    if (cfg.step_policy == 7U) {
        /* Exact `UnisonV2.Core.Learning.empiricalFisherTraceShift` (`policy = 7`, zero sqrt, zero free params):
         *   Q_g = sum_{i in g} (S_i >> pre_sh)^2   (common pre_sh preserves exact bitFloorLog2(Q_g) - bitFloorLog2(Q_ref)),
         *   shift_g = halfDepthShift(bitFloorLog2(Q_g) - bitFloorLog2(Q_ref)). */
        uint64_t s_max = 0ULL;
        for (size_t i = 0U; i < pl->total_params; ++i) {
            uint64_t m = S[i] & U2_MAG64;
            if (m > s_max) s_max = m;
        }
        if (s_max == 0ULL) return;
        uint32_t bmax = bit_floor_log2_u64(s_max);
        uint32_t pre_sh = (bmax > 44U) ? (bmax - 44U) : 0U;
        __uint128_t q_val[3U + 9U * 32U];
        __uint128_t q_ref = 0U;
        for (uint32_t g = 0U; g < ng; ++g) {
            __uint128_t acc = 0U;
            size_t b = bases[g];
            size_t c = counts[g];
            for (size_t i = 0U; i < c; ++i) {
                uint64_t v = (S[b + i] & U2_MAG64) >> pre_sh;
                acc += (__uint128_t)v * (__uint128_t)v;
            }
            q_val[g] = acc;
            if (acc > 0U && (q_ref == 0U || acc < q_ref)) {
                q_ref = acc;
            }
        }
        if (q_ref == 0U) return;
        uint32_t fr = bit_floor_log2_u128(q_ref);
        for (uint32_t g = 0U; g < ng; ++g) {
            uint32_t fg = (q_val[g] > 0U) ? bit_floor_log2_u128(q_val[g]) : fr;
            uint32_t delta = (fg > fr) ? (fg - fr) : 0U;
            uint32_t sh = (delta + 1U) / 2U; /* exact halfDepthShift(fg - fr) */
            if (sh > U2_B) sh = U2_B;
            out_sh[g] = sh;
            uint32_t wd_bit = (has_wds[g] != 0U) ? 0x80000000U : 0U;
            size_t b = bases[g];
            size_t c = counts[g];
            for (size_t i = 0U; i < c; ++i) {
                ps[b + i] = sh | wd_bit;
            }
        }
        if (log_shifts != 0U && cfg.L >= 1U) {
            uint32_t last_b = 2U + 9U * (cfg.L - 1U);
            uint32_t wout_sh = (cfg.arch_mode >= 2U) ? out_sh[ng - 1U] : out_sh[0];
            write_out([NSString stringWithFormat:@"EF_SHIFTS mode=trace q_ref=2^%u E=%u Wout=%u gf=%u l0=[g1:%u,Q:%u,K:%u,V:%u,O:%u,g2:%u,Wg:%u,Wu:%u,Wd:%u] l%u=[g2:%u,Wg:%u,Wu:%u,Wd:%u]\n",
                       fr, out_sh[0], wout_sh, out_sh[1],
                       out_sh[2], out_sh[3], out_sh[4], out_sh[5], out_sh[6], out_sh[7], out_sh[8], out_sh[9], out_sh[10],
                       cfg.L - 1U, out_sh[last_b + 5U], out_sh[last_b + 6U], out_sh[last_b + 7U], out_sh[last_b + 8U]]);
        }
        return;
    }

    uint64_t s_ref = 0ULL;
    for (uint32_t g = 0U; g < ng; ++g) {
        __uint128_t acc = 0U;
        size_t b = bases[g];
        size_t c = counts[g];
        for (size_t i = 0U; i < c; ++i) {
            acc += (__uint128_t)(S[b + i] & U2_MAG64);
        }
        uint64_t ms = (c > 0U) ? (uint64_t)(acc / (__uint128_t)c) : 0ULL;
        mean_s[g] = ms;
        if (ms > 0ULL && (s_ref == 0ULL || ms < s_ref)) {
            s_ref = ms;
        }
    }
    if (s_ref == 0ULL) return;
    uint32_t fr = bit_floor_log2_u64(s_ref);
    for (uint32_t g = 0U; g < ng; ++g) {
        uint32_t fg = (mean_s[g] > 0ULL) ? bit_floor_log2_u64(mean_s[g]) : fr;
        uint32_t delta = (fg > fr) ? (fg - fr) : 0U;
        uint32_t sh = sh_fans[g] + delta;
        if (sh > U2_B) sh = U2_B;
        out_sh[g] = sh;
        uint32_t wd_bit = (has_wds[g] != 0U) ? 0x80000000U : 0U;
        size_t b = bases[g];
        size_t c = counts[g];
        for (size_t i = 0U; i < c; ++i) {
            ps[b + i] = sh | wd_bit;
        }
    }
    if (log_shifts != 0U && cfg.L >= 1U) {
        uint32_t last_b = 2U + 9U * (cfg.L - 1U);
        write_out([NSString stringWithFormat:@"EF_SHIFTS s_ref=%llu(2^%u) E=%u gf=%u l0=[g1:%u,Q:%u,K:%u,V:%u,O:%u,g2:%u,Wg:%u,Wu:%u,Wd:%u] l%u=[g2:%u,Wg:%u,Wu:%u,Wd:%u]\n",
                   s_ref, fr, out_sh[0], out_sh[1],
                   out_sh[2], out_sh[3], out_sh[4], out_sh[5], out_sh[6], out_sh[7], out_sh[8], out_sh[9], out_sh[10],
                   cfg.L - 1U, out_sh[last_b + 5U], out_sh[last_b + 6U], out_sh[last_b + 7U], out_sh[last_b + 8U]]);
    }
}

/* Dispatch helpers using `setBytes` for small `cfg` arrays (zero buffer alloc overhead per kernel!) */
static void enc_1d(id<MTLComputeCommandEncoder> enc, id<MTLComputePipelineState> pso, uint32_t n) {
    if (n == 0U) return;
    [enc setComputePipelineState:pso];
    uint32_t tg = (n < 256U) ? n : 256U;
    [enc dispatchThreads:MTLSizeMake(n, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(tg, 1U, 1U)];
}

static void enc_pos16_pack_rows(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                                id<MTLBuffer> X, size_t offX, uint32_t R, uint32_t C, uint32_t C_pad,
                                id<MTLBuffer> dstPos, id<MTLBuffer> dstSum, id<MTLBuffer> meta) {
    if (ctx->use_pos16 >= 4U) {
        uint32_t pcfg[3] = {R, C, C_pad};
        [enc setComputePipelineState:ctx->pos16_pack_rows_pr];
        [enc setBuffer:X offset:offX * sizeof(uint64_t) atIndex:0U];
        [enc setBuffer:meta offset:0U atIndex:1U];
        [enc setBuffer:dstPos offset:0U atIndex:2U];
        [enc setBuffer:dstSum offset:0U atIndex:3U];
        [enc setBytes:pcfg length:sizeof(pcfg) atIndex:4U];
        [enc setBuffer:ctx->err_buf offset:0U atIndex:5U];
        [enc dispatchThreadgroups:MTLSizeMake(R, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(256U, 1U, 1U)];
        return;
    }
    uint32_t z = 4U;
    [enc setComputePipelineState:ctx->pos16_zero_meta];
    [enc setBuffer:meta offset:0U atIndex:0U];
    [enc dispatchThreads:MTLSizeMake(z, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(z, 1U, 1U)];

    uint32_t total = R * C;
    uint32_t n_tg = (total + 1023U) / 1024U;
    if (n_tg > 256U) n_tg = 256U;
    if (n_tg == 0U) n_tg = 1U;
    [enc setComputePipelineState:ctx->pos16_max_bitlen];
    [enc setBuffer:X offset:offX * sizeof(uint64_t) atIndex:0U];
    [enc setBuffer:meta offset:0U atIndex:1U];
    [enc setBytes:&total length:sizeof(total) atIndex:2U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
    [enc dispatchThreadgroups:MTLSizeMake(n_tg, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(256U, 1U, 1U)];

    uint32_t pcfg[3] = {R, C, C_pad};
    [enc setComputePipelineState:ctx->pos16_pack_rows];
    [enc setBuffer:X offset:offX * sizeof(uint64_t) atIndex:0U];
    [enc setBuffer:meta offset:0U atIndex:1U];
    [enc setBuffer:dstPos offset:0U atIndex:2U];
    [enc setBuffer:dstSum offset:0U atIndex:3U];
    [enc setBytes:pcfg length:sizeof(pcfg) atIndex:4U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:5U];
    [enc dispatchThreadgroups:MTLSizeMake(R, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(256U, 1U, 1U)];
}

static void enc_pos16_pack_trans(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                                 id<MTLBuffer> X, size_t offX, uint32_t R, uint32_t C, uint32_t C_pad,
                                 id<MTLBuffer> dstPos, id<MTLBuffer> dstSum, id<MTLBuffer> meta) {
    /* X is stored [C, R]; transposes & packs into dstPos[R, C_pad] + exact dstSum[R] */
    uint32_t z = 4U;
    [enc setComputePipelineState:ctx->pos16_zero_meta];
    [enc setBuffer:meta offset:0U atIndex:0U];
    [enc dispatchThreads:MTLSizeMake(z, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(z, 1U, 1U)];

    uint32_t total = R * C;
    uint32_t n_tg = (total + 1023U) / 1024U;
    if (n_tg > 256U) n_tg = 256U;
    if (n_tg == 0U) n_tg = 1U;
    [enc setComputePipelineState:ctx->pos16_max_bitlen];
    [enc setBuffer:X offset:offX * sizeof(uint64_t) atIndex:0U];
    [enc setBuffer:meta offset:0U atIndex:1U];
    [enc setBytes:&total length:sizeof(total) atIndex:2U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
    [enc dispatchThreadgroups:MTLSizeMake(n_tg, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(256U, 1U, 1U)];

    uint32_t pcfg[3] = {R, C, C_pad};
    [enc setComputePipelineState:ctx->pos16_pack_trans];
    [enc setBuffer:X offset:offX * sizeof(uint64_t) atIndex:0U];
    [enc setBuffer:meta offset:0U atIndex:1U];
    [enc setBuffer:dstPos offset:0U atIndex:2U];
    [enc setBytes:pcfg length:sizeof(pcfg) atIndex:3U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
    [enc dispatchThreadgroups:MTLSizeMake((C_pad + 31U) / 32U, (R + 31U) / 32U, 1U) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];

    uint32_t rcfg[2] = {R, C_pad};
    [enc setComputePipelineState:ctx->pos16_rowsum];
    [enc setBuffer:dstPos offset:0U atIndex:0U];
    [enc setBuffer:dstSum offset:0U atIndex:1U];
    [enc setBytes:rcfg length:sizeof(rcfg) atIndex:2U];
    [enc dispatchThreadgroups:MTLSizeMake(R, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(256U, 1U, 1U)];
}

static void enc_pos16_matmul_nt(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                                id<MTLBuffer> C, size_t offC,
                                uint32_t M, uint32_t N, uint32_t K_pad, uint32_t extra_sh, uint32_t accum,
                                uint32_t allow_splitk) {
    uint32_t gx = (N + 63U) / 64U;
    uint32_t gy = (M + 63U) / 64U;
    uint32_t S = 1U;
    if (allow_splitk != 0U && ctx->pos_part != nil && (size_t)M * (size_t)N * 8U <= ctx->pos_part_cap) {
        uint32_t tiles = gx * gy;
        if (tiles <= 256U && K_pad >= 256U) S = 8U;
        else if (tiles <= 1024U && K_pad >= 256U) S = 4U;
    }
    if (S > 1U) {
        uint32_t scfg[4] = {M, N, K_pad, S};
        [enc setComputePipelineState:ctx->pos16_gemm_splitk];
        [enc setBuffer:ctx->pos_A offset:0U atIndex:0U];
        [enc setBuffer:ctx->pos_B offset:0U atIndex:1U];
        [enc setBuffer:ctx->pos_part offset:0U atIndex:2U];
        [enc setBytes:scfg length:sizeof(scfg) atIndex:3U];
        [enc dispatchThreadgroups:MTLSizeMake(gx, gy, S) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];

        uint32_t rcfg[6] = {M, N, K_pad, S, extra_sh, accum};
        [enc setComputePipelineState:ctx->pos16_gemm_reduce];
        [enc setBuffer:ctx->pos_part offset:0U atIndex:0U];
        [enc setBuffer:ctx->pos_sumA offset:0U atIndex:1U];
        [enc setBuffer:ctx->pos_sumB offset:0U atIndex:2U];
        [enc setBuffer:ctx->pos_metaA offset:0U atIndex:3U];
        [enc setBuffer:ctx->pos_metaB offset:0U atIndex:4U];
        [enc setBuffer:C offset:offC * sizeof(uint64_t) atIndex:5U];
        [enc setBytes:rcfg length:sizeof(rcfg) atIndex:6U];
        [enc setBuffer:ctx->err_buf offset:0U atIndex:7U];
        [enc dispatchThreads:MTLSizeMake(N, M, 1U) threadsPerThreadgroup:MTLSizeMake((N < 16U) ? N : 16U, (M < 16U) ? M : 16U, 1U)];
    } else {
        uint32_t gcfg[5] = {M, N, K_pad, extra_sh, accum};
        [enc setComputePipelineState:ctx->pos16_gemm_nt];
        [enc setBuffer:ctx->pos_A offset:0U atIndex:0U];
        [enc setBuffer:ctx->pos_B offset:0U atIndex:1U];
        [enc setBuffer:ctx->pos_sumA offset:0U atIndex:2U];
        [enc setBuffer:ctx->pos_sumB offset:0U atIndex:3U];
        [enc setBuffer:ctx->pos_metaA offset:0U atIndex:4U];
        [enc setBuffer:ctx->pos_metaB offset:0U atIndex:5U];
        [enc setBuffer:C offset:offC * sizeof(uint64_t) atIndex:6U];
        [enc setBytes:gcfg length:sizeof(gcfg) atIndex:7U];
        [enc setBuffer:ctx->err_buf offset:0U atIndex:8U];
        [enc dispatchThreadgroups:MTLSizeMake(gx, gy, 1U) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
    }
}

static void enc_pos16_pack_bthd(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                                id<MTLBuffer> X, uint32_t B_seq, uint32_t T, uint32_t H, uint32_t dh,
                                id<MTLBuffer> dstPos, id<MTLBuffer> dstSum, id<MTLBuffer> meta) {
    uint32_t z = 4U;
    [enc setComputePipelineState:ctx->pos16_zero_meta];
    [enc setBuffer:meta offset:0U atIndex:0U];
    [enc dispatchThreads:MTLSizeMake(z, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(z, 1U, 1U)];

    uint32_t total = B_seq * T * H * dh;
    uint32_t n_tg = (total + 1023U) / 1024U;
    if (n_tg > 256U) n_tg = 256U;
    if (n_tg == 0U) n_tg = 1U;
    [enc setComputePipelineState:ctx->pos16_max_bitlen];
    [enc setBuffer:X offset:0U atIndex:0U];
    [enc setBuffer:meta offset:0U atIndex:1U];
    [enc setBytes:&total length:sizeof(total) atIndex:2U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
    [enc dispatchThreadgroups:MTLSizeMake(n_tg, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(256U, 1U, 1U)];

    uint32_t pcfg[4] = {B_seq, T, H, dh};
    [enc setComputePipelineState:ctx->pos16_pack_bthd];
    [enc setBuffer:X offset:0U atIndex:0U];
    [enc setBuffer:meta offset:0U atIndex:1U];
    [enc setBuffer:dstPos offset:0U atIndex:2U];
    [enc setBuffer:dstSum offset:0U atIndex:3U];
    [enc setBytes:pcfg length:sizeof(pcfg) atIndex:4U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:5U];
    [enc dispatchThreadgroups:MTLSizeMake(T, H, B_seq) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
}

static void enc_gemm_nt_b24(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                            id<MTLBuffer> A, size_t offA, id<MTLBuffer> B, size_t offB,
                            id<MTLBuffer> C, size_t offC,
                            uint32_t M, uint32_t N, uint32_t K, uint32_t extra_sh, uint32_t accum) {
    uint32_t cfg[5] = {M, N, K, extra_sh, accum};
    [enc setComputePipelineState:ctx->gemm_nt];
    [enc setBuffer:A offset:offA * sizeof(uint64_t) atIndex:0U];
    [enc setBuffer:B offset:offB * sizeof(uint64_t) atIndex:1U];
    [enc setBuffer:C offset:offC * sizeof(uint64_t) atIndex:2U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:3U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
    uint32_t gx = (N + 63U) / 64U;
    uint32_t gy = (M + 31U) / 32U;
    [enc dispatchThreadgroups:MTLSizeMake(gx, gy, 1U) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
}

static void enc_gemm_nn_b24(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                            id<MTLBuffer> A, size_t offA, id<MTLBuffer> B, size_t offB,
                            id<MTLBuffer> C, size_t offC,
                            uint32_t M, uint32_t K, uint32_t N, uint32_t extra_sh, uint32_t accum) {
    uint32_t cfg[5] = {M, K, N, extra_sh, accum};
    [enc setComputePipelineState:ctx->gemm_nn];
    [enc setBuffer:A offset:offA * sizeof(uint64_t) atIndex:0U];
    [enc setBuffer:B offset:offB * sizeof(uint64_t) atIndex:1U];
    [enc setBuffer:C offset:offC * sizeof(uint64_t) atIndex:2U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:3U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
    uint32_t gx = (K + 63U) / 64U;
    uint32_t gy = (M + 31U) / 32U;
    [enc dispatchThreadgroups:MTLSizeMake(gx, gy, 1U) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
}

static void enc_gemm_tn_b24(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                            id<MTLBuffer> dC, size_t offDC, id<MTLBuffer> A, size_t offA,
                            id<MTLBuffer> dW, size_t offDW,
                            uint32_t M, uint32_t N, uint32_t K, uint32_t extra_sh, uint32_t accum) {
    uint32_t cfg[5] = {M, N, K, extra_sh, accum};
    [enc setComputePipelineState:ctx->gemm_tn];
    [enc setBuffer:dC offset:offDC * sizeof(uint64_t) atIndex:0U];
    [enc setBuffer:A offset:offA * sizeof(uint64_t) atIndex:1U];
    [enc setBuffer:dW offset:offDW * sizeof(uint64_t) atIndex:2U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:3U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
    uint32_t gx = (K + 63U) / 64U;
    uint32_t gy = (N + 31U) / 32U;
    [enc dispatchThreadgroups:MTLSizeMake(gx, gy, 1U) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
}

static void enc_gemm_nt(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                        id<MTLBuffer> A, size_t offA, id<MTLBuffer> B, size_t offB,
                        id<MTLBuffer> C, size_t offC,
                        uint32_t M, uint32_t N, uint32_t K, uint32_t extra_sh, uint32_t accum) {
    if (ctx->use_pos16 != 0U) {
        uint32_t K_pad = (K + 31U) & ~31U;
        uint32_t aflags = (ctx->use_pos16 >= 4U) ? (accum | 6U) : accum;
        enc_pos16_pack_rows(enc, ctx, A, offA, M, K, K_pad, ctx->pos_A, ctx->pos_sumA, ctx->pos_metaA);
        enc_pos16_pack_rows(enc, ctx, B, offB, N, K, K_pad, ctx->pos_B, ctx->pos_sumB, ctx->pos_metaB);
        enc_pos16_matmul_nt(enc, ctx, C, offC, M, N, K_pad, extra_sh, aflags, 0U);
        return;
    }
    enc_gemm_nt_b24(enc, ctx, A, offA, B, offB, C, offC, M, N, K, extra_sh, accum);
}

static void enc_gemm_nt_reuseA(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                               id<MTLBuffer> A, size_t offA, id<MTLBuffer> B, size_t offB,
                               id<MTLBuffer> C, size_t offC,
                               uint32_t M, uint32_t N, uint32_t K, uint32_t extra_sh, uint32_t accum) {
    if (ctx->use_pos16 != 0U) {
        uint32_t K_pad = (K + 31U) & ~31U;
        uint32_t aflags = (ctx->use_pos16 >= 4U) ? (accum | 6U) : accum;
        enc_pos16_pack_rows(enc, ctx, B, offB, N, K, K_pad, ctx->pos_B, ctx->pos_sumB, ctx->pos_metaB);
        enc_pos16_matmul_nt(enc, ctx, C, offC, M, N, K_pad, extra_sh, aflags, 0U);
        return;
    }
    enc_gemm_nt(enc, ctx, A, offA, B, offB, C, offC, M, N, K, extra_sh, accum);
}

static void enc_gemm_nn(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                        id<MTLBuffer> A, size_t offA, id<MTLBuffer> B, size_t offB,
                        id<MTLBuffer> C, size_t offC,
                        uint32_t M, uint32_t K, uint32_t N, uint32_t extra_sh, uint32_t accum) {
    if (ctx->use_pos16 != 0U) {
        /* C[M, K] = A[M, N] * B[N, K] = A_pos[M, N_pad] * (B^T)_pos[K, N_pad]^T */
        uint32_t N_pad = (N + 31U) & ~31U;
        uint32_t aflags = (ctx->use_pos16 >= 4U) ? (accum | 2U) : accum;
        enc_pos16_pack_rows(enc, ctx, A, offA, M, N, N_pad, ctx->pos_A, ctx->pos_sumA, ctx->pos_metaA);
        enc_pos16_pack_trans(enc, ctx, B, offB, K, N, N_pad, ctx->pos_B, ctx->pos_sumB, ctx->pos_metaB);
        enc_pos16_matmul_nt(enc, ctx, C, offC, M, K, N_pad, extra_sh, aflags, 0U);
        return;
    }
    uint32_t cfg[5] = {M, K, N, extra_sh, accum};
    [enc setComputePipelineState:ctx->gemm_nn];
    [enc setBuffer:A offset:offA * sizeof(uint64_t) atIndex:0U];
    [enc setBuffer:B offset:offB * sizeof(uint64_t) atIndex:1U];
    [enc setBuffer:C offset:offC * sizeof(uint64_t) atIndex:2U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:3U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
    uint32_t gx = (K + 63U) / 64U;
    uint32_t gy = (M + 31U) / 32U;
    [enc dispatchThreadgroups:MTLSizeMake(gx, gy, 1U) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
}

static void enc_gemm_tn(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                        id<MTLBuffer> dC, size_t offDC, id<MTLBuffer> A, size_t offA,
                        id<MTLBuffer> dW, size_t offDW,
                        uint32_t M, uint32_t N, uint32_t K, uint32_t extra_sh, uint32_t accum) {
    if (ctx->use_pos16 != 0U) {
        /* dW[N, K] = dC[M, N]^T * A[M, K] = (dC^T)_pos[N, M_pad] * (A^T)_pos[K, M_pad]^T */
        uint32_t M_pad = (M + 31U) & ~31U;
        enc_pos16_pack_trans(enc, ctx, dC, offDC, N, M, M_pad, ctx->pos_A, ctx->pos_sumA, ctx->pos_metaA);
        enc_pos16_pack_trans(enc, ctx, A, offA, K, M, M_pad, ctx->pos_B, ctx->pos_sumB, ctx->pos_metaB);
        enc_pos16_matmul_nt(enc, ctx, dW, offDW, N, K, M_pad, extra_sh, accum, 1U);
        return;
    }
    uint32_t cfg[5] = {M, N, K, extra_sh, accum};
    [enc setComputePipelineState:ctx->gemm_tn];
    [enc setBuffer:dC offset:offDC * sizeof(uint64_t) atIndex:0U];
    [enc setBuffer:A offset:offA * sizeof(uint64_t) atIndex:1U];
    [enc setBuffer:dW offset:offDW * sizeof(uint64_t) atIndex:2U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:3U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
    uint32_t gx = (K + 63U) / 64U;
    uint32_t gy = (N + 31U) / 32U;
    [enc dispatchThreadgroups:MTLSizeMake(gx, gy, 1U) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
}

static void enc_gemm_tn_reuseB(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                               id<MTLBuffer> dC, size_t offDC, id<MTLBuffer> A, size_t offA,
                               id<MTLBuffer> dW, size_t offDW,
                               uint32_t M, uint32_t N, uint32_t K, uint32_t extra_sh, uint32_t accum) {
    if (ctx->use_pos16 != 0U) {
        uint32_t M_pad = (M + 31U) & ~31U;
        enc_pos16_pack_trans(enc, ctx, dC, offDC, N, M, M_pad, ctx->pos_A, ctx->pos_sumA, ctx->pos_metaA);
        enc_pos16_matmul_nt(enc, ctx, dW, offDW, N, K, M_pad, extra_sh, accum, 1U);
        return;
    }
    enc_gemm_tn(enc, ctx, dC, offDC, A, offA, dW, offDW, M, N, K, extra_sh, accum);
}

static void enc_zero(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx, id<MTLBuffer> buf, uint32_t n) {
    [enc setBuffer:buf offset:0U atIndex:0U];
    [enc setBytes:&n length:sizeof(n) atIndex:1U];
    enc_1d(enc, ctx->zero_u64, n);
}

static void enc_vec_add(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                        id<MTLBuffer> A, id<MTLBuffer> B, id<MTLBuffer> C, uint32_t n) {
    [enc setBuffer:A offset:0U atIndex:0U];
    [enc setBuffer:B offset:0U atIndex:1U];
    [enc setBuffer:C offset:0U atIndex:2U];
    [enc setBytes:&n length:sizeof(n) atIndex:3U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
    enc_1d(enc, ctx->vec_add, n);
}

static void enc_halfone_blend(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                              id<MTLBuffer> A, id<MTLBuffer> B, id<MTLBuffer> C, uint32_t n) {
    [enc setBuffer:A offset:0U atIndex:0U];
    [enc setBuffer:B offset:0U atIndex:1U];
    [enc setBuffer:C offset:0U atIndex:2U];
    [enc setBytes:&n length:sizeof(n) atIndex:3U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
    enc_1d(enc, ctx->halfone_blend, n);
}

static void enc_add_half(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                         id<MTLBuffer> src, id<MTLBuffer> dst, uint32_t n) {
    [enc setBuffer:src offset:0U atIndex:0U];
    [enc setBuffer:dst offset:0U atIndex:1U];
    [enc setBytes:&n length:sizeof(n) atIndex:2U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
    enc_1d(enc, ctx->add_half, n);
}

static void enc_l1_norm_fwd(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                            id<MTLBuffer> x, id<MTLBuffer> W, size_t offG,
                            id<MTLBuffer> y, id<MTLBuffer> y_raw, id<MTLBuffer> sabs,
                            uint32_t N, uint32_t d) {
    uint32_t cfg[2] = {N, d};
    [enc setComputePipelineState:ctx->l1_norm_fwd];
    [enc setBuffer:x offset:0U atIndex:0U];
    [enc setBuffer:W offset:offG * sizeof(uint64_t) atIndex:1U];
    [enc setBuffer:y offset:0U atIndex:2U];
    [enc setBuffer:y_raw offset:0U atIndex:3U];
    [enc setBuffer:sabs offset:0U atIndex:4U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:5U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:6U];
    [enc dispatchThreadgroups:MTLSizeMake(N, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
}

static void enc_l1_norm_bwd(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                            id<MTLBuffer> dy, id<MTLBuffer> y_raw,
                            id<MTLBuffer> W, size_t offG, id<MTLBuffer> sabs,
                            id<MTLBuffer> dx, id<MTLBuffer> dg_row,
                            id<MTLBuffer> G, size_t offDG,
                            uint32_t N, uint32_t d) {
    uint32_t cfg[2] = {N, d};
    [enc setComputePipelineState:ctx->l1_norm_bwd];
    [enc setBuffer:dy offset:0U atIndex:0U];
    [enc setBuffer:y_raw offset:0U atIndex:1U];
    [enc setBuffer:W offset:offG * sizeof(uint64_t) atIndex:2U];
    [enc setBuffer:sabs offset:0U atIndex:3U];
    [enc setBuffer:dx offset:0U atIndex:4U];
    [enc setBuffer:dg_row offset:0U atIndex:5U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:6U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:7U];
    [enc dispatchThreadgroups:MTLSizeMake(N, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];

    uint32_t rcfg[3] = {N, d, 1U};
    [enc setBuffer:dg_row offset:0U atIndex:0U];
    [enc setBuffer:G offset:offDG * sizeof(uint64_t) atIndex:1U];
    [enc setBytes:rcfg length:sizeof(rcfg) atIndex:2U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
    enc_1d(enc, ctx->reduce_rows, d);
}

static void enc_phase_rot(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                          id<MTLBuffer> X, id<MTLBuffer> lut,
                          uint32_t B_seq, uint32_t T, uint32_t H, uint32_t dh, uint32_t inv) {
    uint32_t cfg[5] = {B_seq, T, H, dh, inv};
    uint32_t P = dh >> 1U;
    [enc setComputePipelineState:ctx->phase_rot];
    [enc setBuffer:X offset:0U atIndex:0U];
    [enc setBuffer:lut offset:0U atIndex:1U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:2U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
    uint32_t tgx = (P < 32U) ? P : 32U;
    [enc dispatchThreads:MTLSizeMake(P, T * H, B_seq) threadsPerThreadgroup:MTLSizeMake(tgx, 1U, 1U)];
}

/* Build deterministic CSR token occurrence lists on host for O(N_tok * d) embedding scatter */
static void build_embed_csr(ModelBuffers *mb) {
    uint32_t N = mb->N_tok;
    uint32_t V = mb->cfg.V;
    uint32_t *toks = (uint32_t *)[mb->tokens_buf contents];
    uint32_t *starts = (uint32_t *)[mb->occ_start contents];
    uint32_t *pos = (uint32_t *)[mb->occ_pos contents];
    memset(starts, 0, ((size_t)V + 1U) * sizeof(uint32_t));
    for (uint32_t i = 0U; i < N; ++i) {
        if (toks[i] < V) starts[toks[i] + 1U] += 1U;
    }
    for (uint32_t v = 0U; v < V; ++v) starts[v + 1U] += starts[v];
    uint32_t *cursor = (uint32_t *)malloc((size_t)V * sizeof(uint32_t));
    memcpy(cursor, starts, (size_t)V * sizeof(uint32_t));
    for (uint32_t i = 0U; i < N; ++i) {
        uint32_t tv = toks[i];
        if (tv < V) {
            pos[cursor[tv]] = i;
            cursor[tv] += 1U;
        }
    }
    free(cursor);
}

static void enc_norm_fwd(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                         id<MTLBuffer> x, id<MTLBuffer> W, size_t offG,
                         id<MTLBuffer> y, id<MTLBuffer> y_raw, id<MTLBuffer> stat_buf,
                         uint32_t N, uint32_t d, uint32_t use_rms) {
    uint32_t cfg[2] = {N, d};
    [enc setComputePipelineState:(use_rms != 0U) ? ctx->rms_norm_fwd : ctx->l1_norm_fwd];
    [enc setBuffer:x offset:0U atIndex:0U];
    [enc setBuffer:W offset:offG * sizeof(uint64_t) atIndex:1U];
    [enc setBuffer:y offset:0U atIndex:2U];
    [enc setBuffer:y_raw offset:0U atIndex:3U];
    [enc setBuffer:stat_buf offset:0U atIndex:4U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:5U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:6U];
    [enc dispatchThreadgroups:MTLSizeMake(N, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
}

static void enc_norm_bwd(id<MTLComputeCommandEncoder> enc, MetalCtx *ctx,
                         id<MTLBuffer> dy, id<MTLBuffer> y_raw,
                         id<MTLBuffer> W, size_t offG, id<MTLBuffer> stat_buf,
                         id<MTLBuffer> dx, id<MTLBuffer> dg_row,
                         id<MTLBuffer> G, size_t offDG,
                         uint32_t N, uint32_t d, uint32_t use_rms, uint32_t write_dgamma) {
    uint32_t cfg[2] = {N, d};
    [enc setComputePipelineState:(use_rms != 0U) ? ctx->rms_norm_bwd : ctx->l1_norm_bwd];
    [enc setBuffer:dy offset:0U atIndex:0U];
    [enc setBuffer:y_raw offset:0U atIndex:1U];
    [enc setBuffer:W offset:offG * sizeof(uint64_t) atIndex:2U];
    [enc setBuffer:stat_buf offset:0U atIndex:3U];
    [enc setBuffer:dx offset:0U atIndex:4U];
    [enc setBuffer:dg_row offset:0U atIndex:5U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:6U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:7U];
    [enc dispatchThreadgroups:MTLSizeMake(N, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];

    if (write_dgamma != 0U) {
        uint32_t rcfg[3] = {N, d, 1U};
        [enc setBuffer:dg_row offset:0U atIndex:0U];
        [enc setBuffer:G offset:offDG * sizeof(uint64_t) atIndex:1U];
        [enc setBytes:rcfg length:sizeof(rcfg) atIndex:2U];
        [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
        enc_1d(enc, ctx->reduce_rows, d);
    }
}

/* Exact Lean-proved `UnisonV2.Core.DocIsolation.docStartAt` on [B_seq, T] (eosId = 260) */
static void build_doc_start(ModelBuffers *mb) {
    uint32_t *ds = (uint32_t *)[mb->doc_start contents];
    uint32_t T = mb->cfg.T;
    if (mb->cfg.doc_iso == 0U) {
        memset(ds, 0, (size_t)mb->N_tok * sizeof(uint32_t));
        return;
    }
    const uint32_t *toks = (const uint32_t *)[mb->tokens_buf contents];
    for (uint32_t b = 0U; b < mb->B_seq; ++b) {
        size_t base = (size_t)b * (size_t)T;
        uint32_t cur = 0U;
        ds[base] = 0U;
        for (uint32_t t = 1U; t < T; ++t) {
            if (toks[base + t - 1U] == 260U) cur = t;
            ds[base + t] = cur;
        }
    }
}

/* Forward pass using weight buffer `Wbuf`, returning certified `(avg_lo_Q40, avg_hi_Q40)` */
static void run_forward(MetalCtx *ctx, ModelBuffers *mb, id<MTLBuffer> Wbuf,
                        uint32_t compute_grad, uint64_t *out_lo, uint64_t *out_hi) {
    build_doc_start(mb);
    ModelCfg cfg = mb->cfg;
    const ParamLayout *pl = &mb->pl;
    uint32_t B_seq = mb->B_seq;
    uint32_t T = cfg.T;
    uint32_t N = mb->N_tok;
    uint32_t d = cfg.d;
    uint32_t df = cfg.d_ffn;
    uint32_t H = cfg.H;
    uint32_t dh = d / H;
    uint32_t use_rms = (cfg.v21_flags & 1U);
    uint32_t use_swiglu = (cfg.v21_flags & 2U);
    uint32_t uncrushed = (cfg.v21_flags & 4U);
    uint32_t fixed_gf = (cfg.v21_flags & 8U);
    uint32_t sh_lin = (cfg.arch_mode >= 1U) ? half_depth_shift(d) : 0U;
    uint32_t sh_wo  = (cfg.arch_mode >= 1U) ? (half_depth_shift(d) + ((uncrushed != 0U) ? 0U : residual_depth_shift(cfg.L))) : 0U;
    uint32_t sh_wd  = (cfg.arch_mode >= 1U) ? (half_depth_shift(df) + ((uncrushed != 0U) ? 0U : residual_depth_shift(cfg.L))) : 0U;
    id<MTLComputePipelineState> pso_glu_fwd = (use_swiglu != 0U) ? ctx->fold_swiglu_fwd : ((cfg.arch_mode >= 1U) ? ctx->fold_glu_fwd : ctx->glu_fwd);

    id<MTLCommandBuffer> cb = [ctx->queue commandBuffer];
    id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];

    /* Embedding lookup -> acts[0].x_in */
    {
        uint32_t ecfg[2] = {N, d};
        [enc setComputePipelineState:ctx->embed_fwd];
        [enc setBuffer:mb->tokens_buf offset:0U atIndex:0U];
        [enc setBuffer:Wbuf offset:pl->off_E * sizeof(uint64_t) atIndex:1U];
        [enc setBuffer:mb->acts[0].x_in offset:0U atIndex:2U];
        [enc setBytes:ecfg length:sizeof(ecfg) atIndex:3U];
        [enc dispatchThreads:MTLSizeMake(d, N, 1U) threadsPerThreadgroup:MTLSizeMake((d < 64U) ? d : 64U, 1U, 1U)];
    }

    for (uint32_t l = 0U; l < cfg.L; ++l) {
        LayerActs *a = &mb->acts[l];
        size_t lb = pl->layer_base[l];
        id<MTLBuffer> next_x = (l + 1U < cfg.L) ? mb->acts[l + 1U].x_in : mb->x_final;

        /* 1. Pre-LN 1 (L1-Norm or Lean-proved RMSNorm) */
        enc_norm_fwd(enc, ctx, a->x_in, Wbuf, lb + pl->loff_g1, a->n1, a->n1_raw, a->n1_sabs, N, d, use_rms);

        /* 2. Q, K, V projections + Per-Head Zero-Param QK-Norm + Rational-pi ComplexFibre phase on Q, K */
        enc_gemm_nt(enc, ctx, a->n1, 0U, Wbuf, lb + pl->loff_wq, a->Q_pre, 0U, N, d, d, sh_lin, 0U);
        enc_gemm_nt_reuseA(enc, ctx, a->n1, 0U, Wbuf, lb + pl->loff_wk, a->K_pre, 0U, N, d, d, sh_lin, 0U);
        enc_gemm_nt_reuseA(enc, ctx, a->n1, 0U, Wbuf, lb + pl->loff_wv, a->V, 0U, N, d, d, sh_lin, 0U);
        enc_norm_fwd(enc, ctx, a->Q_pre, mb->ones_dh, 0U, a->Q, a->Q_raw, a->Q_sabs, N * H, dh, use_rms);
        enc_norm_fwd(enc, ctx, a->K_pre, mb->ones_dh, 0U, a->K, a->K_raw, a->K_sabs, N * H, dh, use_rms);
        enc_phase_rot(enc, ctx, a->Q, mb->phase_lut, B_seq, T, H, dh, 0U);
        enc_phase_rot(enc, ctx, a->K, mb->phase_lut, B_seq, T, H, dh, 0U);

        /* 3. Structural Causal Attention (1/8 shift, M=ceil(s_max), psi_F) */
        if (ctx->use_pos16 != 0U && ctx->use_pos16 != 5U && a->P_u16 != nil && T >= 32U && (T & 31U) == 0U && dh >= 32U && (dh & 31U) == 0U) {
            uint32_t BH = B_seq * H;
            enc_pos16_pack_bthd(enc, ctx, a->Q, B_seq, T, H, dh, ctx->attn_Q_pos, ctx->attn_sumQ, ctx->attn_metaQ);
            enc_pos16_pack_bthd(enc, ctx, a->K, B_seq, T, H, dh, ctx->attn_K_pos, ctx->attn_sumK, ctx->attn_metaK);
            {
                uint32_t qkcfg[4] = {BH, T, dh, cfg.score_shift};
                [enc setComputePipelineState:ctx->pos16_attn_qk];
                [enc setBuffer:ctx->attn_Q_pos offset:0U atIndex:0U];
                [enc setBuffer:ctx->attn_K_pos offset:0U atIndex:1U];
                [enc setBuffer:ctx->attn_sumQ offset:0U atIndex:2U];
                [enc setBuffer:ctx->attn_sumK offset:0U atIndex:3U];
                [enc setBuffer:ctx->attn_metaQ offset:0U atIndex:4U];
                [enc setBuffer:ctx->attn_metaK offset:0U atIndex:5U];
                [enc setBuffer:a->R_attn offset:0U atIndex:6U];
                [enc setBytes:qkcfg length:sizeof(qkcfg) atIndex:7U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:8U];
                [enc dispatchThreadgroups:MTLSizeMake(T / 32U, T / 32U, BH) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
            }
            {
                uint32_t smcfg[3] = {BH, T, H};
                [enc setComputePipelineState:ctx->pos16_attn_softmax];
                [enc setBuffer:a->P_attn offset:0U atIndex:0U];
                [enc setBuffer:a->R_attn offset:0U atIndex:1U];
                [enc setBuffer:a->P_u16 offset:0U atIndex:2U];
                [enc setBytes:smcfg length:sizeof(smcfg) atIndex:3U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
                [enc setBuffer:mb->doc_start offset:0U atIndex:5U];
                [enc dispatchThreadgroups:MTLSizeMake(T, BH, 1U) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
            }
            enc_pos16_pack_bthd(enc, ctx, a->V, B_seq, T, H, dh, ctx->attn_V_pos, ctx->attn_sumQ, ctx->attn_metaV);
            {
                uint32_t pvcfg[4] = {B_seq, T, H, dh};
                [enc setComputePipelineState:ctx->pos16_attn_pv];
                [enc setBuffer:a->P_u16 offset:0U atIndex:0U];
                [enc setBuffer:ctx->attn_V_pos offset:0U atIndex:1U];
                [enc setBuffer:ctx->attn_metaV offset:0U atIndex:2U];
                [enc setBuffer:a->attn_O offset:0U atIndex:3U];
                [enc setBytes:pvcfg length:sizeof(pvcfg) atIndex:4U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:5U];
                [enc dispatchThreadgroups:MTLSizeMake(dh / 32U, T / 32U, BH) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
            }
        } else {
            uint32_t acfg[5] = {B_seq, T, H, dh, cfg.score_shift};
            [enc setComputePipelineState:ctx->attn_fwd];
            [enc setBuffer:a->Q offset:0U atIndex:0U];
            [enc setBuffer:a->K offset:0U atIndex:1U];
            [enc setBuffer:a->V offset:0U atIndex:2U];
            [enc setBuffer:a->attn_O offset:0U atIndex:3U];
            [enc setBuffer:a->P_attn offset:0U atIndex:4U];
            [enc setBuffer:a->R_attn offset:0U atIndex:5U];
            [enc setBytes:acfg length:sizeof(acfg) atIndex:6U];
            [enc setBuffer:ctx->err_buf offset:0U atIndex:7U];
            [enc setBuffer:mb->doc_start offset:0U atIndex:8U];
            [enc dispatchThreadgroups:MTLSizeMake(T, H, B_seq) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
        }

        /* 4. W_O + additive u64 residual -> x_mid */
        enc_gemm_nt(enc, ctx, a->attn_O, 0U, Wbuf, lb + pl->loff_wo, a->x_mid, 0U, N, d, d, sh_wo, 0U);
        enc_vec_add(enc, ctx, a->x_in, a->x_mid, a->x_mid, N * d);

        /* 5. B-Tap Half-One Causal Temporal Re-Entry -> H_prev (or direct Pre-LN FFN when no_reentry != 0) */
        if (cfg.no_reentry == 0U) {
            uint32_t rcfg[4] = {B_seq, T, d, 1U};
            [enc setComputePipelineState:ctx->reentry_fwd];
            [enc setBuffer:a->x_mid offset:0U atIndex:0U];
            [enc setBuffer:a->H_prev offset:0U atIndex:1U];
            [enc setBytes:rcfg length:sizeof(rcfg) atIndex:2U];
            [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
            [enc setBuffer:mb->doc_start offset:0U atIndex:4U];
            [enc dispatchThreads:MTLSizeMake(d, T, B_seq) threadsPerThreadgroup:MTLSizeMake((d < 64U) ? d : 64U, 1U, 1U)];
            enc_halfone_blend(enc, ctx, a->x_mid, a->H_prev, a->f1_in, N * d);
            enc_norm_fwd(enc, ctx, a->f1_in, Wbuf, lb + pl->loff_g2, a->f1_n2, a->f1_n2_raw, a->f1_n2_sabs, N, d, use_rms);
        } else {
            enc_norm_fwd(enc, ctx, a->x_mid, Wbuf, lb + pl->loff_g2, a->f1_n2, a->f1_n2_raw, a->f1_n2_sabs, N, d, use_rms);
        }
        enc_gemm_nt(enc, ctx, a->f1_n2, 0U, Wbuf, lb + pl->loff_wg, a->f1_gate, 0U, N, df, d, sh_lin, 0U);
        enc_gemm_nt_reuseA(enc, ctx, a->f1_n2, 0U, Wbuf, lb + pl->loff_wu, a->f1_up, 0U, N, df, d, sh_lin, 0U);
        {
            uint32_t gn = N * df;
            [enc setBuffer:a->f1_gate offset:0U atIndex:0U];
            [enc setBuffer:a->f1_up offset:0U atIndex:1U];
            [enc setBuffer:a->f1_glu offset:0U atIndex:2U];
            [enc setBytes:&gn length:sizeof(gn) atIndex:3U];
            [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
            enc_1d(enc, pso_glu_fwd, gn);
        }
        if (ctx->use_pos16 == 2U || ctx->use_pos16 == 3U) {
            enc_gemm_nt_b24(enc, ctx, a->f1_glu, 0U, Wbuf, lb + pl->loff_wd, a->z1, 0U, N, d, df, sh_wd, 0U);
        } else {
            enc_gemm_nt(enc, ctx, a->f1_glu, 0U, Wbuf, lb + pl->loff_wd, a->z1, 0U, N, d, df, sh_wd, 0U);
        }

        if (cfg.ffn_acts == 1U) {
            /* 1-Act Fast Fold-GLU FFN Closure: next_x = x_mid + z1 */
            enc_vec_add(enc, ctx, a->x_mid, a->z1, next_x, N * d);
        } else {
            /* Act 2 (exact same tied weights!): m2 = halfOne(x_mid, z1), f2_in = halfOne(m2, H_prev) -> z2_raw -> z2 = halfOne(z1, z2_raw) */
            enc_halfone_blend(enc, ctx, a->x_mid, a->z1, a->m2, N * d);
            if (cfg.no_reentry == 0U) {
                enc_halfone_blend(enc, ctx, a->m2, a->H_prev, a->f2_in, N * d);
                enc_norm_fwd(enc, ctx, a->f2_in, Wbuf, lb + pl->loff_g2, a->f2_n2, a->f2_n2_raw, a->f2_n2_sabs, N, d, use_rms);
            } else {
                enc_norm_fwd(enc, ctx, a->m2, Wbuf, lb + pl->loff_g2, a->f2_n2, a->f2_n2_raw, a->f2_n2_sabs, N, d, use_rms);
            }
            enc_gemm_nt(enc, ctx, a->f2_n2, 0U, Wbuf, lb + pl->loff_wg, a->f2_gate, 0U, N, df, d, sh_lin, 0U);
            enc_gemm_nt_reuseA(enc, ctx, a->f2_n2, 0U, Wbuf, lb + pl->loff_wu, a->f2_up, 0U, N, df, d, sh_lin, 0U);
            {
                uint32_t gn = N * df;
                [enc setBuffer:a->f2_gate offset:0U atIndex:0U];
                [enc setBuffer:a->f2_up offset:0U atIndex:1U];
                [enc setBuffer:a->f2_glu offset:0U atIndex:2U];
                [enc setBytes:&gn length:sizeof(gn) atIndex:3U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
                enc_1d(enc, pso_glu_fwd, gn);
            }
            if (ctx->use_pos16 == 2U || ctx->use_pos16 == 3U) {
                enc_gemm_nt_b24(enc, ctx, a->f2_glu, 0U, Wbuf, lb + pl->loff_wd, a->z2_raw, 0U, N, d, df, sh_wd, 0U);
            } else {
                enc_gemm_nt(enc, ctx, a->f2_glu, 0U, Wbuf, lb + pl->loff_wd, a->z2_raw, 0U, N, d, df, sh_wd, 0U);
            }
            enc_halfone_blend(enc, ctx, a->z1, a->z2_raw, a->z2, N * d);

            /* 7. Additive u64 residual -> next_x */
            enc_vec_add(enc, ctx, a->x_mid, a->z2, next_x, N * d);
        }
    }

    /* Final Pre-LN (unit-fixed gf=1 when fixed_gf != 0) + Output Head Logits + Range-Reduced Q40 Surprisal */
    enc_norm_fwd(enc, ctx, mb->x_final, (fixed_gf != 0U) ? mb->ones_d : Wbuf, (fixed_gf != 0U) ? 0U : pl->off_gf,
                 mb->nf_out, mb->nf_raw, mb->nf_sabs, N, d, use_rms);
    enc_gemm_nt(enc, ctx, mb->nf_out, 0U, Wbuf, pl->off_Wout, mb->logits, 0U, N, cfg.V, d, cfg.logit_shift, 0U);
    {
        uint32_t lcfg[3] = {N, cfg.V, compute_grad};
        [enc setComputePipelineState:ctx->loss_grad_tg];
        [enc setBuffer:mb->logits offset:0U atIndex:0U];
        [enc setBuffer:mb->targets_buf offset:0U atIndex:1U];
        [enc setBuffer:mb->dlogits offset:0U atIndex:2U];
        [enc setBuffer:mb->loss_lo offset:0U atIndex:3U];
        [enc setBuffer:mb->loss_hi offset:0U atIndex:4U];
        [enc setBytes:lcfg length:sizeof(lcfg) atIndex:5U];
        [enc setBuffer:ctx->err_buf offset:0U atIndex:6U];
        [enc dispatchThreadgroups:MTLSizeMake(N, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(256U, 1U, 1U)];
    }

    [enc endEncoding];
    [cb commit];
    [cb waitUntilCompleted];

    /* Exact unsigned average Q40 surprisal across all N tokens */
    uint64_t *lo = (uint64_t *)[mb->loss_lo contents];
    uint64_t *hi = (uint64_t *)[mb->loss_hi contents];
    uint64_t sum_lo = 0ULL;
    uint64_t sum_hi = 0ULL;
    for (uint32_t i = 0U; i < N; ++i) {
        sum_lo += lo[i];
        sum_hi += hi[i];
    }
    *out_lo = sum_lo / (uint64_t)N;
    *out_hi = (sum_hi + (uint64_t)N - 1ULL) / (uint64_t)N;
}

/* Full Exact Global C^1 Reverse-Mode Adjoint Pass (accumulates into `mb->G`) */
static void run_backward(MetalCtx *ctx, ModelBuffers *mb, uint32_t zero_grad_first) {
    ModelCfg cfg = mb->cfg;
    const ParamLayout *pl = &mb->pl;
    uint32_t B_seq = mb->B_seq;
    uint32_t T = cfg.T;
    uint32_t N = mb->N_tok;
    uint32_t d = cfg.d;
    uint32_t df = cfg.d_ffn;
    uint32_t H = cfg.H;
    uint32_t dh = d / H;
    uint32_t use_rms = (cfg.v21_flags & 1U);
    uint32_t use_swiglu = (cfg.v21_flags & 2U);
    uint32_t uncrushed = (cfg.v21_flags & 4U);
    uint32_t fixed_gf = (cfg.v21_flags & 8U);
    uint32_t sh_lin = (cfg.arch_mode >= 1U) ? half_depth_shift(d) : 0U;
    uint32_t sh_wo  = (cfg.arch_mode >= 1U) ? (half_depth_shift(d) + ((uncrushed != 0U) ? 0U : residual_depth_shift(cfg.L))) : 0U;
    uint32_t sh_wd  = (cfg.arch_mode >= 1U) ? (half_depth_shift(df) + ((uncrushed != 0U) ? 0U : residual_depth_shift(cfg.L))) : 0U;
    id<MTLComputePipelineState> pso_glu_bwd = (use_swiglu != 0U) ? ctx->fold_swiglu_bwd : ((cfg.arch_mode >= 1U) ? ctx->fold_glu_bwd : ctx->glu_bwd);

    build_embed_csr(mb);

    id<MTLCommandBuffer> cb = [ctx->queue commandBuffer];
    id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];

    if (zero_grad_first != 0U) {
        enc_zero(enc, ctx, mb->G, (uint32_t)pl->total_params);
    }

    /* Output head backward: exact B=24 preserves zero-sum probability mass across all V=2,623 non-target entries! */
    enc_gemm_nn_b24(enc, ctx, mb->dlogits, 0U, mb->W, pl->off_Wout, mb->dn_tmp, 0U, N, d, cfg.V, cfg.logit_shift, 0U);
    enc_gemm_tn_b24(enc, ctx, mb->dlogits, 0U, mb->nf_out, 0U, mb->G, pl->off_Wout, N, cfg.V, d, cfg.logit_shift, 1U);

    /* Final Pre-LN backward -> mb->dx (skip dgamma when fixed_gf != 0) */
    enc_norm_bwd(enc, ctx, mb->dn_tmp, mb->nf_raw,
                 (fixed_gf != 0U) ? mb->ones_d : mb->W, (fixed_gf != 0U) ? 0U : pl->off_gf, mb->nf_sabs,
                 mb->dx, mb->dg_row, mb->G, pl->off_gf, N, d, use_rms, (fixed_gf != 0U) ? 0U : 1U);

    for (uint32_t rev = 0U; rev < cfg.L; ++rev) {
        uint32_t l = (cfg.L - 1U) - rev;
        LayerActs *a = &mb->acts[l];
        size_t lb = pl->layer_base[l];

        /* x_next = x_mid + z => dx_mid = dx */
        {
            uint32_t nd = N * d;
            [enc setBuffer:mb->dx offset:0U atIndex:0U];
            [enc setBuffer:mb->dx_mid offset:0U atIndex:1U];
            [enc setBytes:&nd length:sizeof(nd) atIndex:2U];
            enc_1d(enc, ctx->copy_u64, nd);
        }
        enc_zero(enc, ctx, mb->dH, N * d);

        if (cfg.ffn_acts == 1U) {
            /* 1-Act FFN backward: next_x = x_mid + z1 => dz1 = dx */
            uint32_t nd = N * d;
            [enc setBuffer:mb->dx offset:0U atIndex:0U];
            [enc setBuffer:mb->dz1 offset:0U atIndex:1U];
            [enc setBytes:&nd length:sizeof(nd) atIndex:2U];
            enc_1d(enc, ctx->copy_u64, nd);
        } else {
            /* z2 = halfOne(z1, z2_raw) => dz1 = (1/2) dx, dz2_raw = (1/2) dx */
            enc_zero(enc, ctx, mb->dz1, N * d);
            enc_zero(enc, ctx, mb->dz2_raw, N * d);
            enc_add_half(enc, ctx, mb->dx, mb->dz1, N * d);
            enc_add_half(enc, ctx, mb->dx, mb->dz2_raw, N * d);

            /* Act 2 backward (tied weights!): dz2_raw -> W_down -> GLU -> W_gate/W_up -> Norm2 -> df2_in */
            if (ctx->use_pos16 == 2U || ctx->use_pos16 == 3U) {
                enc_gemm_nn_b24(enc, ctx, mb->dz2_raw, 0U, mb->W, lb + pl->loff_wd, mb->df_glu, 0U, N, df, d, sh_wd, 0U);
            } else {
                enc_gemm_nn(enc, ctx, mb->dz2_raw, 0U, mb->W, lb + pl->loff_wd, mb->df_glu, 0U, N, df, d, sh_wd, 0U);
            }
            if (ctx->use_pos16 >= 2U) {
                enc_gemm_tn_b24(enc, ctx, mb->dz2_raw, 0U, a->f2_glu, 0U, mb->G, lb + pl->loff_wd, N, d, df, sh_wd, 1U);
            } else {
                enc_gemm_tn(enc, ctx, mb->dz2_raw, 0U, a->f2_glu, 0U, mb->G, lb + pl->loff_wd, N, d, df, sh_wd, 1U);
            }
            {
                uint32_t gn = N * df;
                [enc setBuffer:mb->df_glu offset:0U atIndex:0U];
                [enc setBuffer:a->f2_gate offset:0U atIndex:1U];
                [enc setBuffer:a->f2_up offset:0U atIndex:2U];
                [enc setBuffer:mb->df_gate offset:0U atIndex:3U];
                [enc setBuffer:mb->df_up offset:0U atIndex:4U];
                [enc setBytes:&gn length:sizeof(gn) atIndex:5U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:6U];
                enc_1d(enc, pso_glu_bwd, gn);
            }
            if (ctx->use_pos16 == 3U) {
                enc_gemm_nn_b24(enc, ctx, mb->df_gate, 0U, mb->W, lb + pl->loff_wg, mb->dn_tmp, 0U, N, d, df, sh_lin, 0U);
                enc_gemm_nn_b24(enc, ctx, mb->df_up, 0U, mb->W, lb + pl->loff_wu, mb->dn_tmp, 0U, N, d, df, sh_lin, 1U);
                enc_gemm_tn_b24(enc, ctx, mb->df_gate, 0U, a->f2_n2, 0U, mb->G, lb + pl->loff_wg, N, df, d, sh_lin, 1U);
                enc_gemm_tn_b24(enc, ctx, mb->df_up, 0U, a->f2_n2, 0U, mb->G, lb + pl->loff_wu, N, df, d, sh_lin, 1U);
            } else {
                enc_gemm_nn(enc, ctx, mb->df_gate, 0U, mb->W, lb + pl->loff_wg, mb->dn_tmp, 0U, N, d, df, sh_lin, 0U);
                enc_gemm_nn(enc, ctx, mb->df_up, 0U, mb->W, lb + pl->loff_wu, mb->dn_tmp, 0U, N, d, df, sh_lin, 1U);
                enc_gemm_tn(enc, ctx, mb->df_gate, 0U, a->f2_n2, 0U, mb->G, lb + pl->loff_wg, N, df, d, sh_lin, 1U);
                enc_gemm_tn_reuseB(enc, ctx, mb->df_up, 0U, a->f2_n2, 0U, mb->G, lb + pl->loff_wu, N, df, d, sh_lin, 1U);
            }
            enc_norm_bwd(enc, ctx, mb->dn_tmp, a->f2_n2_raw, mb->W, lb + pl->loff_g2, a->f2_n2_sabs,
                         mb->df_in, mb->dg_row, mb->G, lb + pl->loff_g2, N, d, use_rms, 1U);

            if (cfg.no_reentry == 0U) {
                /* f2_in = halfOne(m2, H_prev) => dm2 = (1/2) df_in, dH += (1/2) df_in */
                enc_zero(enc, ctx, mb->dm2, N * d);
                enc_add_half(enc, ctx, mb->df_in, mb->dm2, N * d);
                enc_add_half(enc, ctx, mb->df_in, mb->dH, N * d);
                enc_add_half(enc, ctx, mb->dm2, mb->dx_mid, N * d);
                enc_add_half(enc, ctx, mb->dm2, mb->dz1, N * d);
            } else {
                /* f2_in = m2 = halfOne(x_mid, z1) => dx_mid += (1/2) df_in, dz1 += (1/2) df_in */
                enc_add_half(enc, ctx, mb->df_in, mb->dx_mid, N * d);
                enc_add_half(enc, ctx, mb->df_in, mb->dz1, N * d);
            }
        }

        /* Act 1 backward: dz1 -> W_down -> GLU -> W_gate/W_up -> Norm2 -> df1_in */
        if (ctx->use_pos16 == 2U || ctx->use_pos16 == 3U) {
            enc_gemm_nn_b24(enc, ctx, mb->dz1, 0U, mb->W, lb + pl->loff_wd, mb->df_glu, 0U, N, df, d, sh_wd, 0U);
        } else {
            enc_gemm_nn(enc, ctx, mb->dz1, 0U, mb->W, lb + pl->loff_wd, mb->df_glu, 0U, N, df, d, sh_wd, 0U);
        }
        if (ctx->use_pos16 >= 2U) {
            enc_gemm_tn_b24(enc, ctx, mb->dz1, 0U, a->f1_glu, 0U, mb->G, lb + pl->loff_wd, N, d, df, sh_wd, 1U);
        } else {
            enc_gemm_tn(enc, ctx, mb->dz1, 0U, a->f1_glu, 0U, mb->G, lb + pl->loff_wd, N, d, df, sh_wd, 1U);
        }
        {
            uint32_t gn = N * df;
            [enc setBuffer:mb->df_glu offset:0U atIndex:0U];
            [enc setBuffer:a->f1_gate offset:0U atIndex:1U];
            [enc setBuffer:a->f1_up offset:0U atIndex:2U];
            [enc setBuffer:mb->df_gate offset:0U atIndex:3U];
            [enc setBuffer:mb->df_up offset:0U atIndex:4U];
            [enc setBytes:&gn length:sizeof(gn) atIndex:5U];
            [enc setBuffer:ctx->err_buf offset:0U atIndex:6U];
            enc_1d(enc, pso_glu_bwd, gn);
        }
        if (ctx->use_pos16 == 3U) {
            enc_gemm_nn_b24(enc, ctx, mb->df_gate, 0U, mb->W, lb + pl->loff_wg, mb->dn_tmp, 0U, N, d, df, sh_lin, 0U);
            enc_gemm_nn_b24(enc, ctx, mb->df_up, 0U, mb->W, lb + pl->loff_wu, mb->dn_tmp, 0U, N, d, df, sh_lin, 1U);
            enc_gemm_tn_b24(enc, ctx, mb->df_gate, 0U, a->f1_n2, 0U, mb->G, lb + pl->loff_wg, N, df, d, sh_lin, 1U);
            enc_gemm_tn_b24(enc, ctx, mb->df_up, 0U, a->f1_n2, 0U, mb->G, lb + pl->loff_wu, N, df, d, sh_lin, 1U);
        } else {
            enc_gemm_nn(enc, ctx, mb->df_gate, 0U, mb->W, lb + pl->loff_wg, mb->dn_tmp, 0U, N, d, df, sh_lin, 0U);
            enc_gemm_nn(enc, ctx, mb->df_up, 0U, mb->W, lb + pl->loff_wu, mb->dn_tmp, 0U, N, d, df, sh_lin, 1U);
            enc_gemm_tn(enc, ctx, mb->df_gate, 0U, a->f1_n2, 0U, mb->G, lb + pl->loff_wg, N, df, d, sh_lin, 1U);
            enc_gemm_tn_reuseB(enc, ctx, mb->df_up, 0U, a->f1_n2, 0U, mb->G, lb + pl->loff_wu, N, df, d, sh_lin, 1U);
        }
        enc_norm_bwd(enc, ctx, mb->dn_tmp, a->f1_n2_raw, mb->W, lb + pl->loff_g2, a->f1_n2_sabs,
                     mb->df_in, mb->dg_row, mb->G, lb + pl->loff_g2, N, d, use_rms, 1U);

        if (cfg.no_reentry == 0U) {
            /* f1_in = halfOne(x_mid, H_prev) => dx_mid += (1/2) df_in, dH += (1/2) df_in */
            enc_add_half(enc, ctx, mb->df_in, mb->dx_mid, N * d);
            enc_add_half(enc, ctx, mb->df_in, mb->dH, N * d);

            /* Reverse B-tap Half-One re-entry scan: dH -> dx_mid += reverseScan(dH) */
            uint32_t rcfg[4] = {B_seq, T, d, 1U};
            [enc setComputePipelineState:ctx->reentry_bwd];
            [enc setBuffer:mb->dH offset:0U atIndex:0U];
            [enc setBuffer:mb->dx_mid offset:0U atIndex:1U];
            [enc setBytes:rcfg length:sizeof(rcfg) atIndex:2U];
            [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
            [enc setBuffer:mb->doc_start offset:0U atIndex:4U];
            [enc dispatchThreads:MTLSizeMake(d, T, B_seq) threadsPerThreadgroup:MTLSizeMake((d < 64U) ? d : 64U, 1U, 1U)];
        } else {
            /* Direct Pre-LN FFN: f1_in = x_mid => dx_mid += df_in */
            enc_vec_add(enc, ctx, mb->dx_mid, mb->df_in, mb->dx_mid, N * d);
        }

        /* Attention W_O backward: dx_mid -> dO, dW_O */
        enc_gemm_nn(enc, ctx, mb->dx_mid, 0U, mb->W, lb + pl->loff_wo, mb->dO, 0U, N, d, d, sh_wo, 0U);
        enc_gemm_tn(enc, ctx, mb->dx_mid, 0U, a->attn_O, 0U, mb->G, lb + pl->loff_wo, N, d, d, sh_wo, 1U);

        /* Global C^1 Causal Attention backward -> dQ, dK, dV */
        if (ctx->use_pos16 != 0U && ctx->use_pos16 != 5U && a->P_u16 != nil && T >= 32U && (T & 31U) == 0U && dh >= 32U && (dh & 31U) == 0U) {
            uint32_t BH = B_seq * H;
            enc_pos16_pack_bthd(enc, ctx, mb->dO, B_seq, T, H, dh, ctx->attn_DO_pos, ctx->attn_sumQ, ctx->attn_metaDO);
            enc_pos16_pack_bthd(enc, ctx, a->V, B_seq, T, H, dh, ctx->attn_V_pos, ctx->attn_sumK, ctx->attn_metaV);
            {
                uint32_t qkcfg[4] = {BH, T, dh, 0U};
                [enc setComputePipelineState:ctx->pos16_attn_qk];
                [enc setBuffer:ctx->attn_DO_pos offset:0U atIndex:0U];
                [enc setBuffer:ctx->attn_V_pos offset:0U atIndex:1U];
                [enc setBuffer:ctx->attn_sumQ offset:0U atIndex:2U];
                [enc setBuffer:ctx->attn_sumK offset:0U atIndex:3U];
                [enc setBuffer:ctx->attn_metaDO offset:0U atIndex:4U];
                [enc setBuffer:ctx->attn_metaV offset:0U atIndex:5U];
                [enc setBuffer:mb->dS_attn offset:0U atIndex:6U];
                [enc setBytes:qkcfg length:sizeof(qkcfg) atIndex:7U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:8U];
                [enc dispatchThreadgroups:MTLSizeMake(T / 32U, T / 32U, BH) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
            }
            {
                uint32_t z = 4U;
                [enc setComputePipelineState:ctx->pos16_zero_meta];
                [enc setBuffer:ctx->attn_metaDS offset:0U atIndex:0U];
                [enc dispatchThreads:MTLSizeMake(z, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(z, 1U, 1U)];
            }
            {
                uint32_t dscfg[3] = {BH, T, H};
                [enc setComputePipelineState:ctx->pos16_attn_ds];
                [enc setBuffer:a->P_attn offset:0U atIndex:0U];
                [enc setBuffer:a->R_attn offset:0U atIndex:1U];
                [enc setBuffer:mb->dS_attn offset:0U atIndex:2U];
                [enc setBuffer:ctx->attn_metaDS offset:0U atIndex:3U];
                [enc setBytes:dscfg length:sizeof(dscfg) atIndex:4U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:5U];
                [enc setBuffer:mb->doc_start offset:0U atIndex:6U];
                [enc dispatchThreadgroups:MTLSizeMake(T, BH, 1U) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
            }
            {
                uint32_t pcfg[2] = {BH, T};
                [enc setComputePipelineState:ctx->pos16_attn_pack_ds];
                [enc setBuffer:mb->dS_attn offset:0U atIndex:0U];
                [enc setBuffer:ctx->attn_metaDS offset:0U atIndex:1U];
                [enc setBuffer:ctx->attn_DS_pos offset:0U atIndex:2U];
                [enc setBytes:pcfg length:sizeof(pcfg) atIndex:3U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:4U];
                [enc dispatchThreadgroups:MTLSizeMake(T, BH, 1U) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
            }
            enc_pos16_pack_bthd(enc, ctx, a->K, B_seq, T, H, dh, ctx->attn_K_pos, ctx->attn_sumK, ctx->attn_metaK);
            {
                uint32_t dqcfg[5] = {B_seq, T, H, dh, cfg.score_shift};
                [enc setComputePipelineState:ctx->pos16_attn_bwd_dq];
                [enc setBuffer:ctx->attn_DS_pos offset:0U atIndex:0U];
                [enc setBuffer:ctx->attn_K_pos offset:0U atIndex:1U];
                [enc setBuffer:ctx->attn_metaDS offset:0U atIndex:2U];
                [enc setBuffer:ctx->attn_metaK offset:0U atIndex:3U];
                [enc setBuffer:mb->dQ offset:0U atIndex:4U];
                [enc setBytes:dqcfg length:sizeof(dqcfg) atIndex:5U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:6U];
                [enc dispatchThreadgroups:MTLSizeMake(dh / 32U, T / 32U, BH) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
            }
            enc_pos16_pack_bthd(enc, ctx, a->Q, B_seq, T, H, dh, ctx->attn_Q_pos, ctx->attn_sumQ, ctx->attn_metaQ);
            {
                uint32_t kvcfg[5] = {B_seq, T, H, dh, cfg.score_shift};
                [enc setComputePipelineState:ctx->pos16_attn_bwd_kv];
                [enc setBuffer:ctx->attn_DS_pos offset:0U atIndex:0U];
                [enc setBuffer:a->P_u16 offset:0U atIndex:1U];
                [enc setBuffer:ctx->attn_Q_pos offset:0U atIndex:2U];
                [enc setBuffer:ctx->attn_DO_pos offset:0U atIndex:3U];
                [enc setBuffer:ctx->attn_metaDS offset:0U atIndex:4U];
                [enc setBuffer:ctx->attn_metaQ offset:0U atIndex:5U];
                [enc setBuffer:ctx->attn_metaDO offset:0U atIndex:6U];
                [enc setBuffer:mb->dK offset:0U atIndex:7U];
                [enc setBuffer:mb->dV offset:0U atIndex:8U];
                [enc setBytes:kvcfg length:sizeof(kvcfg) atIndex:9U];
                [enc setBuffer:ctx->err_buf offset:0U atIndex:10U];
                [enc dispatchThreadgroups:MTLSizeMake(dh / 32U, T / 32U, BH) threadsPerThreadgroup:MTLSizeMake(16U, 16U, 1U)];
            }
        } else {
            uint32_t acfg[5] = {B_seq, T, H, dh, cfg.score_shift};
            [enc setComputePipelineState:ctx->attn_bwd_q];
            [enc setBuffer:a->Q offset:0U atIndex:0U];
            [enc setBuffer:a->K offset:0U atIndex:1U];
            [enc setBuffer:a->V offset:0U atIndex:2U];
            [enc setBuffer:mb->dO offset:0U atIndex:3U];
            [enc setBuffer:a->P_attn offset:0U atIndex:4U];
            [enc setBuffer:a->R_attn offset:0U atIndex:5U];
            [enc setBuffer:mb->dS_attn offset:0U atIndex:6U];
            [enc setBuffer:mb->dQ offset:0U atIndex:7U];
            [enc setBytes:acfg length:sizeof(acfg) atIndex:8U];
            [enc setBuffer:ctx->err_buf offset:0U atIndex:9U];
            [enc setBuffer:mb->doc_start offset:0U atIndex:10U];
            [enc dispatchThreadgroups:MTLSizeMake(T, H, B_seq) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];

            [enc setComputePipelineState:ctx->attn_bwd_kv];
            [enc setBuffer:a->Q offset:0U atIndex:0U];
            [enc setBuffer:mb->dO offset:0U atIndex:1U];
            [enc setBuffer:a->P_attn offset:0U atIndex:2U];
            [enc setBuffer:mb->dS_attn offset:0U atIndex:3U];
            [enc setBuffer:mb->dK offset:0U atIndex:4U];
            [enc setBuffer:mb->dV offset:0U atIndex:5U];
            [enc setBytes:acfg length:sizeof(acfg) atIndex:6U];
            [enc setBuffer:ctx->err_buf offset:0U atIndex:7U];
            [enc dispatchThreads:MTLSizeMake(dh, T, B_seq * H) threadsPerThreadgroup:MTLSizeMake((dh < 64U) ? dh : 64U, 1U, 1U)];
        }

        /* Inverse rational-pi ComplexFibre phase rotation + Per-Head L_1 QK-Norm backward on dQ, dK */
        enc_phase_rot(enc, ctx, mb->dQ, mb->phase_lut, B_seq, T, H, dh, 1U);
        enc_phase_rot(enc, ctx, mb->dK, mb->phase_lut, B_seq, T, H, dh, 1U);
        {
            uint32_t qkcfg[2] = {N * H, dh};
            [enc setComputePipelineState:(use_rms != 0U) ? ctx->rms_norm_bwd : ctx->l1_norm_bwd];
            [enc setBuffer:mb->dQ offset:0U atIndex:0U];
            [enc setBuffer:a->Q_raw offset:0U atIndex:1U];
            [enc setBuffer:mb->ones_dh offset:0U atIndex:2U];
            [enc setBuffer:a->Q_sabs offset:0U atIndex:3U];
            [enc setBuffer:mb->dQ_pre offset:0U atIndex:4U];
            [enc setBuffer:mb->dg_row offset:0U atIndex:5U]; /* unused dummy (fixed unit gamma) */
            [enc setBytes:qkcfg length:sizeof(qkcfg) atIndex:6U];
            [enc setBuffer:ctx->err_buf offset:0U atIndex:7U];
            [enc dispatchThreadgroups:MTLSizeMake(N * H, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];

            [enc setBuffer:mb->dK offset:0U atIndex:0U];
            [enc setBuffer:a->K_raw offset:0U atIndex:1U];
            [enc setBuffer:mb->ones_dh offset:0U atIndex:2U];
            [enc setBuffer:a->K_sabs offset:0U atIndex:3U];
            [enc setBuffer:mb->dK_pre offset:0U atIndex:4U];
            [enc setBuffer:mb->dg_row offset:0U atIndex:5U];
            [enc setBytes:qkcfg length:sizeof(qkcfg) atIndex:6U];
            [enc setBuffer:ctx->err_buf offset:0U atIndex:7U];
            [enc dispatchThreadgroups:MTLSizeMake(N * H, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
        }

        /* Q, K, V projections backward -> dn_tmp, dW_Q, dW_K, dW_V */
        enc_gemm_nn(enc, ctx, mb->dQ_pre, 0U, mb->W, lb + pl->loff_wq, mb->dn_tmp, 0U, N, d, d, sh_lin, 0U);
        enc_gemm_nn(enc, ctx, mb->dK_pre, 0U, mb->W, lb + pl->loff_wk, mb->dn_tmp, 0U, N, d, d, sh_lin, 1U);
        enc_gemm_nn(enc, ctx, mb->dV, 0U, mb->W, lb + pl->loff_wv, mb->dn_tmp, 0U, N, d, d, sh_lin, 1U);
        enc_gemm_tn(enc, ctx, mb->dQ_pre, 0U, a->n1, 0U, mb->G, lb + pl->loff_wq, N, d, d, sh_lin, 1U);
        enc_gemm_tn_reuseB(enc, ctx, mb->dK_pre, 0U, a->n1, 0U, mb->G, lb + pl->loff_wk, N, d, d, sh_lin, 1U);
        enc_gemm_tn_reuseB(enc, ctx, mb->dV, 0U, a->n1, 0U, mb->G, lb + pl->loff_wv, N, d, d, sh_lin, 1U);

        /* Pre-LN 1 backward -> mb->dx, then add residual dx_mid! */
        enc_norm_bwd(enc, ctx, mb->dn_tmp, a->n1_raw, mb->W, lb + pl->loff_g1, a->n1_sabs,
                     mb->dx, mb->dg_row, mb->G, lb + pl->loff_g1, N, d, use_rms, 1U);
        enc_vec_add(enc, ctx, mb->dx, mb->dx_mid, mb->dx, N * d);
    }

    /* Embedding scatter backward into tied dE */
    {
        uint32_t ecfg[2] = {cfg.V, d};
        [enc setComputePipelineState:ctx->embed_bwd_idx];
        [enc setBuffer:mb->occ_start offset:0U atIndex:0U];
        [enc setBuffer:mb->occ_pos offset:0U atIndex:1U];
        [enc setBuffer:mb->dx offset:0U atIndex:2U];
        [enc setBuffer:mb->G offset:pl->off_E * sizeof(uint64_t) atIndex:3U];
        [enc setBytes:ecfg length:sizeof(ecfg) atIndex:4U];
        [enc setBuffer:ctx->err_buf offset:0U atIndex:5U];
        [enc dispatchThreads:MTLSizeMake(d, cfg.V, 1U) threadsPerThreadgroup:MTLSizeMake((d < 64U) ? d : 64U, 1U, 1U)];
    }

    [enc endEncoding];
    [cb commit];
    [cb waitUntilCompleted];
}

/* Compute exact L1-EMA direction + adaptive strict-descent restart (`<G, -D> > 0`) */
static uint32_t compute_optimizer_direction(MetalCtx *ctx, ModelBuffers *mb, uint32_t step_num) {
    uint32_t P = (uint32_t)mb->pl.total_params;
    uint32_t cfg[6] = {P, mb->cfg.opt_mode, mb->cfg.k1, mb->cfg.k2, step_num, 0U};

    id<MTLCommandBuffer> cb = [ctx->queue commandBuffer];
    id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
    [enc setBuffer:mb->G offset:0U atIndex:0U];
    [enc setBuffer:mb->M_opt offset:0U atIndex:1U];
    [enc setBuffer:mb->S_opt offset:0U atIndex:2U];
    [enc setBuffer:mb->D_opt offset:0U atIndex:3U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:4U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:5U];
    enc_1d(enc, ctx->l1_ema_dir, P);

    /* Exact spectral directional alignment check `<-G, D / 2^param_shift> > 0` */
    [enc setComputePipelineState:ctx->dot_align];
    [enc setBuffer:mb->G offset:0U atIndex:0U];
    [enc setBuffer:mb->D_opt offset:0U atIndex:1U];
    [enc setBuffer:mb->param_shifts offset:0U atIndex:2U];
    [enc setBuffer:mb->align_blocks offset:0U atIndex:3U];
    [enc setBytes:&P length:sizeof(P) atIndex:4U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:5U];
    [enc dispatchThreadgroups:MTLSizeMake(256U, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(256U, 1U, 1U)];
    [enc endEncoding];
    [cb commit];
    [cb waitUntilCompleted];

    /* Sum 256 block accumulators on host in exact unsigned 128-bit */
    uint64_t *ab = (uint64_t *)[mb->align_blocks contents];
    __uint128_t held = 0U;
    __uint128_t ret = 0U;
    for (uint32_t b = 0U; b < 256U; ++b) {
        held += (((__uint128_t)ab[b * 4U + 1U]) << 64U) | (__uint128_t)ab[b * 4U + 0U];
        ret  += (((__uint128_t)ab[b * 4U + 3U]) << 64U) | (__uint128_t)ab[b * 4U + 2U];
    }
    if (held > ret) {
        return 0U; /* Momentum direction is strictly descending! */
    }
    /* Adaptive strict-descent restart: D_i = -g_i / s_i (provably `<G, -D> > 0`) */
    cfg[5] = 1U;
    id<MTLCommandBuffer> cb2 = [ctx->queue commandBuffer];
    id<MTLComputeCommandEncoder> enc2 = [cb2 computeCommandEncoder];
    [enc2 setBuffer:mb->G offset:0U atIndex:0U];
    [enc2 setBuffer:mb->M_opt offset:0U atIndex:1U];
    [enc2 setBuffer:mb->S_opt offset:0U atIndex:2U];
    [enc2 setBuffer:mb->D_opt offset:0U atIndex:3U];
    [enc2 setBytes:cfg length:sizeof(cfg) atIndex:4U];
    [enc2 setBuffer:ctx->err_buf offset:0U atIndex:5U];
    enc_1d(enc2, ctx->l1_ema_dir, P);
    [enc2 endEncoding];
    [cb2 commit];
    [cb2 waitUntilCompleted];
    return 1U;
}

static void apply_candidate_step(MetalCtx *ctx, ModelBuffers *mb, id<MTLBuffer> W_dst, uint32_t k_shift) {
    uint32_t P = (uint32_t)mb->pl.total_params;
    uint32_t cfg[3] = {P, k_shift, mb->cfg.wd_off};
    id<MTLCommandBuffer> cb = [ctx->queue commandBuffer];
    id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
    [enc setBuffer:mb->W offset:0U atIndex:0U];
    [enc setBuffer:mb->D_opt offset:0U atIndex:1U];
    [enc setBuffer:W_dst offset:0U atIndex:2U];
    [enc setBuffer:mb->param_shifts offset:0U atIndex:3U];
    [enc setBytes:cfg length:sizeof(cfg) atIndex:4U];
    [enc setBuffer:ctx->err_buf offset:0U atIndex:5U];
    enc_1d(enc, ctx->apply_step, P);
    [enc endEncoding];
    [cb commit];
    [cb waitUntilCompleted];
}

/* Load a micro-batch of `B_seq` aligned sequences of length `T` (`tokens` and next-token `targets`) */
static void load_batch_from_stream(ModelBuffers *mb, const uint32_t *stream, size_t stream_len, uint64_t seq_cursor) {
    uint32_t *toks = (uint32_t *)[mb->tokens_buf contents];
    uint32_t *tgts = (uint32_t *)[mb->targets_buf contents];
    uint32_t T = mb->cfg.T;
    size_t num_seqs = (stream_len > (size_t)T) ? ((stream_len - 1U) / (size_t)T) : 1U;
    for (uint32_t b = 0U; b < mb->B_seq; ++b) {
        size_t sidx = (size_t)((seq_cursor + (uint64_t)b) % (uint64_t)num_seqs);
        size_t pos = sidx * (size_t)T;
        for (uint32_t t = 0U; t < T; ++t) {
            toks[(size_t)b * T + t] = stream[pos + t];
            tgts[(size_t)b * T + t] = stream[pos + t + 1U];
        }
    }
}

/* Streaming 4 MiB chunk writer (zero 2 GiB NSMutableData RAM leak, zero monolithic write() hang on exFAT!) */
static void stream_write_buf(FILE *fp, const uint8_t *src, size_t total) {
    size_t off = 0U;
    size_t chunk = (size_t)4U * 1024U * 1024U;
    while (off < total) {
        size_t n = (total - off > chunk) ? chunk : (total - off);
        if (fwrite(src + off, 1U, n, fp) != n) break;
        off += n;
    }
}

/* Save / Load pure-unsigned binary checkpoint */
static void save_checkpoint(NSString *path, ModelBuffers *mb, uint32_t step_num, uint32_t k_star) {
    uint64_t hdr[16];
    memset(hdr, 0, sizeof(hdr));
    hdr[0] = U2_MAGIC;
    hdr[1] = mb->cfg.d;
    hdr[2] = mb->cfg.L;
    hdr[3] = mb->cfg.H;
    hdr[4] = mb->cfg.d_ffn;
    hdr[5] = mb->cfg.T;
    hdr[6] = mb->cfg.V;
    hdr[7] = mb->cfg.score_shift;
    hdr[8] = mb->cfg.logit_shift;
    hdr[9] = (uint64_t)(mb->cfg.opt_mode & 0xFFU)
           | ((uint64_t)(mb->cfg.arch_mode & 0xFFU) << 8U)
           | ((uint64_t)((mb->cfg.ffn_acts == 1U) ? 1U : 0U) << 16U)
           | ((uint64_t)(mb->cfg.wd_off & 0xFFU) << 24U)
           | ((uint64_t)(mb->cfg.doc_iso & 0xFFU) << 32U)
           | ((uint64_t)(mb->cfg.no_reentry & 0xFFU) << 40U)
           | ((uint64_t)(mb->cfg.v21_flags & 0xFFU) << 48U);
    hdr[10] = mb->cfg.k1;
    hdr[11] = mb->cfg.k2;
    hdr[12] = step_num;
    hdr[13] = k_star;
    hdr[14] = (uint64_t)mb->pl.total_params;
    hdr[15] = (uint64_t)mb->cfg.step_policy;
    size_t bytes = mb->pl.total_params * sizeof(uint64_t);

    @autoreleasepool {
        NSString *tmpPath = [path stringByAppendingString:@".tmp"];
        FILE *fp = fopen([tmpPath fileSystemRepresentation], "wb");
        if (!fp) { write_err([NSString stringWithFormat:@"WARN: fopen failed for %@\n", tmpPath]); return; }
        fwrite(hdr, 1U, sizeof(hdr), fp);
        stream_write_buf(fp, (const uint8_t *)[mb->W contents], bytes);
        stream_write_buf(fp, (const uint8_t *)[mb->M_opt contents], bytes);
        stream_write_buf(fp, (const uint8_t *)[mb->S_opt contents], bytes);
        fflush(fp);
        fclose(fp);
        rename([tmpPath fileSystemRepresentation], [path fileSystemRepresentation]);
    }
}

static BOOL load_checkpoint(NSString *path, ModelCfg *cfg_out, uint32_t *step_out, uint32_t *kstar_out,
                            NSData **payload_out) {
    NSData *data = [NSData dataWithContentsOfFile:path];
    if (!data || [data length] < 16U * sizeof(uint64_t)) return NO;
    const uint64_t *hdr = (const uint64_t *)[data bytes];
    if (hdr[0] != U2_MAGIC) return NO;
    cfg_out->d = (uint32_t)hdr[1];
    cfg_out->L = (uint32_t)hdr[2];
    cfg_out->H = (uint32_t)hdr[3];
    cfg_out->d_ffn = (uint32_t)hdr[4];
    cfg_out->T = (uint32_t)hdr[5];
    cfg_out->V = (uint32_t)hdr[6];
    cfg_out->score_shift = (uint32_t)hdr[7];
    cfg_out->logit_shift = (uint32_t)hdr[8];
    cfg_out->opt_mode = (uint32_t)(hdr[9] & 0xFFULL);
    cfg_out->arch_mode = (uint32_t)((hdr[9] >> 8U) & 0xFFULL);
    cfg_out->ffn_acts = (((hdr[9] >> 16U) & 0xFFULL) == 1ULL) ? 1U : 2U;
    cfg_out->wd_off = (uint32_t)((hdr[9] >> 24U) & 0xFFULL);
    cfg_out->doc_iso = (uint32_t)((hdr[9] >> 32U) & 0xFFULL);
    cfg_out->no_reentry = (uint32_t)((hdr[9] >> 40U) & 0xFFULL);
    cfg_out->v21_flags = (uint32_t)((hdr[9] >> 48U) & 0xFFULL);
    cfg_out->zero_init_proj = 0U;
    cfg_out->k1 = (uint32_t)hdr[10];
    cfg_out->k2 = (uint32_t)hdr[11];
    *step_out = (uint32_t)hdr[12];
    *kstar_out = (uint32_t)hdr[13];
    cfg_out->step_policy = (uint32_t)hdr[15];
    *payload_out = data;
    return YES;
}

/* Exact `UnisonV2.Core.Decode` verbatim suffix-cycle check (zero rep_penalty!) */
static uint32_t find_closed_cycle(const uint32_t *seq, uint32_t len, uint32_t cand) {
    /* Period 1: 4th consecutive identical token (`SelfModelDepth` length 3) */
    if (len >= 3U && seq[len - 1U] == cand && seq[len - 2U] == cand && seq[len - 3U] == cand) {
        return 1U;
    }
    uint32_t next_len = len + 1U;
    uint32_t max_p = next_len / 2U;
    for (uint32_t p = 2U; p <= max_p; ++p) {
        BOOL match = YES;
        for (uint32_t k = 0U; k < p; ++k) {
            uint32_t a = (k == 0U) ? cand : seq[len - k];
            uint32_t idx2 = next_len - 1U - p - k;
            uint32_t b = seq[idx2];
            if (a != b) { match = NO; break; }
        }
        if (match) return p;
    }
    return 0U;
}

/* Full-support deterministic cycle-guarded autoregressive decoding (`UNISON-08`) */
static void run_generate(MetalCtx *ctx, ModelBuffers *mb, const uint32_t *prompt, uint32_t prompt_len,
                         uint32_t max_new, uint32_t eos_id, uint32_t *out_ids, uint32_t *out_len) {
    uint32_t T = mb->cfg.T;
    uint32_t V = mb->cfg.V;
    uint32_t *seq = (uint32_t *)malloc(((size_t)prompt_len + (size_t)max_new + 4U) * sizeof(uint32_t));
    memcpy(seq, prompt, (size_t)prompt_len * sizeof(uint32_t));
    uint32_t cur_len = prompt_len;
    uint32_t gen = 0U;

    for (uint32_t step = 0U; step < max_new; ++step) {
        uint32_t start = (cur_len > T) ? (cur_len - T) : 0U;
        uint32_t ctx_len = cur_len - start;
        uint32_t *toks = (uint32_t *)[mb->tokens_buf contents];
        uint32_t *tgts = (uint32_t *)[mb->targets_buf contents];
        memset(toks, 0, (size_t)mb->N_tok * sizeof(uint32_t));
        memset(tgts, 0, (size_t)mb->N_tok * sizeof(uint32_t));
        for (uint32_t i = 0U; i < ctx_len; ++i) toks[i] = seq[start + i];

        uint64_t dummy_lo = 0ULL; uint64_t dummy_hi = 0ULL;
        run_forward(ctx, mb, mb->W, 0U, &dummy_lo, &dummy_hi);

        /* Compute exact full-support probs for position `ctx_len - 1` */
        uint32_t last_pos = (ctx_len > 0U) ? (ctx_len - 1U) : 0U;
        id<MTLCommandBuffer> cb = [ctx->queue commandBuffer];
        id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
        [enc setComputePipelineState:ctx->last_probs];
        [enc setBuffer:mb->logits offset:(size_t)last_pos * (size_t)V * sizeof(uint64_t) atIndex:0U];
        [enc setBuffer:mb->probs_last offset:0U atIndex:1U];
        [enc setBytes:&V length:sizeof(V) atIndex:2U];
        [enc setBuffer:ctx->err_buf offset:0U atIndex:3U];
        [enc dispatchThreads:MTLSizeMake(1U, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(1U, 1U, 1U)];
        [enc endEncoding];
        [cb commit];
        [cb waitUntilCompleted];

        uint64_t *probs = (uint64_t *)[mb->probs_last contents];
        /* Deterministic full-support argmax (lowest ID on tie) */
        uint32_t raw_id = 0U;
        uint64_t raw_mass = probs[0];
        for (uint32_t v = 1U; v < V; ++v) {
            if (probs[v] > raw_mass) { raw_mass = probs[v]; raw_id = v; }
        }
        uint32_t sel_id = raw_id;
        if (find_closed_cycle(seq, cur_len, raw_id) != 0U) {
            BOOL found = NO;
            uint32_t best_id = 0U;
            uint64_t best_m = 0ULL;
            for (uint32_t v = 0U; v < V; ++v) {
                if (find_closed_cycle(seq, cur_len, v) == 0U) {
                    if (!found || probs[v] > best_m) {
                        found = YES; best_m = probs[v]; best_id = v;
                    }
                }
            }
            if (found) sel_id = best_id;
        }
        seq[cur_len++] = sel_id;
        out_ids[gen++] = sel_id;
        if (sel_id == eos_id) break;
    }
    free(seq);
    *out_len = gen;
}

static uint64_t host_dp64_add(uint64_t wa, uint64_t wb) {
    uint32_t ap = (wa != 0ULL) ? 1U : 0U;
    uint32_t bp = (wb != 0ULL) ? 1U : 0U;
    if (ap == 0U) return wb;
    if (bp == 0U) return wa;
    uint32_t ad = (uint32_t)((wa >> 63U) & 1ULL);
    uint64_t am = wa & U2_MAG64;
    uint32_t bd = (uint32_t)((wb >> 63U) & 1ULL);
    uint64_t bm = wb & U2_MAG64;
    if (ad == bd) {
        uint64_t sm = am + bm;
        return (ad != 0U) ? (U2_SIGN64 | sm) : sm;
    }
    if (am > bm) return (ad != 0U) ? (U2_SIGN64 | (am - bm)) : (am - bm);
    if (bm > am) return (bd != 0U) ? (U2_SIGN64 | (bm - am)) : (bm - am);
    return 0ULL;
}

static uint64_t now_ns(void) {
    static mach_timebase_info_data_t tb = {0U, 0U};
    if (tb.denom == 0U) mach_timebase_info(&tb);
    return (mach_absolute_time() * (uint64_t)tb.numer) / (uint64_t)tb.denom;
}

static NSString *get_arg(NSArray<NSString *> *args, NSString *flag, NSString *defVal) {
    NSUInteger n = [args count];
    for (NSUInteger i = 1U; i + 1U < n; ++i) {
        if ([args[i] isEqualToString:flag]) return args[i + 1U];
    }
    return defVal;
}

static BOOL has_flag(NSArray<NSString *> *args, NSString *flag) {
    for (NSString *a in args) {
        if ([a isEqualToString:flag]) return YES;
    }
    return NO;
}

static uint32_t parse_v21_flags(NSArray<NSString *> *args, uint32_t base_flags) {
    uint32_t f = base_flags;
    if (has_flag(args, @"--rms-norm")) {
        if (parse_u32(get_arg(args, @"--rms-norm", @"0")) != 0U) f |= 1U; else f &= ~1U;
    }
    if (has_flag(args, @"--fold-swiglu")) {
        if (parse_u32(get_arg(args, @"--fold-swiglu", @"0")) != 0U) f |= 2U; else f &= ~2U;
    }
    if (has_flag(args, @"--uncrushed-res")) {
        if (parse_u32(get_arg(args, @"--uncrushed-res", @"0")) != 0U) f |= 4U; else f &= ~4U;
    }
    if (has_flag(args, @"--fixed-gf")) {
        if (parse_u32(get_arg(args, @"--fixed-gf", @"0")) != 0U) f |= 8U; else f &= ~8U;
    }
    return f;
}

int main(void) { /* OS_ABI_ENTRY */
    @autoreleasepool {
        NSArray<NSString *> *args = [[NSProcessInfo processInfo] arguments];
        if ([args count] < 2U) {
            write_err(@"Usage: unison_v2_metal --bench|--train|--eval|--generate|--tier2-slice ...\n");
            return 1U;
        }
        NSString *metalPath = get_arg(args, @"--metal", @"unison_v2/runs/public_20261220/phase2_ablations/phase2.metal");
        NSString *leanBin   = get_arg(args, @"--lean",  @"unison_v2/lean/.build/unison_v2_lean");

        MetalCtx ctx;
        init_metal_ctx(&ctx, metalPath);
        ctx.use_pos16 = parse_u32(get_arg(args, @"--pos16", @"0"));

        if (has_flag(args, @"--bench")) {
            ModelCfg cfg;
            cfg.d     = parse_u32(get_arg(args, @"--d", @"256"));
            cfg.L     = parse_u32(get_arg(args, @"--L", @"4"));
            cfg.H     = parse_u32(get_arg(args, @"--H", @"4"));
            cfg.d_ffn = parse_u32(get_arg(args, @"--d-ffn", [NSString stringWithFormat:@"%u", cfg.d * 2U]));
            cfg.T     = parse_u32(get_arg(args, @"--T", @"256"));
            cfg.V     = parse_u32(get_arg(args, @"--V", @"2048"));
            cfg.score_shift = qk_score_shift(cfg.d / cfg.H);
            cfg.logit_shift = half_depth_shift(cfg.d);
            cfg.opt_mode = 0U;
            cfg.k1 = bit_floor_log2(2U * cfg.L - 1U) + 1U;
            cfg.k2 = 2U * cfg.k1;
            cfg.step_policy = parse_u32(get_arg(args, @"--step-policy", @"1"));
            cfg.arch_mode   = parse_u32(get_arg(args, @"--arch-v2", @"0"));
            cfg.ffn_acts    = parse_u32(get_arg(args, @"--ffn-acts", @"2"));
            cfg.zero_init_proj = parse_u32(get_arg(args, @"--zero-init-proj", @"0"));
            cfg.wd_off      = parse_u32(get_arg(args, @"--wd-off", @"0"));
            cfg.doc_iso     = parse_u32(get_arg(args, @"--doc-iso", @"0"));
            cfg.no_reentry  = parse_u32(get_arg(args, @"--no-reentry", @"0"));
            cfg.v21_flags   = parse_v21_flags(args, (cfg.arch_mode >= 3U) ? 15U : 0U);
            uint32_t B_seq = parse_u32(get_arg(args, @"--B-seq", @"8"));

            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, B_seq, leanBin, &mb);
            uint32_t *toks = (uint32_t *)[mb.tokens_buf contents];
            uint32_t *tgts = (uint32_t *)[mb.targets_buf contents];
            for (uint32_t i = 0U; i < mb.N_tok; ++i) {
                toks[i] = (i * 131U + 7U) % cfg.V;
                tgts[i] = ((i + 1U) * 131U + 7U) % cfg.V;
            }
            /* Warmup */
            uint64_t lo = 0ULL; uint64_t hi = 0ULL;
            run_forward(&ctx, &mb, mb.W, 1U, &lo, &hi);
            run_backward(&ctx, &mb, 1U);
            (void)compute_optimizer_direction(&ctx, &mb, 1U);

            uint64_t fwd_ns = 0ULL;
            uint64_t bwd_ns = 0ULL;
            uint64_t opt_ns = 0ULL;
            uint64_t t0 = now_ns();
            uint32_t iters = 3U;
            for (uint32_t it = 0U; it < iters; ++it) {
                uint64_t a0 = now_ns();
                run_forward(&ctx, &mb, mb.W, 1U, &lo, &hi);
                uint64_t a1 = now_ns();
                run_backward(&ctx, &mb, 1U);
                uint64_t a2 = now_ns();
                (void)compute_optimizer_direction(&ctx, &mb, it + 2U);
                uint64_t a3 = now_ns();
                fwd_ns += (a1 - a0);
                bwd_ns += (a2 - a1);
                opt_ns += (a3 - a2);
            }
            uint64_t dt_ns = now_ns() - t0;
            uint64_t tok_total = (uint64_t)iters * (uint64_t)mb.N_tok;
            uint64_t tok_per_sec = (dt_ns > 0ULL) ? ((tok_total * 1000000000ULL) / dt_ns) : 0ULL;
            uint32_t ef = *(uint32_t *)[ctx.err_buf contents];
            write_out([NSString stringWithFormat:@"BENCH_OK device=%@ d=%u L=%u H=%u d_ffn=%u T=%u V=%u params=%zu B_seq=%u loss=[%@,%@] tok_per_sec=%llu fwd_ms=%llu bwd_ms=%llu opt_ms=%llu err_flags=%u\n",
                       [ctx.dev name], cfg.d, cfg.L, cfg.H, cfg.d_ffn, cfg.T, cfg.V,
                       mb.pl.total_params, B_seq, q40_to_decimal6(lo), q40_to_decimal6(hi), tok_per_sec,
                       (fwd_ns / iters) / 1000000ULL, (bwd_ns / iters) / 1000000ULL, (opt_ns / iters) / 1000000ULL, ef]);
            if (has_flag(args, @"--profile")) {
                /* Micro-profile 1 layer forward + backward components individually */
                LayerActs *a = &mb.acts[0];
                size_t lb = mb.pl.layer_base[0];
                uint32_t N = mb.N_tok; uint32_t d = cfg.d; uint32_t df = cfg.d_ffn;
                uint32_t H = cfg.H; uint32_t dh = d / H; uint32_t T = cfg.T;
                uint64_t (^time_block)(void (^)(id<MTLComputeCommandEncoder>)) = ^uint64_t(void (^fn)(id<MTLComputeCommandEncoder>)) {
                    uint64_t s0 = now_ns();
                    id<MTLCommandBuffer> cb = [ctx.queue commandBuffer];
                    id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                    fn(enc);
                    [enc endEncoding]; [cb commit]; [cb waitUntilCompleted];
                    return (now_ns() - s0) / 1000ULL; /* us */
                };
                MetalCtx *cp = &ctx; ModelBuffers *mp = &mb;
                uint64_t t_ln_f = time_block(^(id<MTLComputeCommandEncoder> e){ enc_l1_norm_fwd(e, cp, a->x_in, mp->W, lb + mp->pl.loff_g1, a->n1, a->n1_raw, a->n1_sabs, N, d); });
                uint64_t t_gemm_nt = time_block(^(id<MTLComputeCommandEncoder> e){ enc_gemm_nt(e, cp, a->f1_n2, 0U, mp->W, lb + mp->pl.loff_wg, a->f1_gate, 0U, N, df, d, 0U, 0U); });
                uint64_t t_gemm_nn = time_block(^(id<MTLComputeCommandEncoder> e){ enc_gemm_nn(e, cp, mp->df_gate, 0U, mp->W, lb + mp->pl.loff_wg, mp->dn_tmp, 0U, N, d, df, 0U, 0U); });
                uint64_t t_gemm_tn = time_block(^(id<MTLComputeCommandEncoder> e){ enc_gemm_tn(e, cp, mp->df_gate, 0U, a->f1_n2, 0U, mp->G, lb + mp->pl.loff_wg, N, df, d, 0U, 1U); });
                uint64_t t_attn_f = time_block(^(id<MTLComputeCommandEncoder> e){
                    uint32_t acfg[5] = {B_seq, T, H, dh, cfg.score_shift};
                    [e setComputePipelineState:cp->attn_fwd];
                    [e setBuffer:a->Q offset:0U atIndex:0U]; [e setBuffer:a->K offset:0U atIndex:1U]; [e setBuffer:a->V offset:0U atIndex:2U];
                    [e setBuffer:a->attn_O offset:0U atIndex:3U]; [e setBuffer:a->P_attn offset:0U atIndex:4U]; [e setBuffer:a->R_attn offset:0U atIndex:5U];
                    [e setBytes:acfg length:sizeof(acfg) atIndex:6U]; [e setBuffer:cp->err_buf offset:0U atIndex:7U];
                    [e setBuffer:mp->doc_start offset:0U atIndex:8U];
                    [e dispatchThreadgroups:MTLSizeMake(T, H, B_seq) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
                });
                uint64_t t_attn_bq = time_block(^(id<MTLComputeCommandEncoder> e){
                    uint32_t acfg[5] = {B_seq, T, H, dh, cfg.score_shift};
                    [e setComputePipelineState:cp->attn_bwd_q];
                    [e setBuffer:a->Q offset:0U atIndex:0U]; [e setBuffer:a->K offset:0U atIndex:1U]; [e setBuffer:a->V offset:0U atIndex:2U];
                    [e setBuffer:mp->dO offset:0U atIndex:3U]; [e setBuffer:a->P_attn offset:0U atIndex:4U]; [e setBuffer:a->R_attn offset:0U atIndex:5U];
                    [e setBuffer:mp->dS_attn offset:0U atIndex:6U]; [e setBuffer:mp->dQ offset:0U atIndex:7U];
                    [e setBytes:acfg length:sizeof(acfg) atIndex:8U]; [e setBuffer:cp->err_buf offset:0U atIndex:9U];
                    [e setBuffer:mp->doc_start offset:0U atIndex:10U];
                    [e dispatchThreadgroups:MTLSizeMake(T, H, B_seq) threadsPerThreadgroup:MTLSizeMake(64U, 1U, 1U)];
                });
                uint64_t t_attn_bkv = time_block(^(id<MTLComputeCommandEncoder> e){
                    uint32_t acfg[5] = {B_seq, T, H, dh, cfg.score_shift};
                    [e setComputePipelineState:cp->attn_bwd_kv];
                    [e setBuffer:a->Q offset:0U atIndex:0U]; [e setBuffer:mp->dO offset:0U atIndex:1U]; [e setBuffer:a->P_attn offset:0U atIndex:2U];
                    [e setBuffer:mp->dS_attn offset:0U atIndex:3U]; [e setBuffer:mp->dK offset:0U atIndex:4U]; [e setBuffer:mp->dV offset:0U atIndex:5U];
                    [e setBytes:acfg length:sizeof(acfg) atIndex:6U]; [e setBuffer:cp->err_buf offset:0U atIndex:7U];
                    [e dispatchThreads:MTLSizeMake(dh, T, B_seq * H) threadsPerThreadgroup:MTLSizeMake((dh < 64U) ? dh : 64U, 1U, 1U)];
                });
                uint64_t t_loss = time_block(^(id<MTLComputeCommandEncoder> e){
                    uint32_t lcfg[3] = {N, cfg.V, 1U};
                    [e setComputePipelineState:cp->loss_grad_tg];
                    [e setBuffer:mp->logits offset:0U atIndex:0U]; [e setBuffer:mp->targets_buf offset:0U atIndex:1U];
                    [e setBuffer:mp->dlogits offset:0U atIndex:2U]; [e setBuffer:mp->loss_lo offset:0U atIndex:3U];
                    [e setBuffer:mp->loss_hi offset:0U atIndex:4U]; [e setBytes:lcfg length:sizeof(lcfg) atIndex:5U];
                    [e setBuffer:cp->err_buf offset:0U atIndex:6U];
                    [e dispatchThreadgroups:MTLSizeMake(N, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(256U, 1U, 1U)];
                });
                write_out([NSString stringWithFormat:@"PROFILE_US l1_norm_f=%llu gemm_nt_512x1024=%llu gemm_nn=%llu gemm_tn=%llu attn_f=%llu attn_bq=%llu attn_bkv=%llu loss_tg=%llu\n",
                           t_ln_f, t_gemm_nt, t_gemm_nn, t_gemm_tn, t_attn_f, t_attn_bq, t_attn_bkv, t_loss]);
            }
            return (ef == 0U) ? 0U : 1U;
        }

        if (has_flag(args, @"--eval-only")) {
            NSString *ckptPath = get_arg(args, @"--ckpt", @"");
            NSString *valPath  = get_arg(args, @"--val-data", @"");
            uint32_t B_seq     = parse_u32(get_arg(args, @"--B-seq", @"8"));
            uint32_t eval_b    = parse_u32(get_arg(args, @"--eval-batches", @"16"));
            ModelCfg cfg;
            uint32_t step_num = 0U; uint32_t k_star = 0U;
            NSData *ckptData = nil;
            if (!load_checkpoint(ckptPath, &cfg, &step_num, &k_star, &ckptData)) {
                write_err(@"ERR: cannot load checkpoint\n"); return 1U;
            }
            NSData *valData = [NSData dataWithContentsOfFile:valPath];
            if (!valData || [valData length] < 16U) { write_err(@"ERR: cannot read --val-data\n"); return 1U; }
            const uint32_t *val_stream = (const uint32_t *)[valData bytes];
            size_t val_len = [valData length] / sizeof(uint32_t);
            size_t max_seqs = (val_len > (size_t)cfg.T) ? ((val_len - 1U) / (size_t)cfg.T) : 1U;
            if (B_seq > max_seqs) B_seq = (uint32_t)max_seqs;
            uint32_t max_batches = (uint32_t)(max_seqs / (size_t)B_seq);
            if (max_batches == 0U) max_batches = 1U;
            if (eval_b == 0U || eval_b > max_batches) eval_b = max_batches;

            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, B_seq, leanBin, &mb);
            size_t bytes = mb.pl.total_params * sizeof(uint64_t);
            const uint8_t *raw = (const uint8_t *)[ckptData bytes] + 16U * sizeof(uint64_t);
            memcpy([mb.W contents], raw, bytes);

            if (has_flag(args, @"--doc-iso")) cfg.doc_iso = parse_u32(get_arg(args, @"--doc-iso", @"0"));
            if (has_flag(args, @"--no-reentry")) cfg.no_reentry = parse_u32(get_arg(args, @"--no-reentry", @"0"));
            mb.cfg = cfg;
            uint32_t first_tok = parse_u32(get_arg(args, @"--skip", @"0"));
            uint32_t count_tok = parse_u32(get_arg(args, @"--count", @"0"));
            uint64_t matched_lo = 0ULL; uint64_t matched_hi = 0ULL;
            uint32_t seen_tok = 0U;
            uint64_t vlo = 0ULL; uint64_t vhi = 0ULL;
            for (uint32_t eb = 0U; eb < eval_b; ++eb) {
                load_batch_from_stream(&mb, val_stream, val_len, (uint64_t)eb * (uint64_t)B_seq);
                uint64_t l0 = 0ULL; uint64_t h0 = 0ULL;
                run_forward(&ctx, &mb, mb.W, 0U, &l0, &h0);
                if (count_tok > 0U) {
                    uint64_t *rlo = (uint64_t *)[mb.loss_lo contents];
                    uint64_t *rhi = (uint64_t *)[mb.loss_hi contents];
                    for (uint32_t j = 0U; j < mb.N_tok; ++j) {
                        uint32_t idx = eb * mb.N_tok + j;
                        if (idx >= first_tok && idx - first_tok < count_tok) {
                            matched_lo += rlo[j]; matched_hi += rhi[j]; seen_tok += 1U;
                        }
                    }
                }
                vlo += l0; vhi += h0;
            }
            if (count_tok > 0U) {
                if (seen_tok != count_tok) { write_err(@"ERR: matched token count mismatch\n"); return 1U; }
                write_out([NSString stringWithFormat:@"MATCHED count=%u lo=%llu hi=%llu\n", seen_tok, matched_lo, matched_hi]);
            }
            vlo /= (uint64_t)eval_b;
            vhi = (vhi + (uint64_t)eval_b - 1ULL) / (uint64_t)eval_b;
            uint32_t ef = *(uint32_t *)[ctx.err_buf contents];
            write_out([NSString stringWithFormat:@"EVAL_ONLY ckpt=%@ step=%u data=%@ batches=%u tokens=%llu doc_iso=%u no_reentry=%u surp=[%@,%@] ef=%u\n",
                       ckptPath, step_num, valPath, eval_b, (uint64_t)eval_b * (uint64_t)mb.N_tok,
                       cfg.doc_iso, cfg.no_reentry, q40_to_decimal6(vlo), q40_to_decimal6(vhi), ef]);
            clean_exit((ef == 0U) ? 0U : 1U);
            return 0U;
        }

        if (has_flag(args, @"--train")) {
            NSString *trainPath = get_arg(args, @"--train-data", @"");
            NSString *valPath   = get_arg(args, @"--val-data", @"");
            NSString *ckptOut   = get_arg(args, @"--ckpt-out", @"unison_v2/checkpoints/model.u2ckpt");
            NSString *resumeIn  = get_arg(args, @"--resume", @"");
            NSString *initFrom  = get_arg(args, @"--init-from", @"");

            NSData *trainData = [NSData dataWithContentsOfFile:trainPath];
            if (!trainData || [trainData length] < 16U) { write_err(@"ERR: cannot read --train-data\n"); return 1U; }
            const uint32_t *train_stream = (const uint32_t *)[trainData bytes];
            size_t train_len = [trainData length] / sizeof(uint32_t);

            NSData *valData = ([valPath length] > 0U) ? [NSData dataWithContentsOfFile:valPath] : nil;
            const uint32_t *val_stream = valData ? (const uint32_t *)[valData bytes] : train_stream;
            size_t val_len = valData ? ([valData length] / sizeof(uint32_t)) : train_len;

            ModelCfg cfg = {0};
            uint32_t start_step = 0U;
            uint32_t k_star = parse_u32(get_arg(args, @"--k-init", @"7"));
            NSData *resumeData = nil;
            BOOL init_weights_only = NO;
            if ([resumeIn length] > 0U && load_checkpoint(resumeIn, &cfg, &start_step, &k_star, &resumeData)) {
                cfg.opt_mode = parse_u32(get_arg(args, @"--opt-mode", [NSString stringWithFormat:@"%u", cfg.opt_mode]));
                cfg.step_policy = parse_u32(get_arg(args, @"--step-policy", [NSString stringWithFormat:@"%u", cfg.step_policy]));
                cfg.k1 = parse_u32(get_arg(args, @"--k1", [NSString stringWithFormat:@"%u", cfg.k1]));
                cfg.k2 = parse_u32(get_arg(args, @"--k2", [NSString stringWithFormat:@"%u", cfg.k2]));
                cfg.wd_off = parse_u32(get_arg(args, @"--wd-off", [NSString stringWithFormat:@"%u", cfg.wd_off]));
                cfg.doc_iso = parse_u32(get_arg(args, @"--doc-iso", [NSString stringWithFormat:@"%u", cfg.doc_iso]));
                cfg.no_reentry = parse_u32(get_arg(args, @"--no-reentry", [NSString stringWithFormat:@"%u", cfg.no_reentry]));
                cfg.v21_flags = parse_v21_flags(args, cfg.v21_flags);
                write_out([NSString stringWithFormat:@"RESUMED %@ at step=%u k_star=%u opt_mode=%u step_policy=%u k1=%u k2=%u ffn_acts=%u wd_off=%u doc_iso=%u no_reentry=%u v21=%u\n",
                           resumeIn, start_step, k_star, cfg.opt_mode, cfg.step_policy, cfg.k1, cfg.k2, cfg.ffn_acts, cfg.wd_off, cfg.doc_iso, cfg.no_reentry, cfg.v21_flags]);
            } else if ([initFrom length] > 0U && load_checkpoint(initFrom, &cfg, &start_step, &k_star, &resumeData)) {
                uint32_t prev_step = start_step;
                start_step = 0U;
                k_star = parse_u32(get_arg(args, @"--k-init", @"5"));
                cfg.opt_mode = parse_u32(get_arg(args, @"--opt-mode", [NSString stringWithFormat:@"%u", cfg.opt_mode]));
                cfg.k1 = parse_u32(get_arg(args, @"--k1", [NSString stringWithFormat:@"%u", cfg.k1]));
                cfg.k2 = parse_u32(get_arg(args, @"--k2", [NSString stringWithFormat:@"%u", cfg.k2]));
                cfg.step_policy = parse_u32(get_arg(args, @"--step-policy", [NSString stringWithFormat:@"%u", cfg.step_policy]));
                cfg.wd_off = parse_u32(get_arg(args, @"--wd-off", [NSString stringWithFormat:@"%u", cfg.wd_off]));
                cfg.doc_iso = parse_u32(get_arg(args, @"--doc-iso", [NSString stringWithFormat:@"%u", cfg.doc_iso]));
                cfg.no_reentry = parse_u32(get_arg(args, @"--no-reentry", [NSString stringWithFormat:@"%u", cfg.no_reentry]));
                cfg.v21_flags = parse_v21_flags(args, cfg.v21_flags);
                init_weights_only = YES;
                write_out([NSString stringWithFormat:@"INIT_FROM %@ (prev_step=%u, fresh optimizer state, k_star=%u, opt_mode=%u, k1=%u, k2=%u, step_policy=%u, ffn_acts=%u, wd_off=%u, doc_iso=%u, no_reentry=%u, v21=%u)\n",
                           initFrom, prev_step, k_star, cfg.opt_mode, cfg.k1, cfg.k2, cfg.step_policy, cfg.ffn_acts, cfg.wd_off, cfg.doc_iso, cfg.no_reentry, cfg.v21_flags]);
            } else {
                cfg.d     = parse_u32(get_arg(args, @"--d", @"256"));
                cfg.L     = parse_u32(get_arg(args, @"--L", @"4"));
                cfg.H     = parse_u32(get_arg(args, @"--H", @"4"));
                cfg.d_ffn = parse_u32(get_arg(args, @"--d-ffn", [NSString stringWithFormat:@"%u", cfg.d * 2U]));
                cfg.T     = parse_u32(get_arg(args, @"--T", @"256"));
                cfg.V     = parse_u32(get_arg(args, @"--V", @"2048"));
                cfg.score_shift = parse_u32(get_arg(args, @"--score-shift", [NSString stringWithFormat:@"%u", qk_score_shift(cfg.d / cfg.H)]));
                cfg.logit_shift = half_depth_shift(cfg.d);
                cfg.opt_mode = parse_u32(get_arg(args, @"--opt-mode", @"0"));
                uint32_t def_k1 = bit_floor_log2(2U * cfg.L - 1U) + 1U;
                cfg.k1 = parse_u32(get_arg(args, @"--k1", [NSString stringWithFormat:@"%u", def_k1]));
                cfg.k2 = parse_u32(get_arg(args, @"--k2", [NSString stringWithFormat:@"%u", 2U * cfg.k1]));
                cfg.step_policy = parse_u32(get_arg(args, @"--step-policy", @"1"));
                cfg.arch_mode   = parse_u32(get_arg(args, @"--arch-v2", @"0"));
                cfg.ffn_acts    = parse_u32(get_arg(args, @"--ffn-acts", @"2"));
                cfg.zero_init_proj = parse_u32(get_arg(args, @"--zero-init-proj", @"0"));
                cfg.wd_off      = parse_u32(get_arg(args, @"--wd-off", @"0"));
                cfg.doc_iso     = parse_u32(get_arg(args, @"--doc-iso", @"0"));
                cfg.no_reentry  = parse_u32(get_arg(args, @"--no-reentry", @"0"));
                cfg.v21_flags   = parse_v21_flags(args, (cfg.arch_mode >= 3U) ? 15U : 0U);
            }

            uint32_t B_seq      = parse_u32(get_arg(args, @"--B-seq", @"8"));
            uint32_t dir_accum  = parse_u32(get_arg(args, @"--dir-accum", @"1"));
            uint32_t sel_accum  = parse_u32(get_arg(args, @"--sel-accum", @"1"));
            uint32_t sel_pos16  = parse_u32(get_arg(args, @"--sel-pos16", @"0"));
            uint32_t disjoint   = parse_u32(get_arg(args, @"--disjoint-sel", @"1"));
            uint32_t steps      = parse_u32(get_arg(args, @"--steps", @"200"));
            uint32_t log_every  = parse_u32(get_arg(args, @"--log-every", @"10"));
            uint32_t eval_every = parse_u32(get_arg(args, @"--eval-every", @"50"));
            uint32_t eval_batch = parse_u32(get_arg(args, @"--eval-batches", @"8"));
            uint32_t save_every = parse_u32(get_arg(args, @"--save-every", @"50"));
            uint64_t seq_offset = parse_u64(get_arg(args, @"--seq-offset", @"0"));
            uint32_t win_steps  = parse_u32(get_arg(args, @"--window-steps", @"0"));
            uint32_t fixed_k        = parse_u32(get_arg(args, @"--fixed-k", @"0"));
            uint32_t k_min          = parse_u32(get_arg(args, @"--k-min", @"0"));
            uint32_t k_widen_streak = parse_u32(get_arg(args, @"--k-widen-streak", @"2"));
            NSString *kStartArg     = get_arg(args, @"--k-start", @"");
            if ([kStartArg length] > 0U) k_star = parse_u32(kStartArg);
            if (fixed_k > 0U) k_star = fixed_k;
            if (k_star < k_min) k_star = k_min;

            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, B_seq, leanBin, &mb);
            if (resumeData != nil) {
                size_t bytes = mb.pl.total_params * sizeof(uint64_t);
                const uint8_t *raw = (const uint8_t *)[resumeData bytes] + 16U * sizeof(uint64_t);
                memcpy([mb.W contents], raw, bytes);
                if (!init_weights_only) {
                    memcpy([mb.M_opt contents], raw + bytes, bytes);
                    memcpy([mb.S_opt contents], raw + 2U * bytes, bytes);
                }
            }

            write_out([NSString stringWithFormat:@"TRAIN_START device=%@ d=%u L=%u H=%u d_ffn=%u T=%u V=%u params=%zu opt_mode=%u step_policy=%u k1=%u k2=%u wd_off=%u doc_iso=%u no_reentry=%u v21=%u pos16=%u sel_pos16=%u B_seq=%u dir_accum=%u sel_accum=%u disjoint=%u win_steps=%u steps=%u seq_offset=%llu\n",
                       [ctx.dev name], cfg.d, cfg.L, cfg.H, cfg.d_ffn, cfg.T, cfg.V, mb.pl.total_params,
                       cfg.opt_mode, cfg.step_policy, cfg.k1, cfg.k2, cfg.wd_off, cfg.doc_iso, cfg.no_reentry, cfg.v21_flags, ctx.use_pos16, sel_pos16, B_seq, dir_accum, sel_accum, disjoint, win_steps, steps, seq_offset]);

            uint64_t t_start = now_ns();
            uint64_t tokens_seen = 0ULL;
            uint32_t accepts = 0U;
            uint32_t holds = 0U;
            uint32_t restarts = 0U;
            uint64_t best_val_hi = 0xFFFFFFFFFFFFFFFFULL;

            if (win_steps >= 2U) {
                /* Windowed AIXLearning Trajectory Certification (`Learning.lean` `certifiedDescentLoop`):
                 * Runs `win_steps` consecutive Option-B active unit-bounded updates at dyadic scale `k_star`,
                 * then certifies strict non-overlapping Q40 descent `end_hi < base_lo` on disjoint `B_sel`,
                 * rolling back `(W, M, S)` and tightening `k_star += 1` on any non-descent, and widening
                 * `k_star -= 1` after 2 consecutive certified window accepts! */
                size_t pbytes = mb.pl.total_params * sizeof(uint64_t);
                uint64_t *W_snap = (uint64_t *)malloc(pbytes);
                uint64_t *M_snap = (uint64_t *)malloc(pbytes);
                uint64_t *S_snap = (uint64_t *)malloc(pbytes);
                uint32_t opt_step = start_step;
                uint32_t consec_acc = 0U;
                uint32_t consec_hold = 0U;
                uint32_t just_widened = 0U;
                uint32_t n_wins = (steps + win_steps - 1U) / win_steps;
                uint32_t step = start_step;

                for (uint32_t wi = 0U; wi < n_wins; ++wi) { @autoreleasepool {
                    if ((cfg.step_policy == 6U || cfg.step_policy == 7U) && opt_step > 0U) {
                        update_empirical_fisher_shifts(&mb, 1U);
                    }
                    uint32_t h_cur = ((step + win_steps) <= (start_step + steps)) ? win_steps : (start_step + steps - step);
                    uint64_t win_seqs = (uint64_t)h_cur * (uint64_t)dir_accum * (uint64_t)B_seq;
                    uint64_t sel_seqs = (uint64_t)sel_accum * (uint64_t)B_seq;
                    uint64_t win_base_seq = seq_offset + (uint64_t)wi * (win_seqs + sel_seqs);
                    uint64_t sel_cursor = win_base_seq + win_seqs;

                    memcpy(W_snap, [mb.W contents], pbytes);
                    memcpy(M_snap, [mb.M_opt contents], pbytes);
                    memcpy(S_snap, [mb.S_opt contents], pbytes);
                    uint32_t snap_opt_step = opt_step;

                    /* Baseline certified Q40 eval on disjoint B_sel (always exact B=24 unless --sel-pos16 1) */
                    uint32_t saved_pos16 = ctx.use_pos16;
                    if (sel_pos16 == 0U) ctx.use_pos16 = 0U;
                    uint64_t base_lo = 0ULL; uint64_t base_hi = 0ULL;
                    for (uint32_t a = 0U; a < sel_accum; ++a) {
                        load_batch_from_stream(&mb, train_stream, train_len, sel_cursor + (uint64_t)a * (uint64_t)B_seq);
                        uint64_t l0 = 0ULL; uint64_t h0 = 0ULL;
                        run_forward(&ctx, &mb, mb.W, 0U, &l0, &h0);
                        base_lo += l0; base_hi += h0;
                    }
                    ctx.use_pos16 = saved_pos16;
                    base_lo /= (uint64_t)sel_accum;
                    base_hi = (base_hi + (uint64_t)sel_accum - 1ULL) / (uint64_t)sel_accum;

                    /* Inner Option-B trajectory (`h_cur` momentum-integrated steps at scale `k_star`) */
                    uint64_t dir_lo_last = 0ULL;
                    uint64_t dir_q0 = 0ULL; uint64_t dir_q1 = 0ULL; uint64_t dir_q2 = 0ULL;
                    uint32_t P = (uint32_t)mb.pl.total_params;
                    for (uint32_t j = 0U; j < h_cur; ++j) {
                        uint64_t dc = win_base_seq + (uint64_t)j * (uint64_t)dir_accum * (uint64_t)B_seq;
                        uint64_t dls = 0ULL;
                        for (uint32_t a = 0U; a < dir_accum; ++a) {
                            load_batch_from_stream(&mb, train_stream, train_len, dc + (uint64_t)a * (uint64_t)B_seq);
                            uint64_t lo = 0ULL; uint64_t hi = 0ULL;
                            run_forward(&ctx, &mb, mb.W, 1U, &lo, &hi);
                            run_backward(&ctx, &mb, (a == 0U) ? 1U : 0U);
                            dls += lo;
                            tokens_seen += (uint64_t)mb.N_tok;
                        }
                        dir_lo_last = dls / (uint64_t)dir_accum;
                        if (j == 0U) dir_q0 = dir_lo_last;
                        if (j == h_cur / 3U) dir_q1 = dir_lo_last;
                        if (j == (2U * h_cur) / 3U) dir_q2 = dir_lo_last;
                        opt_step += 1U;

                        uint32_t ocfg[6] = {P, cfg.opt_mode, cfg.k1, cfg.k2, opt_step, 0U};
                        id<MTLCommandBuffer> cb = [ctx.queue commandBuffer];
                        id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                        [enc setBuffer:mb.G offset:0U atIndex:0U];
                        [enc setBuffer:mb.M_opt offset:0U atIndex:1U];
                        [enc setBuffer:mb.S_opt offset:0U atIndex:2U];
                        [enc setBuffer:mb.D_opt offset:0U atIndex:3U];
                        [enc setBytes:ocfg length:sizeof(ocfg) atIndex:4U];
                        [enc setBuffer:ctx.err_buf offset:0U atIndex:5U];
                        enc_1d(enc, ctx.l1_ema_dir, P);
                        [enc endEncoding]; [cb commit]; [cb waitUntilCompleted];

                        if ((cfg.step_policy == 6U || cfg.step_policy == 7U) && opt_step == 1U) {
                            update_empirical_fisher_shifts(&mb, 1U);
                        }

                        apply_candidate_step(&ctx, &mb, mb.W, k_star);
                        uint32_t ef_in = *(uint32_t *)[ctx.err_buf contents];
                        if (ef_in != 0U) {
                            write_err([NSString stringWithFormat:@"FATAL: err_flags=%u in window %u sub %u\n", ef_in, wi, j]);
                            return 1U;
                        }
                    }

                    /* End-of-window certified Q40 eval on the SAME disjoint B_sel */
                    if (sel_pos16 == 0U) ctx.use_pos16 = 0U;
                    uint64_t end_lo = 0ULL; uint64_t end_hi = 0ULL;
                    for (uint32_t a = 0U; a < sel_accum; ++a) {
                        load_batch_from_stream(&mb, train_stream, train_len, sel_cursor + (uint64_t)a * (uint64_t)B_seq);
                        uint64_t l0 = 0ULL; uint64_t h0 = 0ULL;
                        run_forward(&ctx, &mb, mb.W, 0U, &l0, &h0);
                        end_lo += l0; end_hi += h0;
                    }
                    ctx.use_pos16 = saved_pos16;
                    end_lo /= (uint64_t)sel_accum;
                    end_hi = (end_hi + (uint64_t)sel_accum - 1ULL) / (uint64_t)sel_accum;

                    step += h_cur;
                    uint32_t k_used = k_star;
                    if (end_hi < base_lo) {
                        accepts += 1U;
                        consec_acc += 1U;
                        consec_hold = 0U;
                        just_widened = 0U;
                        if (fixed_k == 0U && k_widen_streak > 0U && consec_acc >= k_widen_streak && k_star > k_min) {
                            k_star -= 1U;
                            consec_acc = 0U;
                            just_widened = 1U;
                        }
                    } else {
                        /* Rollback to exact pre-window state (strict monotone AIXLearning guarantee!) */
                        memcpy([mb.W contents], W_snap, pbytes);
                        memcpy([mb.M_opt contents], M_snap, pbytes);
                        memcpy([mb.S_opt contents], S_snap, pbytes);
                        opt_step = snap_opt_step;
                        holds += 1U;
                        consec_acc = 0U;
                        consec_hold += 1U;
                        /* Exact Learning.lean windowedCertifiedDecision: immediate 1-strike tightening on rollback */
                        if (fixed_k == 0U && k_star < U2_B) {
                            k_star += 1U;
                            consec_hold = 0U;
                            just_widened = 0U;
                        }
                        (void)consec_hold; (void)just_widened;
                    }

                    uint32_t ef = *(uint32_t *)[ctx.err_buf contents];
                    uint64_t dt_s = (now_ns() - t_start) / 1000000000ULL;
                    uint64_t tps = (dt_s > 0ULL) ? (tokens_seen / dt_s) : 0ULL;
                    write_out([NSString stringWithFormat:@"win=%u step=%u tok=%llu dir=[%@,%@,%@,%@] sel_base=[%@,%@] sel_end=[%@,%@] k_used=%u k_next=%u acc=%u hold=%u tok/s=%llu ef=%u\n",
                               wi + 1U, step, tokens_seen, q40_to_decimal6(dir_q0), q40_to_decimal6(dir_q1), q40_to_decimal6(dir_q2), q40_to_decimal6(dir_lo_last),
                               q40_to_decimal6(base_lo), q40_to_decimal6(base_hi),
                               q40_to_decimal6(end_lo), q40_to_decimal6(end_hi),
                               k_used, k_star, accepts, holds, tps, ef]);

                    if (step % eval_every == 0U || step >= start_step + steps) {
                        uint64_t vlo = 0ULL; uint64_t vhi = 0ULL;
                        for (uint32_t eb = 0U; eb < eval_batch; ++eb) {
                            load_batch_from_stream(&mb, val_stream, val_len, (uint64_t)eb * (uint64_t)B_seq);
                            uint64_t l0 = 0ULL; uint64_t h0 = 0ULL;
                            run_forward(&ctx, &mb, mb.W, 0U, &l0, &h0);
                            vlo += l0; vhi += h0;
                        }
                        vlo /= (uint64_t)eval_batch;
                        vhi = (vhi + (uint64_t)eval_batch - 1ULL) / (uint64_t)eval_batch;
                        write_out([NSString stringWithFormat:@"EVAL step=%u val_surp=[%@,%@] best_val_hi=%@\n",
                                   step, q40_to_decimal6(vlo), q40_to_decimal6(vhi),
                                   (best_val_hi == 0xFFFFFFFFFFFFFFFFULL) ? @"inf" : q40_to_decimal6(best_val_hi)]);
                        if (vhi < best_val_hi) {
                            best_val_hi = vhi;
                            if (step % save_every != 0U && step < start_step + steps) {
                                save_checkpoint([ckptOut stringByAppendingString:@".best"], &mb, step, k_star);
                            }
                        }
                    }
                    if (step % save_every == 0U || step >= start_step + steps) {
                        save_checkpoint(ckptOut, &mb, step, k_star);
                    }
                }}
                free(W_snap); free(M_snap); free(S_snap);
                uint32_t ef_fin = *(uint32_t *)[ctx.err_buf contents];
                write_out([NSString stringWithFormat:@"TRAIN_DONE final_step=%u k*=%u accepts=%u holds=%u restarts=%u best_val_hi=%@ ef=%u\n",
                           step, k_star, accepts, holds, restarts,
                           (best_val_hi == 0xFFFFFFFFFFFFFFFFULL) ? @"inf" : q40_to_decimal6(best_val_hi),
                           ef_fin]);
                clean_exit((ef_fin == 0U) ? 0U : 1U);
                return 0U;
            }

            for (uint32_t step = start_step + 1U; step <= start_step + steps; ++step) {
                uint64_t dir_cursor = seq_offset + (uint64_t)(step - 1U) * (uint64_t)(dir_accum + (disjoint ? sel_accum : 0U)) * (uint64_t)B_seq;
                uint64_t sel_cursor = disjoint ? (dir_cursor + (uint64_t)dir_accum * (uint64_t)B_seq) : dir_cursor;

                /* 1. Accumulate exact global C^1 adjoint over `dir_accum` micro-batches */
                uint64_t dir_lo_sum = 0ULL; uint64_t dir_hi_sum = 0ULL;
                for (uint32_t a = 0U; a < dir_accum; ++a) {
                    load_batch_from_stream(&mb, train_stream, train_len, dir_cursor + (uint64_t)a * (uint64_t)B_seq);
                    uint64_t lo = 0ULL; uint64_t hi = 0ULL;
                    run_forward(&ctx, &mb, mb.W, 1U, &lo, &hi);
                    run_backward(&ctx, &mb, (a == 0U) ? 1U : 0U);
                    dir_lo_sum += lo;
                    dir_hi_sum += hi;
                    tokens_seen += (uint64_t)mb.N_tok;
                }
                uint64_t dir_lo = dir_lo_sum / (uint64_t)dir_accum;
                uint64_t dir_hi = (dir_hi_sum + (uint64_t)dir_accum - 1ULL) / (uint64_t)dir_accum;

                /* 2. Compute L_1-EMA direction + adaptive strict-descent restart */
                uint32_t did_restart = compute_optimizer_direction(&ctx, &mb, step);
                restarts += did_restart;
                if (cfg.step_policy == 6U || cfg.step_policy == 7U) {
                    update_empirical_fisher_shifts(&mb, (step == start_step + 1U || step % log_every == 0U) ? 1U : 0U);
                }

                /* Helper block to evaluate exact Q40 interval on selection split `B_sel` */
                MetalCtx *ctx_p = &ctx;
                ModelBuffers *mb_p = &mb;
                uint64_t (^eval_sel)(id<MTLBuffer>, uint64_t *) = ^uint64_t(id<MTLBuffer> Wbuf, uint64_t *hi_out) {
                    uint64_t slo = 0ULL; uint64_t shi = 0ULL;
                    for (uint32_t a = 0U; a < sel_accum; ++a) {
                        load_batch_from_stream(mb_p, train_stream, train_len, sel_cursor + (uint64_t)a * (uint64_t)B_seq);
                        uint64_t l0 = 0ULL; uint64_t h0 = 0ULL;
                        run_forward(ctx_p, mb_p, Wbuf, 0U, &l0, &h0);
                        slo += l0; shi += h0;
                    }
                    *hi_out = (shi + (uint64_t)sel_accum - 1ULL) / (uint64_t)sel_accum;
                    return slo / (uint64_t)sel_accum;
                };

                /* 3. AIXLearning 3-Point Uphill-vs-Overshoot Dyadic Line Search (`UNISON-07`) */
                uint64_t cur_hi = 0ULL;
                uint64_t cur_lo = disjoint ? eval_sel(mb.W, &cur_hi) : (cur_hi = dir_hi, dir_lo);

                uint32_t k_up   = (k_star > 0U) ? (k_star - 1U) : 0U;
                uint32_t k_cur  = k_star;
                uint32_t k_down = (k_star < U2_B) ? (k_star + 1U) : U2_B;

                uint64_t up_hi = 0xFFFFFFFFFFFFFFFFULL;
                uint64_t up_lo = 0xFFFFFFFFFFFFFFFFULL;
                if (k_up < k_cur) {
                    apply_candidate_step(&ctx, &mb, mb.W_cand, k_up);
                    up_lo = eval_sel(mb.W_cand, &up_hi);
                }

                apply_candidate_step(&ctx, &mb, mb.W_cand, k_cur);
                uint64_t c_hi = 0ULL;
                uint64_t c_lo = eval_sel(mb.W_cand, &c_hi);

                apply_candidate_step(&ctx, &mb, mb.W_cand, k_down);
                uint64_t dn_hi = 0ULL;
                uint64_t dn_lo = eval_sel(mb.W_cand, &dn_hi);

                /* Strict non-overlapping interval comparison: `cand.hi < cur.lo` */
                BOOL up_beats = (k_up < k_cur) && (up_hi < cur_lo);
                BOOL c_beats  = (c_hi < cur_lo);
                BOOL dn_beats = (dn_hi < cur_lo);

                BOOL accepted = NO;
                uint32_t win_k = k_star;
                uint64_t win_lo = cur_lo;
                uint64_t win_hi = cur_hi;

                if (up_beats || c_beats || dn_beats) {
                    accepted = YES;
                    uint64_t best_hi_c = 0xFFFFFFFFFFFFFFFFULL;
                    if (c_beats && c_hi < best_hi_c) { best_hi_c = c_hi; win_k = k_cur; win_lo = c_lo; win_hi = c_hi; }
                    if (dn_beats && dn_hi < best_hi_c) { best_hi_c = dn_hi; win_k = k_down; win_lo = dn_lo; win_hi = dn_hi; }
                    if (up_beats && up_hi < best_hi_c) { best_hi_c = up_hi; win_k = k_up; win_lo = up_lo; win_hi = up_hi; }
                } else {
                    /* Neither k-1, k, nor k+1 descended: probe exponentially smaller dyadic scales `k+2, k+4, k+8`.
                     * - If severe curvature overshoot: a smaller dyadic scale strictly beats `cur_lo` and is accepted.
                     * - If genuine uphill sign-flip on disjoint `B_sel`: NO smaller scale beats `cur_lo`, so we
                     *   HOLD with `k_star` completely UNCHANGED (zero noise-induced LR collapse!). */
                    uint32_t probes[3] = {k_star + 2U, k_star + 4U, k_star + 8U};
                    uint32_t n_probes = (disjoint != 0U) ? 1U : 3U;
                    for (uint32_t pi = 0U; pi < n_probes; ++pi) {
                        uint32_t pk = (probes[pi] <= U2_B) ? probes[pi] : U2_B;
                        apply_candidate_step(&ctx, &mb, mb.W_cand, pk);
                        uint64_t p_hi = 0ULL;
                        uint64_t p_lo = eval_sel(mb.W_cand, &p_hi);
                        if (p_hi < cur_lo) {
                            accepted = YES; win_k = pk; win_lo = p_lo; win_hi = p_hi;
                            break;
                        }
                        if (pk == U2_B) break;
                    }
                }

                if (accepted) {
                    apply_candidate_step(&ctx, &mb, mb.W, win_k);
                    k_star = win_k;
                    accepts += 1U;
                } else {
                    holds += 1U;
                }

                uint32_t ef = *(uint32_t *)[ctx.err_buf contents];
                if (ef != 0U) {
                    write_err([NSString stringWithFormat:@"FATAL: hardware overflow/neg0 trap err_flags=%u at step=%u\n", ef, step]);
                    return 1U;
                }

                if (step % log_every == 0U || step == start_step + 1U || step == start_step + steps) {
                    uint64_t dt_s = (now_ns() - t_start) / 1000000000ULL;
                    uint64_t tps = (dt_s > 0ULL) ? (tokens_seen / dt_s) : 0ULL;
                    write_out([NSString stringWithFormat:@"step=%u tok=%llu dir=[%@,%@] sel_cur=[%@,%@] sel_after=[%@,%@] k*=%u acc=%u hold=%u rst=%u tok/s=%llu ef=%u\n",
                               step, tokens_seen, q40_to_decimal6(dir_lo), q40_to_decimal6(dir_hi),
                               q40_to_decimal6(cur_lo), q40_to_decimal6(cur_hi),
                               q40_to_decimal6(win_lo), q40_to_decimal6(win_hi),
                               k_star, accepts, holds, restarts, tps, ef]);
                }

                if (step % eval_every == 0U || step == start_step + steps) {
                    uint64_t vlo = 0ULL; uint64_t vhi = 0ULL;
                    for (uint32_t eb = 0U; eb < eval_batch; ++eb) {
                        load_batch_from_stream(&mb, val_stream, val_len, (uint64_t)eb * (uint64_t)B_seq);
                        uint64_t l0 = 0ULL; uint64_t h0 = 0ULL;
                        run_forward(&ctx, &mb, mb.W, 0U, &l0, &h0);
                        vlo += l0; vhi += h0;
                    }
                    vlo /= (uint64_t)eval_batch;
                    vhi = (vhi + (uint64_t)eval_batch - 1ULL) / (uint64_t)eval_batch;
                    write_out([NSString stringWithFormat:@"EVAL step=%u val_surp=[%@,%@] best_val_hi=%@\n",
                               step, q40_to_decimal6(vlo), q40_to_decimal6(vhi),
                               (best_val_hi == 0xFFFFFFFFFFFFFFFFULL) ? @"inf" : q40_to_decimal6(best_val_hi)]);
                    if (vhi < best_val_hi) {
                        best_val_hi = vhi;
                        save_checkpoint([ckptOut stringByAppendingString:@".best"], &mb, step, k_star);
                    }
                }

                if (step % save_every == 0U || step == start_step + steps) {
                    save_checkpoint(ckptOut, &mb, step, k_star);
                }
            }
            write_out([NSString stringWithFormat:@"TRAIN_DONE final_step=%u k*=%u accepts=%u holds=%u restarts=%u best_val_hi=%@ ef=%u\n",
                       start_step + steps, k_star, accepts, holds, restarts,
                       (best_val_hi == 0xFFFFFFFFFFFFFFFFULL) ? @"inf" : q40_to_decimal6(best_val_hi),
                       *(uint32_t *)[ctx.err_buf contents]]);
            return 0U;
        }


        if (has_flag(args, @"--check-doc-iso")) {
            /* Exact 0-bit GPU verification of UnisonV2.Core.DocIsolation:
             * Compares forward logits on [docA ++ [260] ++ docB] vs [docAlt ++ [260] ++ docB]
             * at full-width B=24 (--pos16 0). Asserts exact 0-bit identity on EVERY token of docB
             * when --doc-iso 1 (both reentry ON and OFF), and verifies nonzero cross-doc bleed when --doc-iso 0. */
            ctx.use_pos16 = 0U;
            ModelCfg cfg;
            cfg.d = 64U; cfg.L = 2U; cfg.H = 2U; cfg.d_ffn = 128U; cfg.T = 32U; cfg.V = 272U;
            cfg.score_shift = qk_score_shift(cfg.d / cfg.H);
            cfg.logit_shift = half_depth_shift(cfg.d);
            cfg.opt_mode = 1U; cfg.k1 = 2U; cfg.k2 = 4U; cfg.step_policy = 8U;
            cfg.arch_mode = 2U; cfg.ffn_acts = 1U; cfg.zero_init_proj = 0U; cfg.wd_off = 0U;
            cfg.doc_iso = parse_u32(get_arg(args, @"--doc-iso", @"1"));
            cfg.no_reentry = parse_u32(get_arg(args, @"--no-reentry", @"0"));
            cfg.v21_flags = parse_v21_flags(args, 0U);
            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, 1U, leanBin, &mb);
            uint64_t *W = (uint64_t *)[mb.W contents];
            for (size_t i = 0U; i < mb.pl.total_params; ++i) {
                uint64_t hmix = ((uint64_t)i * 2654435761ULL) ^ ((uint64_t)i >> 7U);
                uint64_t delta_mag = (hmix & 0xFFFFFULL) + 1U;
                uint64_t delta = ((hmix & (1ULL << 21U)) != 0ULL) ? (U2_SIGN64 | delta_mag) : delta_mag;
                W[i] = host_dp64_add(W[i], delta);
            }
            uint32_t *toks = (uint32_t *)[mb.tokens_buf contents];
            uint32_t *tgts = (uint32_t *)[mb.targets_buf contents];
            /* Sequence A: 10 tokens docA, [EOS]=260 at index 10, 21 tokens docB at 11..31 */
            for (uint32_t i = 0U; i < 10U; ++i) toks[i] = 10U + i * 7U;
            toks[10U] = 260U;
            for (uint32_t i = 11U; i < cfg.T; ++i) toks[i] = 50U + ((i - 11U) * 9U) % 180U;
            for (uint32_t i = 0U; i < cfg.T; ++i) tgts[i] = (i + 1U < cfg.T) ? toks[i + 1U] : 260U;
            uint64_t loA = 0ULL; uint64_t hiA = 0ULL;
            run_forward(&ctx, &mb, mb.W, 0U, &loA, &hiA);
            size_t lbytes = (size_t)cfg.T * (size_t)cfg.V * sizeof(uint64_t);
            uint64_t *logitsA = (uint64_t *)malloc(lbytes);
            memcpy(logitsA, [mb.logits contents], lbytes);

            /* Sequence B: COMPLETELY DIFFERENT 10 tokens docAlt, [EOS]=260 at index 10, IDENTICAL docB at 11..31 */
            for (uint32_t i = 0U; i < 10U; ++i) toks[i] = 200U - i * 11U;
            toks[10U] = 260U;
            for (uint32_t i = 0U; i < cfg.T; ++i) tgts[i] = (i + 1U < cfg.T) ? toks[i + 1U] : 260U;
            uint64_t loB = 0ULL; uint64_t hiB = 0ULL;
            run_forward(&ctx, &mb, mb.W, 0U, &loB, &hiB);
            const uint64_t *logitsB = (const uint64_t *)[mb.logits contents];

            uint64_t diff_docB = 0ULL;
            for (uint32_t t = 11U; t < cfg.T; ++t) {
                for (uint32_t v = 0U; v < cfg.V; ++v) {
                    size_t idx = (size_t)t * (size_t)cfg.V + (size_t)v;
                    if (logitsA[idx] != logitsB[idx]) diff_docB += 1ULL;
                }
            }
            free(logitsA);
            uint32_t ef = *(uint32_t *)[ctx.err_buf contents];
            write_out([NSString stringWithFormat:@"DOC_ISO_CHECK doc_iso=%u no_reentry=%u docB_logit_diffs=%llu ef=%u\n",
                       cfg.doc_iso, cfg.no_reentry, diff_docB, ef]);
            clean_exit((ef == 0U && ((cfg.doc_iso != 0U && diff_docB == 0ULL) || (cfg.doc_iso == 0U && diff_docB > 0ULL))) ? 0U : 1U);
            return 0U;
        }

        if (has_flag(args, @"--check-v21-parity")) {
            /* Exact 0-bit live Metal GPU parity audit for Unison v2.1 primitives:
             * 1. prod_rms_norm_fwd (d=16, 4 adversarial rows: zero, 1-ULP, mixed signs, large mags)
             * 2. prod_fold_swiglu_fwd (16 adversarial pairs: zero gate, zero up, +/-1, +/-5, tiny)
             * 3. prod_l1_ema_dir mode=3 (activeL2RmsScale: 8 adversarial (s_prev, g) pairs at k2=5)
             * Prints exact raw u64 words for direct 0-bit diff against native ARM64 Lean oracle. */
            const uint32_t R = 4U, D = 16U;
            id<MTLBuffer> bx = alloc_u64(ctx.dev, R * D);
            id<MTLBuffer> bg = alloc_u64(ctx.dev, D);
            id<MTLBuffer> by = alloc_u64(ctx.dev, R * D);
            id<MTLBuffer> byr = alloc_u64(ctx.dev, R * D);
            id<MTLBuffer> br = alloc_u64(ctx.dev, R);
            uint64_t *px = (uint64_t *)[bx contents];
            uint64_t *pg = (uint64_t *)[bg contents];
            for (uint32_t c = 0U; c < D; ++c) {
                pg[c] = (c % 3U == 0U) ? U2_UNIT : ((c % 3U == 1U) ? (U2_UNIT + (c * 1048576ULL)) : (U2_SIGN64 | (U2_UNIT >> 1U)));
            }
            /* Row 0: all absent; Row 1: single 1-ULP; Row 2: mixed signs; Row 3: large magnitudes */
            for (uint32_t i = 0U; i < R * D; ++i) px[i] = 0ULL;
            px[1U * D + 7U] = 1ULL;
            for (uint32_t c = 0U; c < D; ++c) {
                uint64_t m = ((uint64_t)(c + 1U)) * 3141592ULL;
                px[2U * D + c] = ((c & 1U) != 0U) ? (U2_SIGN64 | m) : m;
                uint64_t lm = ((uint64_t)(c + 1U)) * (1ULL << 31U);
                px[3U * D + c] = ((c % 3U == 0U) ? U2_SIGN64 : 0ULL) | lm;
            }
            id<MTLBuffer> sg = alloc_u64(ctx.dev, D);
            id<MTLBuffer> su = alloc_u64(ctx.dev, D);
            id<MTLBuffer> sy = alloc_u64(ctx.dev, D);
            uint64_t *psg = (uint64_t *)[sg contents];
            uint64_t *psu = (uint64_t *)[su contents];
            for (uint32_t c = 0U; c < D; ++c) {
                if (c == 0U) { psg[c] = 0ULL; psu[c] = U2_UNIT; }
                else if (c == 1U) { psg[c] = U2_UNIT; psu[c] = 0ULL; }
                else {
                    uint64_t gm = ((uint64_t)c * 7340032ULL) + 12345ULL;
                    uint64_t um = ((uint64_t)(D - c) * 5242880ULL) + 54321ULL;
                    psg[c] = ((c & 1U) != 0U) ? (U2_SIGN64 | gm) : gm;
                    psu[c] = ((c & 2U) != 0U) ? (U2_SIGN64 | um) : um;
                }
            }
            const uint32_t L2N = 8U;
            id<MTLBuffer> og = alloc_u64(ctx.dev, L2N);
            id<MTLBuffer> om = alloc_u64(ctx.dev, L2N);
            id<MTLBuffer> os = alloc_u64(ctx.dev, L2N);
            id<MTLBuffer> od = alloc_u64(ctx.dev, L2N);
            uint64_t *pog = (uint64_t *)[og contents];
            uint64_t *pom = (uint64_t *)[om contents];
            uint64_t *pos = (uint64_t *)[os contents];
            uint64_t s_init[8] = {0ULL, 16777216ULL, 16777216ULL, 16777216ULL, 1ULL, 100000000ULL, 10000000000ULL, 123456789ULL};
            uint64_t g_init[8] = {33554432ULL, 0ULL, 16777216ULL, 33554432ULL, 1ULL, 5000000ULL, 50000000000ULL, 987654321ULL};
            for (uint32_t i = 0U; i < L2N; ++i) {
                pos[i] = s_init[i];
                pom[i] = 0ULL;
                pog[i] = ((i & 1U) != 0U && g_init[i] != 0ULL) ? (U2_SIGN64 | g_init[i]) : g_init[i];
            }

            id<MTLCommandBuffer> cb = [ctx.queue commandBuffer];
            id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
            enc_norm_fwd(enc, &ctx, bx, bg, 0U, by, byr, br, R, D, 1U);
            {
                uint32_t gn = D;
                [enc setBuffer:sg offset:0U atIndex:0U];
                [enc setBuffer:su offset:0U atIndex:1U];
                [enc setBuffer:sy offset:0U atIndex:2U];
                [enc setBytes:&gn length:sizeof(gn) atIndex:3U];
                [enc setBuffer:ctx.err_buf offset:0U atIndex:4U];
                enc_1d(enc, ctx.fold_swiglu_fwd, gn);
            }
            {
                uint32_t ocfg[6] = {L2N, 3U, 3U, 5U, 2U, 0U};
                [enc setBuffer:og offset:0U atIndex:0U];
                [enc setBuffer:om offset:0U atIndex:1U];
                [enc setBuffer:os offset:0U atIndex:2U];
                [enc setBuffer:od offset:0U atIndex:3U];
                [enc setBytes:ocfg length:sizeof(ocfg) atIndex:4U];
                [enc setBuffer:ctx.err_buf offset:0U atIndex:5U];
                enc_1d(enc, ctx.l1_ema_dir, L2N);
            }
            [enc endEncoding];
            [cb commit];
            [cb waitUntilCompleted];

            const uint64_t *py = (const uint64_t *)[by contents];
            const uint64_t *pr = (const uint64_t *)[br contents];
            const uint64_t *psy = (const uint64_t *)[sy contents];
            const uint64_t *pos_out = (const uint64_t *)[os contents];
            NSMutableString *s = [NSMutableString string];
            [s appendString:@"GAMMA"];
            for (uint32_t c = 0U; c < D; ++c) [s appendFormat:@" %llu", pg[c]];
            [s appendString:@"\n"];
            for (uint32_t r = 0U; r < R; ++r) {
                [s appendFormat:@"RMS_X %u", r];
                for (uint32_t c = 0U; c < D; ++c) [s appendFormat:@" %llu", px[r * D + c]];
                [s appendString:@"\n"];
                [s appendFormat:@"RMS_Y %u %llu", r, pr[r]];
                for (uint32_t c = 0U; c < D; ++c) [s appendFormat:@" %llu", py[r * D + c]];
                [s appendString:@"\n"];
            }
            [s appendString:@"SWIGLU_IN"];
            for (uint32_t c = 0U; c < D; ++c) [s appendFormat:@" %llu", psg[c]];
            for (uint32_t c = 0U; c < D; ++c) [s appendFormat:@" %llu", psu[c]];
            [s appendString:@"\nSWIGLU_OUT"];
            for (uint32_t c = 0U; c < D; ++c) [s appendFormat:@" %llu", psy[c]];
            [s appendString:@"\n"];
            for (uint32_t i = 0U; i < L2N; ++i) {
                [s appendFormat:@"L2ADAM %u %llu %llu %llu\n", i, s_init[i], g_init[i], pos_out[i]];
            }
            uint32_t ef = *(uint32_t *)[ctx.err_buf contents];
            [s appendFormat:@"V21_PARITY_GPU_DONE ef=%u\n", ef];
            write_out(s);
            clean_exit((ef == 0U) ? 0U : 1U);
            return 0U;
        }

        if (has_flag(args, @"--score-rows")) {
            /* Batch full-width B=24 row scorer for balanced 80-question fact-swap & reply diagnostics.
             * Input binary file: N_rows * (2 + T) uint32_t records: [first, n, tokens[0..T-1]].
             * Scores exact sum of Q40 surprisal intervals for target indices i in [first-1 .. first+n-2]. */
            ctx.use_pos16 = 0U;
            NSString *ckptPath = get_arg(args, @"--ckpt", @"");
            NSString *rowsPath = get_arg(args, @"--rows-file", @"");
            uint32_t B_seq = parse_u32(get_arg(args, @"--B-seq", @"8"));
            ModelCfg cfg;
            uint32_t step_num = 0U; uint32_t k_star = 0U;
            NSData *ckptData = nil;
            if (!load_checkpoint(ckptPath, &cfg, &step_num, &k_star, &ckptData)) {
                write_err(@"ERR: cannot load checkpoint\n"); return 1U;
            }
            if (has_flag(args, @"--doc-iso")) cfg.doc_iso = parse_u32(get_arg(args, @"--doc-iso", @"0"));
            if (has_flag(args, @"--no-reentry")) cfg.no_reentry = parse_u32(get_arg(args, @"--no-reentry", @"0"));
            NSData *rowsData = [NSData dataWithContentsOfFile:rowsPath];
            size_t rec_u32 = (size_t)cfg.T + 2U;
            if (!rowsData || ([rowsData length] % (rec_u32 * sizeof(uint32_t))) != 0U) {
                write_err(@"ERR: invalid --rows-file\n"); return 1U;
            }
            size_t n_rows = [rowsData length] / (rec_u32 * sizeof(uint32_t));
            const uint32_t *raw_rows = (const uint32_t *)[rowsData bytes];

            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, B_seq, leanBin, &mb);
            size_t bytes = mb.pl.total_params * sizeof(uint64_t);
            const uint8_t *raw = (const uint8_t *)[ckptData bytes] + 16U * sizeof(uint64_t);
            memcpy([mb.W contents], raw, bytes);

            uint32_t *toks = (uint32_t *)[mb.tokens_buf contents];
            uint32_t *tgts = (uint32_t *)[mb.targets_buf contents];
            for (size_t base = 0U; base < n_rows; base += (size_t)B_seq) {
                memset(toks, 0, (size_t)mb.N_tok * sizeof(uint32_t));
                memset(tgts, 0, (size_t)mb.N_tok * sizeof(uint32_t));
                uint32_t cnt = (uint32_t)((base + (size_t)B_seq <= n_rows) ? (size_t)B_seq : (n_rows - base));
                for (uint32_t b = 0U; b < cnt; ++b) {
                    const uint32_t *rec = raw_rows + (base + (size_t)b) * rec_u32;
                    const uint32_t *rt = rec + 2U;
                    for (uint32_t t = 0U; t < cfg.T; ++t) {
                        toks[(size_t)b * cfg.T + t] = rt[t];
                        tgts[(size_t)b * cfg.T + t] = (t + 1U < cfg.T) ? rt[t + 1U] : 0U;
                    }
                }
                uint64_t dlo = 0ULL; uint64_t dhi = 0ULL;
                run_forward(&ctx, &mb, mb.W, 0U, &dlo, &dhi);
                const uint64_t *rlo = (const uint64_t *)[mb.loss_lo contents];
                const uint64_t *rhi = (const uint64_t *)[mb.loss_hi contents];
                for (uint32_t b = 0U; b < cnt; ++b) {
                    const uint32_t *rec = raw_rows + (base + (size_t)b) * rec_u32;
                    uint32_t first = rec[0];
                    uint32_t n = rec[1];
                    if (first == 0U || first + n > cfg.T) {
                        write_err(@"ERR: invalid row slice bounds\n"); return 1U;
                    }
                    uint64_t slo = 0ULL; uint64_t shi = 0ULL;
                    size_t row_off = (size_t)b * (size_t)cfg.T;
                    for (uint32_t k = 0U; k < n; ++k) {
                        slo += rlo[row_off + (size_t)(first - 1U + k)];
                        shi += rhi[row_off + (size_t)(first - 1U + k)];
                    }
                    write_out([NSString stringWithFormat:@"ROW %zu %llu %llu\n", base + (size_t)b, slo, shi]);
                }
            }
            uint32_t ef = *(uint32_t *)[ctx.err_buf contents];
            write_out([NSString stringWithFormat:@"SCORE_ROWS_DONE count=%zu step=%u doc_iso=%u no_reentry=%u ef=%u\n",
                       n_rows, step_num, cfg.doc_iso, cfg.no_reentry, ef]);
            clean_exit((ef == 0U) ? 0U : 1U);
            return 0U;
        }

        if (has_flag(args, @"--interactive-gen")) {
            /* Keep checkpoint hot on GPU across interactive multi-turn prompts on stdin (CSV token IDs per line). */
            ctx.use_pos16 = 0U;
            NSString *ckptPath = get_arg(args, @"--ckpt", @"");
            uint32_t maxNew = parse_u32(get_arg(args, @"--max-new", @"64"));
            uint32_t eosId  = parse_u32(get_arg(args, @"--eos-id", @"260"));
            ModelCfg cfg;
            uint32_t step_num = 0U; uint32_t k_star = 0U;
            NSData *ckptData = nil;
            if (!load_checkpoint(ckptPath, &cfg, &step_num, &k_star, &ckptData)) {
                write_err(@"ERR: cannot load checkpoint\n"); return 1U;
            }
            if (has_flag(args, @"--doc-iso")) cfg.doc_iso = parse_u32(get_arg(args, @"--doc-iso", @"0"));
            if (has_flag(args, @"--no-reentry")) cfg.no_reentry = parse_u32(get_arg(args, @"--no-reentry", @"0"));
            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, 1U, leanBin, &mb);
            size_t bytes = mb.pl.total_params * sizeof(uint64_t);
            const uint8_t *raw = (const uint8_t *)[ckptData bytes] + 16U * sizeof(uint64_t);
            memcpy([mb.W contents], raw, bytes);
            write_out([NSString stringWithFormat:@"READY step=%u doc_iso=%u no_reentry=%u\n", step_num, cfg.doc_iso, cfg.no_reentry]);

            uint32_t *out_ids = (uint32_t *)malloc(((size_t)maxNew + 4U) * sizeof(uint32_t));
            NSMutableData *lineBuf = [NSMutableData data];
            uint8_t byte_in = 0U;
            while (fread(&byte_in, 1U, 1U, stdin) == 1U) {
                if (byte_in != 10U) {
                    [lineBuf appendBytes:&byte_in length:1U];
                    continue;
                }
                @autoreleasepool {
                    NSString *line = [[NSString alloc] initWithData:lineBuf encoding:NSUTF8StringEncoding];
                    [lineBuf setLength:0U];
                    NSString *tr = [line stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
                    if ([tr length] == 0U || [tr isEqualToString:@"QUIT"]) break;
                    NSArray<NSString *> *parts = [tr componentsSeparatedByString:@","];
                    uint32_t p_len = (uint32_t)[parts count];
                    uint32_t *prompt = (uint32_t *)malloc((size_t)p_len * sizeof(uint32_t));
                    for (uint32_t i = 0U; i < p_len; ++i) prompt[i] = parse_u32(parts[i]);
                    uint32_t out_len = 0U;
                    run_generate(&ctx, &mb, prompt, p_len, maxNew, eosId, out_ids, &out_len);
                    NSMutableString *outStr = [NSMutableString string];
                    for (uint32_t i = 0U; i < out_len; ++i) {
                        if (i > 0U) [outStr appendString:@","];
                        [outStr appendFormat:@"%u", out_ids[i]];
                    }
                    [outStr appendString:@"\n"];
                    write_out(outStr);
                    free(prompt);
                }
            }
            free(out_ids);
            clean_exit((*(uint32_t *)[ctx.err_buf contents] == 0U) ? 0U : 1U);
            return 0U;
        }

        if (has_flag(args, @"--generate")) {
            NSString *ckptPath = get_arg(args, @"--ckpt", @"");
            NSString *promptCsv = get_arg(args, @"--prompt-ids", @"256");
            uint32_t maxNew = parse_u32(get_arg(args, @"--max-new", @"64"));
            uint32_t eosId  = parse_u32(get_arg(args, @"--eos-id", @"260"));

            ModelCfg cfg;
            uint32_t step_num = 0U; uint32_t k_star = 0U;
            NSData *ckptData = nil;
            if (!load_checkpoint(ckptPath, &cfg, &step_num, &k_star, &ckptData)) {
                write_err(@"ERR: cannot load checkpoint\n"); return 1U;
            }
            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, 1U, leanBin, &mb);
            size_t bytes = mb.pl.total_params * sizeof(uint64_t);
            const uint8_t *raw = (const uint8_t *)[ckptData bytes] + 16U * sizeof(uint64_t);
            memcpy([mb.W contents], raw, bytes);

            NSArray<NSString *> *parts = [promptCsv componentsSeparatedByString:@","];
            uint32_t p_len = (uint32_t)[parts count];
            uint32_t *prompt = (uint32_t *)malloc((size_t)p_len * sizeof(uint32_t));
            for (uint32_t i = 0U; i < p_len; ++i) prompt[i] = parse_u32(parts[i]);

            uint32_t *out_ids = (uint32_t *)malloc(((size_t)maxNew + 4U) * sizeof(uint32_t));
            uint32_t out_len = 0U;
            run_generate(&ctx, &mb, prompt, p_len, maxNew, eosId, out_ids, &out_len);

            NSMutableString *outStr = [NSMutableString string];
            for (uint32_t i = 0U; i < out_len; ++i) {
                if (i > 0U) [outStr appendString:@","];
                [outStr appendFormat:@"%u", out_ids[i]];
            }
            [outStr appendString:@"\n"];
            write_out(outStr);
            free(prompt);
            free(out_ids);
            return (*(uint32_t *)[ctx.err_buf contents] == 0U) ? 0U : 1U;
        }

        if (has_flag(args, @"--tier2-slice")) {
            /* Export live checkpoint Layer-0 norm, SFT-GLU, Reentry-scan, final logits & surprisal for Lean oracle audit */
            NSString *ckptPath = get_arg(args, @"--ckpt", @"");
            NSString *promptCsv = get_arg(args, @"--prompt-ids", @"10,20,30,40");
            uint32_t targetId = parse_u32(get_arg(args, @"--target-id", @"50"));

            ModelCfg cfg;
            uint32_t step_num = 0U; uint32_t k_star = 0U;
            NSData *ckptData = nil;
            if (!load_checkpoint(ckptPath, &cfg, &step_num, &k_star, &ckptData)) {
                write_err(@"ERR: cannot load checkpoint\n"); return 1U;
            }
            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, 1U, leanBin, &mb);
            size_t bytes = mb.pl.total_params * sizeof(uint64_t);
            const uint8_t *raw = (const uint8_t *)[ckptData bytes] + 16U * sizeof(uint64_t);
            memcpy([mb.W contents], raw, bytes);

            NSArray<NSString *> *parts = [promptCsv componentsSeparatedByString:@","];
            uint32_t p_len = (uint32_t)[parts count];
            uint32_t *toks = (uint32_t *)[mb.tokens_buf contents];
            uint32_t *tgts = (uint32_t *)[mb.targets_buf contents];
            for (uint32_t i = 0U; i < cfg.T; ++i) {
                toks[i] = (i < p_len) ? parse_u32(parts[i]) : 0U;
                tgts[i] = (i + 1U < p_len) ? parse_u32(parts[i + 1U]) : targetId;
            }
            uint64_t lo = 0ULL; uint64_t hi = 0ULL;
            run_forward(&ctx, &mb, mb.W, 1U, &lo, &hi);

            uint32_t pos = (p_len > 0U) ? (p_len - 1U) : 0U;
            uint32_t d = cfg.d;
            uint32_t df = cfg.d_ffn;
            uint32_t V = cfg.V;
            uint64_t *W = (uint64_t *)[mb.W contents];
            uint64_t *x0 = (uint64_t *)[mb.acts[0].x_in contents] + (size_t)pos * d;
            uint64_t *n1 = (uint64_t *)[mb.acts[0].n1 contents] + (size_t)pos * d;
            uint64_t *g1 = W + mb.pl.layer_base[0] + mb.pl.loff_g1;
            uint64_t *fg = (uint64_t *)[mb.acts[0].f1_gate contents] + (size_t)pos * df;
            uint64_t *fu = (uint64_t *)[mb.acts[0].f1_up contents] + (size_t)pos * df;
            uint64_t *fy = (uint64_t *)[mb.acts[0].f1_glu contents] + (size_t)pos * df;
            uint64_t *xm = (uint64_t *)[mb.acts[0].x_mid contents];
            uint64_t *hp = (uint64_t *)[mb.acts[0].H_prev contents];
            uint64_t *lgt = (uint64_t *)[mb.logits contents] + (size_t)pos * V;
            uint64_t *dlgt = (uint64_t *)[mb.dlogits contents] + (size_t)pos * V;
            uint64_t *llo = (uint64_t *)[mb.loss_lo contents];
            uint64_t *lhi = (uint64_t *)[mb.loss_hi contents];

            NSMutableString *out = [NSMutableString stringWithFormat:@"META d=%u df=%u V=%u pos=%u target=%u surp_lo=%llu surp_hi=%llu ef=%u arch=%u\n",
                                    d, df, V, pos, tgts[pos], llo[pos], lhi[pos], *(uint32_t *)[ctx.err_buf contents], cfg.arch_mode];
            [out appendString:@"X0"]; for (uint32_t i = 0U; i < d; ++i) [out appendFormat:@" %llu", x0[i]]; [out appendString:@"\n"];
            [out appendString:@"G1"]; for (uint32_t i = 0U; i < d; ++i) [out appendFormat:@" %llu", g1[i]]; [out appendString:@"\n"];
            [out appendString:@"N1"]; for (uint32_t i = 0U; i < d; ++i) [out appendFormat:@" %llu", n1[i]]; [out appendString:@"\n"];
            [out appendString:@"FG"]; for (uint32_t i = 0U; i < df; ++i) [out appendFormat:@" %llu", fg[i]]; [out appendString:@"\n"];
            [out appendString:@"FU"]; for (uint32_t i = 0U; i < df; ++i) [out appendFormat:@" %llu", fu[i]]; [out appendString:@"\n"];
            [out appendString:@"FY"]; for (uint32_t i = 0U; i < df; ++i) [out appendFormat:@" %llu", fy[i]]; [out appendString:@"\n"];
            [out appendString:@"XMID0"]; for (uint32_t t = 0U; t <= pos; ++t) [out appendFormat:@" %llu", xm[(size_t)t * d]]; [out appendString:@"\n"];
            [out appendString:@"HPREV0"]; for (uint32_t t = 0U; t <= pos; ++t) [out appendFormat:@" %llu", hp[(size_t)t * d]]; [out appendString:@"\n"];
            [out appendString:@"LOGITS"]; for (uint32_t i = 0U; i < V; ++i) [out appendFormat:@" %llu", lgt[i]]; [out appendString:@"\n"];
            [out appendString:@"DLOGITS"]; for (uint32_t i = 0U; i < V; ++i) [out appendFormat:@" %llu", dlgt[i]]; [out appendString:@"\n"];
            write_out(out);
            return (*(uint32_t *)[ctx.err_buf contents] == 0U) ? 0U : 1U;
        }

        if (has_flag(args, @"--init-ckpt")) {
            NSString *ckptOut = get_arg(args, @"--ckpt-out", @"unison_v2/checkpoints/init.u2ckpt");
            ModelCfg cfg;
            cfg.d     = parse_u32(get_arg(args, @"--d", @"256"));
            cfg.L     = parse_u32(get_arg(args, @"--L", @"4"));
            cfg.H     = parse_u32(get_arg(args, @"--H", @"4"));
            cfg.d_ffn = parse_u32(get_arg(args, @"--d-ffn", [NSString stringWithFormat:@"%u", cfg.d * 2U]));
            cfg.T     = parse_u32(get_arg(args, @"--T", @"256"));
            cfg.V     = parse_u32(get_arg(args, @"--V", @"2048"));
            cfg.score_shift = qk_score_shift(cfg.d / cfg.H);
            cfg.logit_shift = half_depth_shift(cfg.d);
            cfg.opt_mode = 0U;
            cfg.k1 = bit_floor_log2(2U * cfg.L - 1U) + 1U;
            cfg.k2 = 2U * cfg.k1;
            cfg.step_policy = 1U;
            cfg.arch_mode   = parse_u32(get_arg(args, @"--arch-v2", @"0"));
            cfg.ffn_acts    = parse_u32(get_arg(args, @"--ffn-acts", @"2"));
            cfg.zero_init_proj = parse_u32(get_arg(args, @"--zero-init-proj", @"0"));
            cfg.wd_off      = parse_u32(get_arg(args, @"--wd-off", @"0"));
            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, 1U, leanBin, &mb);
            save_checkpoint(ckptOut, &mb, 0U, 7U);
            write_out([NSString stringWithFormat:@"INIT_CKPT_OK path=%@ params=%zu\n", ckptOut, mb.pl.total_params]);
            return 0U;
        }

        if (has_flag(args, @"--grad-check")) {
            ModelCfg cfg;
            cfg.d = 64U; cfg.L = 2U; cfg.H = 2U; cfg.d_ffn = 128U; cfg.T = 32U; cfg.V = 272U;
            cfg.score_shift = qk_score_shift(cfg.d / cfg.H);
            cfg.logit_shift = half_depth_shift(cfg.d);
            cfg.opt_mode = 1U;
            cfg.k1 = bit_floor_log2(2U * cfg.L - 1U) + 1U;
            cfg.k2 = 2U * cfg.k1;
            cfg.step_policy = 1U;
            cfg.arch_mode   = parse_u32(get_arg(args, @"--arch-v2", @"2"));
            cfg.ffn_acts    = parse_u32(get_arg(args, @"--ffn-acts", @"1"));
            cfg.zero_init_proj = 0U;
            cfg.wd_off      = 0U;
            cfg.doc_iso     = parse_u32(get_arg(args, @"--doc-iso", @"0"));
            cfg.no_reentry  = parse_u32(get_arg(args, @"--no-reentry", @"0"));
            cfg.v21_flags   = parse_v21_flags(args, (cfg.arch_mode >= 3U) ? 15U : 0U);
            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, 2U, leanBin, &mb);

            /* Perturb W slightly away from exact symmetric WHT init so every path has rich non-degenerate gradients */
            uint64_t *W = (uint64_t *)[mb.W contents];
            for (size_t i = 0U; i < mb.pl.total_params; ++i) {
                uint64_t hmix = ((uint64_t)i * 2654435761ULL) ^ ((uint64_t)i >> 7U);
                uint64_t delta_mag = (hmix & 0xFFFFFULL) + 1U;
                uint64_t delta = ((hmix & (1ULL << 21U)) != 0ULL) ? (U2_SIGN64 | delta_mag) : delta_mag;
                W[i] = host_dp64_add(W[i], delta);
            }

            uint32_t *toks = (uint32_t *)[mb.tokens_buf contents];
            uint32_t *tgts = (uint32_t *)[mb.targets_buf contents];
            for (uint32_t i = 0U; i < mb.N_tok; ++i) {
                toks[i] = (i * 17U + 3U) % 256U;
                tgts[i] = (i * 23U + 11U) % 256U;
            }
            /* Inject real [EOS]=260 boundaries inside both sequences to stress-test DocIsolation! */
            toks[5U] = 260U; toks[15U] = 260U;
            toks[cfg.T + 7U] = 260U; toks[cfg.T + 19U] = 260U;

            uint64_t lo0 = 0ULL; uint64_t hi0 = 0ULL;
            run_forward(&ctx, &mb, mb.W, 1U, &lo0, &hi0);
            run_backward(&ctx, &mb, 1U);

            /* Save analytic gradient copy */
            size_t P = mb.pl.total_params;
            uint64_t *G_ref = (uint64_t *)malloc(P * sizeof(uint64_t));
            memcpy(G_ref, [mb.G contents], P * sizeof(uint64_t));

            const struct { NSString *name; size_t base; size_t count; } groups[15] = {
                {@"E",     mb.pl.off_E,                             (size_t)cfg.V * cfg.d},
                {@"Wout",  mb.pl.off_Wout,                          (size_t)cfg.V * cfg.d},
                {@"gf",    mb.pl.off_gf,                            cfg.d},
                {@"l0.g1", mb.pl.layer_base[0] + mb.pl.loff_g1,     cfg.d},
                {@"l0.wq", mb.pl.layer_base[0] + mb.pl.loff_wq,     (size_t)cfg.d * cfg.d},
                {@"l0.wk", mb.pl.layer_base[0] + mb.pl.loff_wk,     (size_t)cfg.d * cfg.d},
                {@"l0.wv", mb.pl.layer_base[0] + mb.pl.loff_wv,     (size_t)cfg.d * cfg.d},
                {@"l0.wo", mb.pl.layer_base[0] + mb.pl.loff_wo,     (size_t)cfg.d * cfg.d},
                {@"l0.g2", mb.pl.layer_base[0] + mb.pl.loff_g2,     cfg.d},
                {@"l0.wg", mb.pl.layer_base[0] + mb.pl.loff_wg,     (size_t)cfg.d_ffn * cfg.d},
                {@"l0.wu", mb.pl.layer_base[0] + mb.pl.loff_wu,     (size_t)cfg.d_ffn * cfg.d},
                {@"l0.wd", mb.pl.layer_base[0] + mb.pl.loff_wd,     (size_t)cfg.d * cfg.d_ffn},
                {@"l1.wq", mb.pl.layer_base[1] + mb.pl.loff_wq,     (size_t)cfg.d * cfg.d},
                {@"l1.wg", mb.pl.layer_base[1] + mb.pl.loff_wg,     (size_t)cfg.d_ffn * cfg.d},
                {@"l1.wd", mb.pl.layer_base[1] + mb.pl.loff_wd,     (size_t)cfg.d * cfg.d_ffn},
            };

            /* h = 2^-11 = 1 << 13 in B=24 (optimal eps^(1/3) FD step for B=24) => 2*h = 2^-10 => g_fd_B24 = diff_{2*Q40} >> 7 */
            uint64_t h_pos = (1ULL << 13U);
            uint64_t h_neg = U2_SIGN64 | h_pos;

            for (uint32_t g = 0U; g < 15U; ++g) {
                size_t best_idx = groups[g].base;
                uint64_t best_mag = 0ULL;
                for (size_t k = 0U; k < groups[g].count; ++k) {
                    uint64_t w = G_ref[groups[g].base + k];
                    uint64_t m = w & U2_MAG64;
                    if (m > best_mag) { best_mag = m; best_idx = groups[g].base + k; }
                }
                uint64_t orig = W[best_idx];
                uint64_t a_word = G_ref[best_idx];
                uint32_t a_dir = (uint32_t)((a_word >> 63U) & 1ULL);
                uint64_t a_mag = a_word & U2_MAG64;

                /* L_sum(W + h) */
                W[best_idx] = host_dp64_add(orig, h_pos);
                uint64_t d1 = 0ULL; uint64_t d2 = 0ULL;
                run_forward(&ctx, &mb, mb.W, 0U, &d1, &d2);
                uint64_t *llo = (uint64_t *)[mb.loss_lo contents];
                uint64_t *lhi = (uint64_t *)[mb.loss_hi contents];
                uint64_t sum_p = 0ULL;
                for (uint32_t i = 0U; i < mb.N_tok; ++i) sum_p += llo[i] + lhi[i];

                /* L_sum(W - h) */
                W[best_idx] = host_dp64_add(orig, h_neg);
                run_forward(&ctx, &mb, mb.W, 0U, &d1, &d2);
                uint64_t sum_m = 0ULL;
                for (uint32_t i = 0U; i < mb.N_tok; ++i) sum_m += llo[i] + lhi[i];

                W[best_idx] = orig;

                uint32_t fd_dir = (sum_m > sum_p) ? 1U : 0U;
                uint64_t diff = (sum_p >= sum_m) ? (sum_p - sum_m) : (sum_m - sum_p);
                uint64_t fd_mag = (diff + 64ULL) >> 7U;

                write_out([NSString stringWithFormat:@"GRADCHK group=%@ idx=%zu analytic_dir=%u analytic_mag=%llu fd_dir=%u fd_mag=%llu\n",
                           groups[g].name, best_idx - groups[g].base, a_dir, a_mag, fd_dir, fd_mag]);
            }
            free(G_ref);
            uint32_t ef = *(uint32_t *)[ctx.err_buf contents];
            write_out([NSString stringWithFormat:@"GRADCHK_DONE ef=%u\n", ef]);
            return (ef == 0U) ? 0U : 1U;
        }

        if (has_flag(args, @"--disjoint-xray")) {
            NSString *ckptPath = get_arg(args, @"--ckpt", @"");
            NSString *dataPath = get_arg(args, @"--data", @"");
            uint32_t B_seq = parse_u32(get_arg(args, @"--B-seq", @"8"));
            uint32_t dir_accum = parse_u32(get_arg(args, @"--dir-accum", @"8"));
            ModelCfg cfg; uint32_t step_num = 0U; uint32_t k_star = 0U; NSData *ckptData = nil;
            if (!load_checkpoint(ckptPath, &cfg, &step_num, &k_star, &ckptData)) { write_err(@"ERR load ckpt\n"); return 1U; }
            cfg.step_policy = 3U; /* raw total shift = k directly! */
            NSData *dData = [NSData dataWithContentsOfFile:dataPath];
            const uint32_t *stream = (const uint32_t *)[dData bytes];
            size_t slen = [dData length] / sizeof(uint32_t);
            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, B_seq, leanBin, &mb);
            size_t bytes = mb.pl.total_params * sizeof(uint64_t);
            const uint8_t *raw = (const uint8_t *)[ckptData bytes] + 16U * sizeof(uint64_t);
            memcpy([mb.W contents], raw, bytes);

            /* 1. Accumulate clean gradient G over `dir_accum` batches (e.g. 32,768 tokens) */
            for (uint32_t a = 0U; a < dir_accum; ++a) {
                load_batch_from_stream(&mb, stream, slen, (uint64_t)a * (uint64_t)B_seq);
                uint64_t lo = 0ULL; uint64_t hi = 0ULL;
                run_forward(&ctx, &mb, mb.W, 1U, &lo, &hi);
                run_backward(&ctx, &mb, (a == 0U) ? 1U : 0U);
            }
            /* Print attention max-weight stats on last dir batch */
            for (uint32_t l = 0U; l < cfg.L; ++l) {
                uint64_t *P_a = (uint64_t *)[mb.acts[l].P_attn contents];
                uint32_t tt = cfg.T - 2U;
                NSMutableString *al = [NSMutableString stringWithFormat:@"ATTN_L%u(t=%u):", l, tt];
                for (uint32_t h = 0U; h < cfg.H; ++h) {
                    uint64_t *row = P_a + (((size_t)h * cfg.T + tt) * cfg.T);
                    uint32_t bj = 0U; uint64_t bm = 0ULL;
                    for (uint32_t j = 0U; j <= tt; ++j) {
                        if (row[j] > bm) { bm = row[j]; bj = j; }
                    }
                    [al appendFormat:@" h%u(j=%u,p=%llu.%03llu)", h, bj, bm >> 24U, ((bm & ((1ULL<<24U)-1ULL)) * 1000ULL) >> 24U];
                }
                [al appendString:@"\n"];
                write_out(al);
            }
            /* 2. Compute THREE directions on exact same gradient & checkpoint state:
             *    (A) D_sign: -sign(G_dir) / 2^k1 (step_num=1 unit sign)
             *    (B) D_gs:   -G_dir / max(S_ckpt, |G_dir|) (RMS/L1-preconditioned fresh gradient, restart_only=1)
             *    (C) D_mom:  -M_new / max(S_new, |M_new|) (actual L1-EMA momentum direction from ckpt M,S!) */
            uint32_t P = (uint32_t)mb.pl.total_params;
            uint64_t *D_sign = (uint64_t *)malloc(bytes);
            uint64_t *D_gs   = (uint64_t *)malloc(bytes);
            uint64_t *D_mom  = (uint64_t *)malloc(bytes);
            {
                uint32_t ccfg[6] = {P, 1U, cfg.k1, cfg.k2, 1U, 0U};
                id<MTLCommandBuffer> cb = [ctx.queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setBuffer:mb.G offset:0U atIndex:0U];
                [enc setBuffer:mb.M_opt offset:0U atIndex:1U];
                [enc setBuffer:mb.S_opt offset:0U atIndex:2U];
                [enc setBuffer:mb.D_opt offset:0U atIndex:3U];
                [enc setBytes:ccfg length:sizeof(ccfg) atIndex:4U];
                [enc setBuffer:ctx.err_buf offset:0U atIndex:5U];
                enc_1d(enc, ctx.l1_ema_dir, P);
                [enc endEncoding]; [cb commit]; [cb waitUntilCompleted];
                memcpy(D_sign, [mb.D_opt contents], bytes);
            }
            /* Restore ckpt M_opt, S_opt to compute D_gs and D_mom */
            memcpy([mb.M_opt contents], raw + bytes, bytes);
            memcpy([mb.S_opt contents], raw + 2U * bytes, bytes);
            {
                uint32_t ccfg[6] = {P, 1U, cfg.k1, cfg.k2, step_num + 1U, 1U};
                id<MTLCommandBuffer> cb = [ctx.queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setBuffer:mb.G offset:0U atIndex:0U];
                [enc setBuffer:mb.M_opt offset:0U atIndex:1U];
                [enc setBuffer:mb.S_opt offset:0U atIndex:2U];
                [enc setBuffer:mb.D_opt offset:0U atIndex:3U];
                [enc setBytes:ccfg length:sizeof(ccfg) atIndex:4U];
                [enc setBuffer:ctx.err_buf offset:0U atIndex:5U];
                enc_1d(enc, ctx.l1_ema_dir, P);
                [enc endEncoding]; [cb commit]; [cb waitUntilCompleted];
                memcpy(D_gs, [mb.D_opt contents], bytes);
            }
            {
                uint32_t ccfg[6] = {P, 1U, cfg.k1, cfg.k2, step_num + 1U, 0U};
                id<MTLCommandBuffer> cb = [ctx.queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setBuffer:mb.G offset:0U atIndex:0U];
                [enc setBuffer:mb.M_opt offset:0U atIndex:1U];
                [enc setBuffer:mb.S_opt offset:0U atIndex:2U];
                [enc setBuffer:mb.D_opt offset:0U atIndex:3U];
                [enc setBytes:ccfg length:sizeof(ccfg) atIndex:4U];
                [enc setBuffer:ctx.err_buf offset:0U atIndex:5U];
                enc_1d(enc, ctx.l1_ema_dir, P);
                [enc endEncoding]; [cb commit]; [cb waitUntilCompleted];
                memcpy(D_mom, [mb.D_opt contents], bytes);
            }
            /* Load DISJOINT selection batch (2 * B_seq = 8,192 tokens) */
            uint64_t sel_seq = (uint64_t)dir_accum * (uint64_t)B_seq;
            MetalCtx *ctx_p = &ctx;
            ModelBuffers *mb_p = &mb;
            uint64_t (^eval_disj)(id<MTLBuffer>) = ^uint64_t(id<MTLBuffer> Wb) {
                uint64_t shi = 0ULL;
                for (uint32_t s = 0U; s < 2U; ++s) {
                    load_batch_from_stream(mb_p, stream, slen, sel_seq + (uint64_t)s * (uint64_t)B_seq);
                    uint64_t l0 = 0ULL; uint64_t h0 = 0ULL;
                    run_forward(ctx_p, mb_p, Wb, 0U, &l0, &h0);
                    shi += h0;
                }
                return (shi + 1ULL) / 2ULL;
            };
            uint64_t base_hi = eval_disj(mb.W);
            write_out([NSString stringWithFormat:@"XRAY_BASE dir_tok=%u sel_tok=%u base_disj_hi=%@\n",
                       dir_accum * mb.N_tok, 2U * mb.N_tok, q40_to_decimal6(base_hi)]);

            /* First compare the 3 directions on ALL_BODY_NO_WOUT and ALL_TOTAL */
            uint64_t *D_buf = (uint64_t *)[mb.D_opt contents];
            size_t d = cfg.d;
            size_t df = cfg.d_ffn;
            uint32_t ks[8] = {5U, 6U, 7U, 8U, 9U, 10U, 11U, 12U};
            uint64_t *dlist[3] = {D_sign, D_gs, D_mom};
            NSString *dnames[3] = {@"SIGN", @"G_OVER_S", @"MOM_M_OVER_S"};
            for (uint32_t di = 0U; di < 3U; ++di) {
                for (uint32_t drop_wo = 0U; drop_wo < 2U; ++drop_wo) {
                    memcpy(D_buf, dlist[di], bytes);
                    if (drop_wo != 0U) memset(D_buf + mb.pl.off_Wout, 0, (size_t)cfg.V * d * sizeof(uint64_t));
                    uint32_t best_k = 0U; uint64_t best_h = base_hi;
                    NSMutableString *ln = [NSMutableString stringWithFormat:@"DIR %@(%@):", dnames[di], drop_wo ? @"NO_WOUT" : @"ALL"];
                    for (uint32_t ki = 0U; ki < 8U; ++ki) {
                        apply_candidate_step(&ctx, &mb, mb.W_cand, ks[ki]);
                        uint64_t h1 = eval_disj(mb.W_cand);
                        if (h1 < best_h) { best_h = h1; best_k = ks[ki]; }
                        if (h1 < base_hi) [ln appendFormat:@" k%u=-%@", ks[ki], q40_to_decimal6(base_hi - h1)];
                        else [ln appendFormat:@" k%u=+%@", ks[ki], q40_to_decimal6(h1 - base_hi)];
                    }
                    [ln appendFormat:@" | BEST=k%u\n", best_k];
                    write_out(ln);
                }
            }

            /* Granular per-family X-ray using D_mom (the real optimizer direction!) across raw shifts k5..k12 */
            NSString *fnames[9] = {@"W_out", @"E", @"gf", @"g1_g2", @"WQ_WK", @"WV", @"WO", @"Wg_Wu", @"Wd"};
            for (uint32_t fi = 0U; fi < 9U; ++fi) {
                memset(D_buf, 0, bytes);
                if (fi == 0U) {
                    memcpy(D_buf + mb.pl.off_Wout, D_mom + mb.pl.off_Wout, (size_t)cfg.V * d * sizeof(uint64_t));
                } else if (fi == 1U) {
                    memcpy(D_buf + mb.pl.off_E, D_mom + mb.pl.off_E, (size_t)cfg.V * d * sizeof(uint64_t));
                } else if (fi == 2U) {
                    memcpy(D_buf + mb.pl.off_gf, D_mom + mb.pl.off_gf, d * sizeof(uint64_t));
                } else {
                    for (uint32_t lyr = 0U; lyr < cfg.L; ++lyr) {
                        size_t lb = mb.pl.layer_base[lyr];
                        if (fi == 3U) {
                            memcpy(D_buf + lb + mb.pl.loff_g1, D_mom + lb + mb.pl.loff_g1, d * sizeof(uint64_t));
                            memcpy(D_buf + lb + mb.pl.loff_g2, D_mom + lb + mb.pl.loff_g2, d * sizeof(uint64_t));
                        } else if (fi == 4U) {
                            memcpy(D_buf + lb + mb.pl.loff_wq, D_mom + lb + mb.pl.loff_wq, d * d * sizeof(uint64_t));
                            memcpy(D_buf + lb + mb.pl.loff_wk, D_mom + lb + mb.pl.loff_wk, d * d * sizeof(uint64_t));
                        } else if (fi == 5U) {
                            memcpy(D_buf + lb + mb.pl.loff_wv, D_mom + lb + mb.pl.loff_wv, d * d * sizeof(uint64_t));
                        } else if (fi == 6U) {
                            memcpy(D_buf + lb + mb.pl.loff_wo, D_mom + lb + mb.pl.loff_wo, d * d * sizeof(uint64_t));
                        } else if (fi == 7U) {
                            memcpy(D_buf + lb + mb.pl.loff_wg, D_mom + lb + mb.pl.loff_wg, df * d * sizeof(uint64_t));
                            memcpy(D_buf + lb + mb.pl.loff_wu, D_mom + lb + mb.pl.loff_wu, df * d * sizeof(uint64_t));
                        } else if (fi == 8U) {
                            memcpy(D_buf + lb + mb.pl.loff_wd, D_mom + lb + mb.pl.loff_wd, d * df * sizeof(uint64_t));
                        }
                    }
                }
                uint32_t best_k = 0U; uint64_t best_h = base_hi;
                NSMutableString *ln = [NSMutableString stringWithFormat:@"FAM_MOM %@:", fnames[fi]];
                for (uint32_t ki = 0U; ki < 8U; ++ki) {
                    apply_candidate_step(&ctx, &mb, mb.W_cand, ks[ki]);
                    uint64_t h1 = eval_disj(mb.W_cand);
                    if (h1 < best_h) { best_h = h1; best_k = ks[ki]; }
                    if (h1 < base_hi) [ln appendFormat:@" k%u=-%@", ks[ki], q40_to_decimal6(base_hi - h1)];
                    else [ln appendFormat:@" k%u=+%@", ks[ki], q40_to_decimal6(h1 - base_hi)];
                }
                [ln appendFormat:@" | BEST=k%u\n", best_k];
                write_out(ln);
            }
            free(D_sign); free(D_gs); free(D_mom);
            return 0U;
        }

        if (has_flag(args, @"--diag-ckpt")) {
            NSString *ckptPath = get_arg(args, @"--ckpt", @"");
            NSString *dataPath = get_arg(args, @"--data", @"");
            uint32_t B_seq = parse_u32(get_arg(args, @"--B-seq", @"16"));
            ModelCfg cfg; uint32_t step_num = 0U; uint32_t k_star = 0U; NSData *ckptData = nil;
            if (!load_checkpoint(ckptPath, &cfg, &step_num, &k_star, &ckptData)) { write_err(@"ERR load ckpt\n"); return 1U; }
            cfg.step_policy = parse_u32(get_arg(args, @"--step-policy", [NSString stringWithFormat:@"%u", cfg.step_policy]));
            NSData *dData = [NSData dataWithContentsOfFile:dataPath];
            const uint32_t *stream = (const uint32_t *)[dData bytes];
            size_t slen = [dData length] / sizeof(uint32_t);
            ModelBuffers mb;
            alloc_model_buffers(&ctx, cfg, B_seq, leanBin, &mb);
            size_t bytes = mb.pl.total_params * sizeof(uint64_t);
            const uint8_t *raw = (const uint8_t *)[ckptData bytes] + 16U * sizeof(uint64_t);
            memcpy([mb.W contents], raw, bytes);
            memcpy([mb.M_opt contents], raw + bytes, bytes);
            memcpy([mb.S_opt contents], raw + 2U * bytes, bytes);

            load_batch_from_stream(&mb, stream, slen, 0ULL);
            uint64_t lo0 = 0ULL; uint64_t hi0 = 0ULL;
            run_forward(&ctx, &mb, mb.W, 1U, &lo0, &hi0);
            run_backward(&ctx, &mb, 1U);

            /* Per-token stats & top-1 accuracy */
            uint64_t *llo = (uint64_t *)[mb.loss_lo contents];
            uint64_t *lgt = (uint64_t *)[mb.logits contents];
            uint32_t *tgts = (uint32_t *)[mb.targets_buf contents];
            uint32_t exact_ok = 0U;
            uint32_t hi_loss_cnt = 0U;
            uint64_t max_loss = 0ULL;
            uint64_t min_loss = 0xFFFFFFFFFFFFFFFFULL;
            for (uint32_t i = 0U; i < mb.N_tok; ++i) {
                if (llo[i] > max_loss) max_loss = llo[i];
                if (llo[i] < min_loss) min_loss = llo[i];
                if (llo[i] > (2ULL << 40U)) hi_loss_cnt += 1U;
                /* Check argmax of logits[i] */
                uint32_t best_v = 0U; uint64_t best_w = lgt[(size_t)i * cfg.V];
                for (uint32_t v = 1U; v < cfg.V; ++v) {
                    uint64_t w = lgt[(size_t)i * cfg.V + v];
                    uint32_t bd = (uint32_t)((best_w >> 63U) & 1ULL); uint64_t bm = best_w & U2_MAG64;
                    uint32_t wd = (uint32_t)((w >> 63U) & 1ULL);      uint64_t wm = w & U2_MAG64;
                    BOOL gt = NO;
                    if (wd == 0U && bd == 1U) gt = (wm > 0ULL || bm > 0ULL);
                    else if (wd == 0U && bd == 0U) gt = (wm > bm);
                    else if (wd == 1U && bd == 1U) gt = (wm < bm);
                    if (gt) { best_w = w; best_v = v; }
                }
                if (best_v == tgts[i]) exact_ok += 1U;
            }
            write_out([NSString stringWithFormat:@"DIAG base=[%@,%@] top1=%u/%u min=%@ max=%@ gt2nats=%u\n",
                       q40_to_decimal6(lo0), q40_to_decimal6(hi0), exact_ok, mb.N_tok,
                       q40_to_decimal6(min_loss), q40_to_decimal6(max_loss), hi_loss_cnt]);
            /* Per-position average loss (t=0..T-1) + Layer 0..L-1 head attention peak stats on seq 0! */
            if (cfg.T <= 128U) {
                NSMutableString *pl = [NSMutableString stringWithString:@"POS_LOSS:"];
                for (uint32_t t = 0U; t < cfg.T; ++t) {
                    uint64_t ps = 0ULL;
                    for (uint32_t b = 0U; b < B_seq; ++b) ps += llo[(size_t)b * cfg.T + t];
                    ps /= (uint64_t)B_seq;
                    [pl appendFormat:@" %u=%@", t, q40_to_decimal6(ps)];
                }
                [pl appendString:@"\n"];
                write_out(pl);
                for (uint32_t l = 0U; l < cfg.L; ++l) {
                    uint64_t *P_a = (uint64_t *)[mb.acts[l].P_attn contents];
                    NSMutableString *al = [NSMutableString stringWithFormat:@"ATTN_L%u(t=%u):", l, cfg.T - 2U];
                    uint32_t tt = cfg.T - 2U;
                    for (uint32_t h = 0U; h < cfg.H; ++h) {
                        uint64_t *row = P_a + (((size_t)h * cfg.T + tt) * cfg.T);
                        uint32_t bj = 0U; uint64_t bm = 0ULL;
                        for (uint32_t j = 0U; j <= tt; ++j) {
                            if (row[j] > bm) { bm = row[j]; bj = j; }
                        }
                        [al appendFormat:@" h%u(j=%u,p=%llu.%03llu)", h, bj, bm >> 24U, ((bm & ((1ULL<<24U)-1ULL)) * 1000ULL) >> 24U];
                    }
                    [al appendString:@"\n"];
                    write_out(al);
                }
            }

            /* Compare 1D step curves for: (0) current M/S, (1) fresh -G/S, (2) -G/S on E+gf only, (3) -G/S on L0..L1 only */
            uint32_t P = (uint32_t)mb.pl.total_params;
            for (uint32_t mode = 0U; mode < 4U; ++mode) {
                uint32_t ccfg[6] = {P, cfg.opt_mode, cfg.k1, cfg.k2, step_num + 1U, (mode == 0U) ? 0U : 1U};
                /* Restore M/S before computing direction */
                memcpy([mb.M_opt contents], raw + bytes, bytes);
                memcpy([mb.S_opt contents], raw + 2U * bytes, bytes);
                id<MTLCommandBuffer> cb = [ctx.queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setBuffer:mb.G offset:0U atIndex:0U];
                [enc setBuffer:mb.M_opt offset:0U atIndex:1U];
                [enc setBuffer:mb.S_opt offset:0U atIndex:2U];
                [enc setBuffer:mb.D_opt offset:0U atIndex:3U];
                [enc setBytes:ccfg length:sizeof(ccfg) atIndex:4U];
                [enc setBuffer:ctx.err_buf offset:0U atIndex:5U];
                enc_1d(enc, ctx.l1_ema_dir, P);
                [enc endEncoding]; [cb commit]; [cb waitUntilCompleted];

                uint64_t *D = (uint64_t *)[mb.D_opt contents];
                size_t split_off = mb.pl.layer_base[0];
                if (mode == 2U) { for (size_t i = split_off; i < P; ++i) D[i] = 0ULL; }
                if (mode == 3U) { for (size_t i = 0U; i < split_off; ++i) D[i] = 0ULL; }

                /* Print alignment <G, -D> */
                uint64_t *Gp = (uint64_t *)[mb.G contents];
                __uint128_t al_h = 0U; __uint128_t al_r = 0U;
                for (size_t i = 0U; i < P; ++i) {
                    if (Gp[i] == 0ULL || D[i] == 0ULL) continue;
                    uint32_t gd = (uint32_t)((Gp[i] >> 63U) & 1ULL); uint64_t gm = Gp[i] & U2_MAG64;
                    uint32_t dd = (uint32_t)((D[i] >> 63U) & 1ULL);  uint64_t dm = D[i] & U2_MAG64;
                    __uint128_t pr = (__uint128_t)gm * (__uint128_t)dm;
                    if (gd != dd) al_h += pr; else al_r += pr;
                }
                NSMutableString *line = [NSMutableString stringWithFormat:@"CURVE mode=%u align_ok=%u:", mode, (al_h > al_r) ? 1U : 0U];
                uint32_t ks[10] = {2U, 3U, 4U, 5U, 6U, 7U, 8U, 9U, 10U, 12U};
                for (uint32_t ki = 0U; ki < 10U; ++ki) {
                    apply_candidate_step(&ctx, &mb, mb.W_cand, ks[ki]);
                    uint64_t l1 = 0ULL; uint64_t h1 = 0ULL;
                    run_forward(&ctx, &mb, mb.W_cand, 0U, &l1, &h1);
                    [line appendFormat:@" k%u=%@", ks[ki], q40_to_decimal6(h1)];
                }
                [line appendString:@"\n"];
                write_out(line);
            }
            /* Per-tensor breakdown of -G/S on L0..L1 AND finite-diff check at trained weights! */
            const struct { NSString *name; size_t base; size_t count; } tgroups[12] = {
                {@"E",     mb.pl.off_E,                             (size_t)cfg.V * cfg.d},
                {@"gf",    mb.pl.off_gf,                            cfg.d},
                {@"l0.g1", mb.pl.layer_base[0] + mb.pl.loff_g1,     cfg.d},
                {@"l0.wq", mb.pl.layer_base[0] + mb.pl.loff_wq,     (size_t)cfg.d * cfg.d},
                {@"l0.wk", mb.pl.layer_base[0] + mb.pl.loff_wk,     (size_t)cfg.d * cfg.d},
                {@"l0.wv", mb.pl.layer_base[0] + mb.pl.loff_wv,     (size_t)cfg.d * cfg.d},
                {@"l0.wo", mb.pl.layer_base[0] + mb.pl.loff_wo,     (size_t)cfg.d * cfg.d},
                {@"l0.g2", mb.pl.layer_base[0] + mb.pl.loff_g2,     cfg.d},
                {@"l0.wg", mb.pl.layer_base[0] + mb.pl.loff_wg,     (size_t)cfg.d_ffn * cfg.d},
                {@"l0.wu", mb.pl.layer_base[0] + mb.pl.loff_wu,     (size_t)cfg.d_ffn * cfg.d},
                {@"l0.wd", mb.pl.layer_base[0] + mb.pl.loff_wd,     (size_t)cfg.d * cfg.d_ffn},
                {@"l1.all",mb.pl.layer_base[1],                     mb.pl.layer_stride},
            };
            /* Compute fresh -G/S once into host array */
            uint64_t *D_fresh = (uint64_t *)malloc(bytes);
            {
                uint32_t ccfg[6] = {P, cfg.opt_mode, cfg.k1, cfg.k2, step_num + 1U, 1U};
                memcpy([mb.S_opt contents], raw + 2U * bytes, bytes);
                id<MTLCommandBuffer> cb = [ctx.queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setBuffer:mb.G offset:0U atIndex:0U];
                [enc setBuffer:mb.M_opt offset:0U atIndex:1U];
                [enc setBuffer:mb.S_opt offset:0U atIndex:2U];
                [enc setBuffer:mb.D_opt offset:0U atIndex:3U];
                [enc setBytes:ccfg length:sizeof(ccfg) atIndex:4U];
                [enc setBuffer:ctx.err_buf offset:0U atIndex:5U];
                enc_1d(enc, ctx.l1_ema_dir, P);
                [enc endEncoding]; [cb commit]; [cb waitUntilCompleted];
                memcpy(D_fresh, [mb.D_opt contents], bytes);
            }
            uint64_t *D_buf = (uint64_t *)[mb.D_opt contents];
            uint64_t *W_buf = (uint64_t *)[mb.W contents];
            uint64_t *G_buf = (uint64_t *)[mb.G contents];
            uint64_t h_pos = (1ULL << 11U);
            uint64_t h_neg = U2_SIGN64 | h_pos;
            for (uint32_t tg = 0U; tg < 12U; ++tg) {
                memset(D_buf, 0, bytes);
                memcpy(D_buf + tgroups[tg].base, D_fresh + tgroups[tg].base, tgroups[tg].count * sizeof(uint64_t));
                uint64_t l8=0,h8=0,l12=0,h12=0,l16=0,h16=0;
                apply_candidate_step(&ctx, &mb, mb.W_cand, 8U);  run_forward(&ctx, &mb, mb.W_cand, 0U, &l8, &h8);
                apply_candidate_step(&ctx, &mb, mb.W_cand, 12U); run_forward(&ctx, &mb, mb.W_cand, 0U, &l12, &h12);
                apply_candidate_step(&ctx, &mb, mb.W_cand, 16U); run_forward(&ctx, &mb, mb.W_cand, 0U, &l16, &h16);

                /* Also FD check max-grad entry in this group! */
                size_t bi = tgroups[tg].base; uint64_t bm = 0ULL;
                for (size_t k = 0U; k < tgroups[tg].count; ++k) {
                    uint64_t m = G_buf[tgroups[tg].base + k] & U2_MAG64;
                    if (m > bm) { bm = m; bi = tgroups[tg].base + k; }
                }
                uint64_t orig = W_buf[bi];
                uint64_t d1=0, d2=0;
                W_buf[bi] = host_dp64_add(orig, h_pos); run_forward(&ctx, &mb, mb.W, 0U, &d1, &d2);
                uint64_t sp = 0ULL; for (uint32_t i=0U; i<mb.N_tok; ++i) sp += ((uint64_t*)[mb.loss_lo contents])[i] + ((uint64_t*)[mb.loss_hi contents])[i];
                W_buf[bi] = host_dp64_add(orig, h_neg); run_forward(&ctx, &mb, mb.W, 0U, &d1, &d2);
                uint64_t sm = 0ULL; for (uint32_t i=0U; i<mb.N_tok; ++i) sm += ((uint64_t*)[mb.loss_lo contents])[i] + ((uint64_t*)[mb.loss_hi contents])[i];
                W_buf[bi] = orig;
                uint32_t fd_d = (sm > sp) ? 1U : 0U;
                uint64_t fd_m = (((sp >= sm) ? (sp - sm) : (sm - sp)) + 16ULL) >> 5U;
                uint32_t an_d = (uint32_t)((G_buf[bi] >> 63U) & 1ULL);
                uint64_t an_m = G_buf[bi] & U2_MAG64;
                write_out([NSString stringWithFormat:@"TGROUP %@ k8=%@ k12=%@ k16=%@ | FD an=(%u,%llu) fd=(%u,%llu)\n",
                           tgroups[tg].name, q40_to_decimal6(h8), q40_to_decimal6(h12), q40_to_decimal6(h16),
                           an_d, an_m, fd_d, fd_m]);
            }
            free(D_fresh);
            clean_exit(0U);
            return 0U;
        }

        write_err(@"ERR: unknown command\n");
        return 1U;
    }
}
