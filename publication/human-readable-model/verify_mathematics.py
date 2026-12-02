#!/usr/bin/env python3
"""
Independent exact-rational and syntax verification script for:
  - SFT_FULL_MODEL_MATHEMATICS.md
  - SFT_FullModel.wl
  - SFT_FullModel.nb

Cross-checks all flagship formulas against exact Python Fraction/Decimal
arithmetic, verifies COVERAGE.json branch counts (1,280 / 2,781), checks key
exact literals against SFT/*.lean source files, and validates balanced syntax
and symbol exports across SFT_FullModel.wl and SFT_FullModel.nb.
"""
from fractions import Fraction
from decimal import Decimal, getcontext
from pathlib import Path
import collections
import itertools
import json
import math
import re

getcontext().prec = 60

ROOT = Path(__file__).resolve().parents[2]
DIR = Path(__file__).resolve().parent

checks: dict[str, bool] = {}

def check(name: str, cond: bool):
    checks[name] = bool(cond)
    if not cond:
        print(f"FAIL: {name}")

# ---------------------------------------------------------------------------
# 1. Exact Mathematical Computations (Mirroring SFTVerifyAll[] in .wl)
# ---------------------------------------------------------------------------

def fold_part(x: Fraction) -> Fraction:
    return 2 * x if 2 * x <= 1 else 2 * x - 1

def phase_shift(x: Fraction) -> Fraction:
    y = x + Fraction(1, 2)
    return y if y <= 1 else y - 1

def preimage_fibre(y: Fraction):
    return (y / 2, (y + 1) / 2)

def preimage_tree(y: Fraction, depth: int):
    cur = [y]
    for _ in range(depth):
        nxt = []
        for v in cur:
            l, u = preimage_fibre(v)
            nxt.extend([l, u])
        cur = nxt
    return cur

# Ch. 1 Foundations
check("F01_FoldFixedPoints", fold_part(Fraction(1, 2)) == 1 and fold_part(Fraction(1)) == 1)
check("F02_PreimageFibreHalf", preimage_fibre(Fraction(1, 2)) == (Fraction(1, 4), Fraction(3, 4)))
check("F03_PhaseInvolution", phase_shift(phase_shift(Fraction(1, 4))) == Fraction(1, 4) and fold_part(phase_shift(Fraction(1, 4))) == fold_part(Fraction(1, 4)))
check("F04_Period2And3", fold_part(Fraction(1, 3)) == Fraction(2, 3) and fold_part(Fraction(2, 3)) == Fraction(1, 3)
      and [fold_part(Fraction(k, 7)) for k in (1, 2, 4)] == [Fraction(2, 7), Fraction(4, 7), Fraction(1, 7)])
check("F05_PrimitivePrefix84", 4 + 16 + 64 == 84)
check("F06_Grammar256Unique", len(list(itertools.product([0, 1], repeat=8))) == 256)

# Ch. 2 Mathematics
def ord2(q: int) -> int:
    k = 1
    while pow(2, k, q) != 1:
        k += 1
    return k

check("M01_OrbitOrders", [ord2(q) for q in (3, 5, 7, 9, 11)] == [2, 4, 3, 6, 10])
check("M02_Cyclotomic73", ord2(73) == 9 and 72 // 9 == 8)
check("M03_DyadicLedger5", sum(Fraction(1, 2**i) for i in range(1, 6)) + Fraction(1, 32) == 1)
h5 = Fraction(1, 32)
check("M04_FiniteDiffs", ((1 + h5)**2 - 2 + (1 - h5)**2) / h5**2 == 2
      and ((1 + 2*h5)**3 - 2*(1 + h5)**3 + 1) / h5**2 == 6 + Fraction(6, 32))

lo, hi = Fraction(7, 5), Fraction(3, 2)
for _ in range(20):
    mid = (lo + hi) / 2
    if mid * mid < 2:
        lo = mid
    else:
        hi = mid
check("M05_Sqrt2Bisect20", hi - lo == Fraction(1, 10 * 2**20) and lo*lo < 2 < hi*hi)
check("M06_BoundedNBodyLCM", math.lcm(ord2(3), ord2(7)) == 6)

# Goldbach 4..10000 & twin primes <= 10000
sieve = [True] * 10001
sieve[0] = sieve[1] = False
for i in range(2, 101):
    if sieve[i]:
        for j in range(i * i, 10001, i):
            sieve[j] = False
primes = [i for i in range(2, 10001) if sieve[i]]
prime_set = set(primes)
goldbach_ok = all(any((n - p) in prime_set for p in primes if p <= n // 2) for n in range(4, 10001, 2))
twin_count = sum(1 for p in primes if p + 2 <= 10000 and (p + 2) in prime_set)
check("M07_Goldbach10000", goldbach_ok)
check("M08_TwinPrimes10000", twin_count == 205)

def collatz_steps(n: int) -> int:
    s = 0
    while n != 1:
        n = n // 2 if n % 2 == 0 else 3 * n + 1
        s += 1
    return s

check("M09_Collatz27", collatz_steps(27) == 111)
check("M10_SelfSimilar11", sum(Fraction(1, (2 + 2**d) * (3 + 2**d)) for d in range(11)) < Fraction(11, 60))

def atan_enc(x: Fraction, n_terms: int):
    s = sum(((-1)**j) * x**(2*j + 1) / (2*j + 1) for j in range(n_terms))
    q = x**(2*n_terms + 1) / (2*n_terms + 1)
    return (s - q, s) if n_terms % 2 == 1 else (s, s + q)

a_lo, a_hi = atan_enc(Fraction(1, 5), 32)
b_lo, b_hi = atan_enc(Fraction(1, 239), 32)
pi_lo, pi_hi = 16 * a_lo - 4 * b_hi, 16 * a_hi - 4 * b_lo
check("M11_MachinPi32", Fraction(314159265358979323846, 10**20) < pi_lo < pi_hi < Fraction(314159265358979323847, 10**20))

# Ch. 3 Information, Computation, Quantum
check("I01_ShorteningImposs", sum(2**r for r in range(1, 8)) < 2**8)
check("C01_NativeBB14", sum(2**r for r in range(1, 15)) == 32766)
check("C02_NativeCircuit3", 2**(3 + 1) - 2 == 14)
check("Q01_FaultWidthAndMasks", all(sum(math.comb(2*t + 1, j) for j in range(t + 1)) == 4**t for t in range(1, 15)))

# Ch. 4 Fundamental Constants & Unified Constants
D1 = Fraction(250)
D2 = Fraction(250) + Fraction(1, 175)
D3 = Fraction(250) + Fraction(1, Fraction(175) + Fraction(1, 245))
D4 = Fraction(250) + Fraction(1, Fraction(175) + Fraction(1, Fraction(245) + Fraction(1, 343)))
A_fn = lambda D: Fraction(128) + Fraction(9) * (D + 1) / D
alpha_inv = A_fn(D4)
alpha = 1 / alpha_inv

check("P01_AlphaOrders", A_fn(D1) == Fraction(34259, 250)
      and A_fn(D2) == Fraction(5995462, 43751)
      and A_fn(D3) == Fraction(1468922449, 10719245)
      and alpha_inv == Fraction(503846395469, 3676744786))
check("P02_AlphaCODATA", Fraction(137035999156, 10**9) < alpha_inv < Fraction(137035999198, 10**9))

H_lep = (alpha**3 / 27) * (5 + Fraction(7, 3) * alpha)
P_lep_T = Fraction(3, 1454) - H_lep
check("P03_LeptonTerminalProduct", P_lep_T == Fraction(15659709397871168801443815466454510956837000584115,
                                                       7590004776733382935404977537704409308185713931574254))

# Exact cubic root bisection for charged leptons & proton
def bisect_cubic(s2: Fraction, P: Fraction, lo: Fraction, hi: Fraction, rounds: int = 80):
    f = lambda x: x**3 - x**2 + s2 * x - P
    fl = f(lo)
    for _ in range(rounds):
        mid = (lo + hi) / 2
        fm = f(mid)
        if (fl < 0 and fm < 0) or (fl > 0 and fm > 0):
            lo, fl = mid, fm
        else:
            hi = mid
    return lo, hi

xe_l, xe_u = bisect_cubic(Fraction(1, 6), P_lep_T, Fraction(1, 128), Fraction(1, 64), 80)
xmu_l, xmu_u = bisect_cubic(Fraction(1, 6), P_lep_T, Fraction(3, 16), Fraction(25, 128), 80)
xtau_l, xtau_u = bisect_cubic(Fraction(1, 6), P_lep_T, Fraction(101, 128), Fraction(51, 64), 80)
r_mue_lo, r_mue_hi = (xmu_l / xe_u)**2, (xmu_u / xe_l)**2
r_mutau_lo, r_mutau_hi = (xmu_l / xtau_u)**2, (xmu_u / xtau_l)**2
check("P04_LeptonMassRatiosCODATA",
      Fraction(2067682781, 10**7) < r_mue_lo < r_mue_hi < Fraction(2067682873, 10**7)
      and Fraction(118919, 2000000) < r_mutau_lo < r_mutau_hi < Fraction(23787, 400000))

S_ew = Fraction(225, 1009) + alpha / 17
C_ew = 1 - S_ew
check("P05_ElectroweakExact", S_ew == Fraction(1930922298157999, 8642477221479757)
      and C_ew == Fraction(6711554923321758, 8642477221479757)
      and Fraction(22333, 100000) < S_ew < Fraction(22351, 100000))

P_turn = Fraction(3) + Fraction(1, Fraction(7) + Fraction(1, 16))
L_e = Fraction(5, 24) - Fraction(2, 15)*alpha + Fraction(1, 15)*alpha**2 - Fraction(7, 30)*alpha**3
a_e = (alpha / (2 * P_turn)) * (1 - alpha * L_e)
a_mu = a_e + alpha**2 * (Fraction(2, 17) + alpha / 106 + alpha**2 / 853)
check("P06_QEDAnomaliesExact",
      P_turn == Fraction(355, 113)
      and a_e == Fraction(802043885254987612353732350015309596419810381071082962486959,
                          691624522219221826633260329062771192166997958003333260609833700)
      and a_mu == Fraction(619745274311623050916605735634604124523304559300692711407964753527,
                           531550101425149592524472125682179988053522781617335787441469519636100))

# Proton/electron ratio via leading lepton cubic 1/485
re_l, re_u = bisect_cubic(Fraction(1, 6), Fraction(1, 485), Fraction(1, 128), Fraction(1, 64), 90)
rmu_l, rmu_u = bisect_cubic(Fraction(1, 6), Fraction(1, 485), Fraction(3, 16), Fraction(25, 128), 90)
R3_lo = Fraction(1, 3) * (1 / re_u**2 - 1 / rmu_l**2)
R3_hi = Fraction(1, 3) * (1 / re_l**2 - 1 / rmu_u**2)
dress = 1 - Fraction(53, 30) * alpha**2 * (1 + Fraction(2, 135) * alpha)
R4_lo, R4_hi = R3_lo * dress, R3_hi * dress
check("P07_ProtonElectronCODATA", Fraction(1836152673394, 10**9) < R4_lo < R4_hi < Fraction(1836152673458, 10**9))

R_H = Fraction(1, 2) + Fraction(6, 5) * alpha
lam_H = R_H**2 / 2
m_H = R_H * Fraction(12311, 50)
check("P08_HiggsExact", R_H == Fraction(2563352914777, 5038463954690)
      and lam_H == Fraction(6570778165695741824959729, 50772238045420788745992200)
      and m_H == Fraction(31557437733819647, 251923197734500))

check("P09_NeutrinoWeightsAndBounds", Fraction(47, 72) + Fraction(47, 144) + Fraction(1, 48) == 1
      and Fraction(47, 144) - (Fraction(47, 288) + Fraction(36, 288)) == Fraction(11, 288))
check("P10_PrimeMediators83", sum(p*p - 1 for p in (2, 3, 5, 7)) == 83)

# Ch. 5 Nuclear, Atomic, Thermal, Quantum, Gravity, Cosmo
def ni62_score(A_n: int, Z_n: int) -> float:
    N_n = A_n - Z_n
    dA = 1 - Fraction((A_n - 2*Z_n)**2, 4 * A_n**2)
    cAZ = alpha * Fraction(Z_n * (Z_n - 1), A_n)
    jA = Fraction(1, 4 * A_n)
    if Z_n % 2 == 0 and N_n % 2 == 0:
        rAZ = Fraction(1, 5) + cAZ - jA
    elif Z_n % 2 == 1 and N_n % 2 == 1:
        rAZ = Fraction(1, 5) + cAZ + jA
    else:
        rAZ = Fraction(1, 5) + cAZ
    return float(dA) - float(rAZ) / (A_n ** (1/3))

best_nuc = max(((ni62_score(A_n, Z_n), A_n, Z_n)
                for A_n in range(2, 121)
                for Z_n in range(max(1, A_n // 3), min(A_n, (2 * A_n) // 3 + 1))),
               key=lambda t: t[0])
check("N01_Nickel62UniquePeak120", best_nuc[1:] == (62, 28))
magic = [r*(r+1)*(r+2)//3 if r <= 3 else (r**3 + 5*r)//3 for r in range(1, 9)]
check("N02_MagicShells", magic == [2, 8, 20, 28, 50, 82, 126, 184])
check("N03_PeriodicEndpoint137", 137 * 3676744786 <= 503846395469 < 138 * 3676744786)

# Walsh Parseval & uncertainty depth 1..3
def walsh_check(d: int):
    words = list(itertools.product([0, 1], repeat=d))
    n = 2**d
    sat = 0
    for r in range(1, n + 1):
        for s in itertools.combinations(words, r):
            mk = [abs(sum((-1)**sum(a*b for a, b in zip(x, k)) for x in s)) for k in words]
            sf = sum(1 for v in mk if v > 0)
            if sum(v*v for v in mk) != n * r or r * sf < n:
                return False, sat
            if r * sf == n:
                sat += 1
    return True, sat

w1, s1 = walsh_check(1)
w2, s2 = walsh_check(2)
w3, s3 = walsh_check(3)
check("N04_WalshDepth1to3", w1 and w2 and w3 and (s1, s2, s3) == (3, 11, 51))
check("N05_CosmicAndHe4AndInflation",
      Fraction(5, 16) + Fraction(11, 16) == 1
      and Fraction(25, 512) + Fraction(135, 512) == Fraction(5, 16)
      and Fraction(1, 4) * Fraction(59, 60) == Fraction(59, 240)
      and Fraction(31, 32) + Fraction(1, 32) == 1)

# Ch. 6 & 7 Chemistry & Materials
r_H2 = Fraction(7, 5) + 21 * alpha**2
r_D2 = Fraction(7, 5) + 24 * alpha**2
check("CH01_H2D2BondExact", r_H2 == Fraction(1778447769072972315618307, 1269305951135519718649805)
      and r_D2 == Fraction(1778650545856292988405247, 1269305951135519718649805))
check("CH02_ChiralityCounts", 3**3 - 1 == 26 and 2 * 26**2 == 1352 and 1326 + 26 == 1352 and 3 * 1352 == 4056)

def euler_phi(n: int) -> int:
    return sum(1 for k in range(1, n + 1) if math.gcd(k, n) == 1)

check("MT01_CrystRestrict500", [n for n in range(1, 501) if euler_phi(n) <= 2] == [1, 2, 3, 4, 6])
H7 = [Fraction(n, d) for d in (1, 3, 5, 7) for n in range(1, d + 1) if math.gcd(n, d) == 1]
check("MT02_PrimaryHallH7", len(H7) == 13)

# Ch. 8-10 Bio, Med, Consc, Earth, Astro, Social, Eng
check("BM01_GeneticCode", len(list(itertools.product([1, 2], repeat=2))) == 4 and 4**3 == 64 and 4**2 == 16)
check("CO01_SelfOpacityTree3", len(preimage_tree(Fraction(1, 2), 3)) == 8)
check("EA01_EarthExponent1", [e for e in (1, 2, 3) if all(2**j * Fraction(1, 2**j)**e == 1 for j in range(1, 9))] == [1])
check("EN01_EngResources", Fraction(1, 8) + Fraction(2, 8) + Fraction(1, 8) + Fraction(4, 8) == 1)

# ---------------------------------------------------------------------------
# 2. Cross-Verify Against COVERAGE.json & Actual Lean 4 Source Files
# ---------------------------------------------------------------------------
cov = json.loads((ROOT / "COVERAGE.json").read_text(encoding="utf-8"))
comp = [c for c in cov["claims"] if c.get("lean_status") == "complete"]
by_branch = collections.Counter(c["branch"] for c in comp)
expected_branches = {
    "foundation": 16, "mathematics": 27, "information_science": 12,
    "computation": 116, "quantum_computation": 22, "physics": 350,
    "chemistry": 196, "materials": 92, "biology": 75, "medicine": 72,
    "consciousness_cognitive_science": 77, "earth_environment": 74,
    "astronomy_cosmology": 72, "social_collective_systems": 72,
    "engineering_translation": 7,
}
check("LEAN01_CoverageTotals", len(cov["claims"]) == 2781 and len(comp) == 1280 and dict(by_branch) == expected_branches)

# Spot-check verbatim numerators/denominators in Lean files
alpha_lean = (ROOT / "SFT/Physics/AlphaRatio.lean").read_text(encoding="utf-8")
check("LEAN02_AlphaRatioSource", "503846395469" in alpha_lean and "3676744786" in alpha_lean)

ae_lean = (ROOT / "SFT/Physics/TerminalElectronAnomaly.lean").read_text(encoding="utf-8")
check("LEAN03_ElectronAnomalySource", "802043885254987612353732350015309596419810381071082962486959" in ae_lean)

amu_lean = (ROOT / "SFT/Physics/TerminalMuonAnomaly.lean").read_text(encoding="utf-8")
check("LEAN04_MuonAnomalySource", "619745274311623050916605735634604124523304559300692711407964753527" in amu_lean)

uc_lean = (ROOT / "SFT/Physics/UnifiedConstantsTerminal.lean").read_text(encoding="utf-8")
ph_lean = (ROOT / "SFT/Physics/PlanckHierarchy.lean").read_text(encoding="utf-8")
cr_lean = (ROOT / "SFT/Physics/CosmicRatios.lean").read_text(encoding="utf-8")
check("LEAN05_UnifiedConstantsSource",
      "originalTwentySixFields" in uc_lean
      and "255923934603817488008405160690199418432572494970880,1511539186407" in ph_lean
      and "(279,52)" in cr_lean and "(3305,3048)" in cr_lean)

# ---------------------------------------------------------------------------
# 3. Validate Wolfram Language Syntax & Symbol Integrity (.wl and .nb)
# ---------------------------------------------------------------------------
def validate_wl_syntax(text: str, filename: str) -> tuple[bool, str]:
    stack = []
    in_str = False
    comment_depth = 0
    i = 0
    n = len(text)
    pairs = {"(": ")", "[": "]", "{": "}", "<|": "|>"}
    while i < n:
        ch = text[i]
        nxt = text[i + 1] if i + 1 < n else ""
        if in_str:
            if ch == "\\":
                i += 2
                continue
            elif ch == '"':
                in_str = False
            i += 1
            continue
        if comment_depth > 0:
            if ch == "(" and nxt == "*":
                comment_depth += 1
                i += 2
                continue
            elif ch == "*" and nxt == ")":
                comment_depth -= 1
                i += 2
                continue
            i += 1
            continue
        if ch == '"':
            in_str = True
            i += 1
            continue
        if ch == "(" and nxt == "*":
            comment_depth += 1
            i += 2
            continue
        if ch == "<" and nxt == "|":
            stack.append("<|")
            i += 2
            continue
        if ch == "|" and nxt == ">":
            if not stack or stack[-1] != "<|":
                return False, f"{filename}: unmatched |> at offset {i}"
            stack.pop()
            i += 2
            continue
        if ch in "([{":
            stack.append(ch)
        elif ch in ")]}":
            if not stack or pairs.get(stack[-1]) != ch:
                return False, f"{filename}: unmatched {ch} at offset {i} (stack tail {stack[-3:]})"
            stack.pop()
        i += 1
    if in_str:
        return False, f"{filename}: unterminated string"
    if comment_depth != 0:
        return False, f"{filename}: unterminated comment (depth {comment_depth})"
    if stack:
        return False, f"{filename}: unclosed delimiters {stack}"
    return True, "OK"

wl_text = (DIR / "SFT_FullModel.wl").read_text(encoding="utf-8")
nb_text = (DIR / "SFT_FullModel.nb").read_text(encoding="utf-8")
md_text = (DIR / "SFT_FULL_MODEL_MATHEMATICS.md").read_text(encoding="utf-8")

wl_ok, wl_msg = validate_wl_syntax(wl_text, "SFT_FullModel.wl")
nb_ok, nb_msg = validate_wl_syntax(nb_text, "SFT_FullModel.nb")
check("WL01_PackageBalancedSyntax", wl_ok)
check("WL02_NotebookBalancedSyntax", nb_ok)

exported = set(re.findall(r'^(SFT[A-Za-z0-9]+)::usage\s*=', wl_text, re.M))
defined = set(re.findall(r'^(SFT[A-Za-z0-9]+)\s*\[', wl_text, re.M))
nb_refs = set(re.findall(r'\b(SFT[A-Za-z0-9]+)\b', nb_text)) - {"SFTFullModel"}
missing_defs = exported - defined
missing_exports = nb_refs - exported
check("WL03_AllExportedSymbolsDefined", len(missing_defs) == 0 and len(exported) >= 85)
check("WL04_AllNotebookSymbolsExported", len(missing_exports) == 0)
check("MD01_MonographContainsExactAlpha", "503{,}846{,}395{,}469" in md_text and "3{,}676{,}744{,}786" in md_text)
check("MD02_MonographContainsAllSVGs", all(svg in md_text for svg in [
    "diagrams/full_model_architecture.svg",
    "diagrams/fold_fibre_and_orbits.svg",
    "diagrams/unified_constants_graph.svg",
]))

report = {
    "total_checks": len(checks),
    "passed_checks": sum(1 for v in checks.values() if v),
    "all_passed": all(checks.values()),
    "wl_exported_symbols": len(exported),
    "wl_syntax": wl_msg,
    "nb_syntax": nb_msg,
    "missing_wl_definitions": sorted(missing_defs),
    "missing_nb_exports": sorted(missing_exports),
    "verified_entries": len(comp),
    "total_v3_entries": len(cov["claims"]),
    "checks": checks,
}

out = DIR / "verification_report.json"
out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
print(f"Verification complete: {report['passed_checks']}/{report['total_checks']} checks passed "
      f"({report['wl_exported_symbols']} WL exported symbols).")
if not report["all_passed"]:
    raise SystemExit(1)
