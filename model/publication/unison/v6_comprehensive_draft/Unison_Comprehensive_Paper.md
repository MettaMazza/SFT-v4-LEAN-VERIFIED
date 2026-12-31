# Unison: Strictly Unsigned, Zero-Axiom Language Modeling in Smithian Fold Theory
**Mathematical Foundations, Controlled Empirical Discoveries, Activation-Drift Healing, and Honest Benchmarks (2026 Comprehensive Research Synthesis)**

- **Author:** Maria Smith (ORCID: [0009-0006-4259-6932](https://orcid.org/0009-0006-4259-6932)), Ernos Labs, Aberdeen, Scotland
- **Date:** 31 December 2026
- **Status:** **Pre-Release Comprehensive Draft** (Builds on Zenodo v5.0 [10.5281/zenodo.25459880](https://doi.org/10.5281/zenodo.25459880), Concept [10.5281/zenodo.25071740](https://doi.org/10.5281/zenodo.25071740); **NOT uploaded to Zenodo — pending author review**)
- **License:** Creative Commons Attribution 4.0 International (CC BY 4.0)

> **Status of the Record:** The formal withdrawal of compliance and generalisation claims for Versions 1.0–3.0 [1] remains permanently in force. All Version 4.0 [2] and Version 5.0 [3] corrections (corpus counts, matched-byte GPT-2 scoring, early stop of 89.28M, and retirement of legacy GPT-4-contaminated streams) are preserved intact. Stage 4A clean-room base training completed `seg_45/96` and passively queues `seg_46/96`, Stage 4B conversational tuning has not begun, the 16-conversation final suite remains sealed, and unscripted live multi-turn conversation with Maria Smith remains the sole final acceptance bar.

---

## Abstract

Can a neural language model be derived, formally verified with zero axioms, and trained at 131-million-parameter scale using exclusively unsigned natural-number dyadic arithmetic — without IEEE-754 floating-point numbers, signed integers, semantic zero, transcendental functions, pseudorandom generators, or floating-point regularization constants? We synthesize everything formally proven and empirically established across the **Unison** research programme in Smithian Fold Theory (SFT), spanning Versions 1.0–5.0 through the clean-room **Unison v2.1** (`131,443,712`-parameter) campaign.

1. **Formally Proven Mathematical Foundations:** Eleven audited Lean 4.35.0 mathematical modules contain **472/472 declarations with empty axiom dependencies** (up from 414 across nine modules in v5.0), adding zero-axiom exact integer root normalization (`RMSNorm.lean`, 25 declarations), formal `[EOS]` document isolation (`DocIsolation.lean`, 15 declarations), and exact active L2-RMS adaptive optimization plus muP perturbation bounds (`Learning.lean`, 121 declarations). Static purity auditing confirms **0 violations** across 13 Lean files, 3 core Metal files, and both live v2.1 training files (`phase2.metal`, `phase2_host.m`). Foundation v2.0 receipts verify **0-bit discrepancy across 24/24** Lean ARM64 vs Apple M3 Ultra Metal executions (`f73cbae3...`), analytic gradient checks (`0.007503` max rel err), and **80/80 exact recall**; live v2.1 receipts verify **0 mismatches** on RMSNorm/SwiGLU/L2-RMS Adam, **0** cross-document logit leaks (vs `5,712` unisolated), and `15/15` gradient checks.
2. **Controlled Empirical Discoveries:** Following permanent retirement of legacy GPT-4-contaminated streams, we constructed a zero-overlap **503,316,480-token clean-room Stream v2** (`V=2,729` integer MDL vocabulary) and trained clean-room models at `7.69M`, `53.03M`, and `131.44M` parameters. Across 30+ controlled multi-arm ablations, we falsified 14 heuristic hypotheses and isolated a root numerical mechanism in exact-integer deep training: single-shift 16-bit backward quantization (`pos16=1`) corrupts small-magnitude FFN down-projection (`dWd`) and attention gradients, causing monotonic residual-norm bloat (`x_final_rms` climbing `2.36 -> 7.200`, Layer 5 BOS-sink `t=0` energy reaching `2,369.3`) and trapping step size at `k=8..9`. Deploying per-row `POS16` plus 24-bit `dWd` and attention backward precision (`pos16=5`) captured **99.8%** of the full 24-bit oracle descent (`Δsel = -0.002128` vs `-0.002133`) at **2.36×** oracle throughput (`1,390` vs `590 tok/s`) and drove **16 consecutive segments of monotonic activation healing through M11** (`x_final_rms 7.200 -> 6.504`, `L5 t=0 2,369.3 -> 2,233.8`, `logits_max 28.78 < 29.0`; extended to a 17th heal `6.470` / `28.71` on `seg_45`). Paired with variance-reduced batches (`da=64, sel=64`), this flattened local curvature, unlocked **28/28 straight clean full-stride `k*=5` accepts through `seg_45`** (`0` overflows across 45 segments / `188.74M` tokens), and accelerated 4-segment validation progress by **2.38×–2.70×** (`M10 -> M11`). An exact two-point quadratic curvature fit at Milestone #10 (`seg_40`) pins `k_opt = 5.36` (`k=5` captures **92.0%** of the local optimum).
3. **Honest Boundaries of Evidence:** At Permanent Milestone #11 (`seg_44`, `184.55M` dir tok = `36.7%` Stream v2), clean-room 131M Unison v2.1 achieves **`1.4422` BPB** on matched-byte prose (gap `0.3846` vs frozen GPT-2 `124M` at `1.057620`) and **`1.5181` BPB** on matched-byte dialogue (gap `0.4736` vs GPT-2 at `1.044495`, already `0.2195` BPB below v5.0 `53M`), improving further on completed `seg_45` (`188.74M` tok) to **`1.4410` prose / `1.4711` clean / `1.5122` dialogue** (`val_surp 3.3984 < 3.40`). In-context noun copying reached **`12/24` (`50.0%`)** on `seg_44` (`9/24` on `seg_45`) and balanced fact-swap average NLL plunged to **`2.3286`** (`2.3720` on `seg_45`). However, fact-swap accuracy remains at chance (**`42/80`** on `seg_44`, `41/80` on `seg_45`, `0/20` all-four), development turns still loop or miss `[EOS]` (`13/24 -> 12/24`, `rep4=0.3283 -> 0.3826`), and **generalised multi-turn conversation remains unestablished**.

---

## 1. Research Lineage and Scientific Integrity Record (v1.0 → v5.0 → Clean-Room v2.1)

| Generation | Model Scale | Steps / Budget | Verified Outcome & Audit Notes | Lineage Status |
|---|---|---|---|---|
| v1.0–v3.0 [1] | 52.14M (legacy) | Withdrawn | Signed diffs / int-sqrt heuristics outside SFT; loss ≠ chat | Withdrawn (Dec 2026) |
| v4.0 [2] (early) | 27.86M (`6×512`) | 1,728 | `2.9275` found / `3.3172` dlg nats (`V=2,623`; legacy) | Archived control |
| v4.0 [2] (stop) | 89.28M (`8×1024`) | 8,832 | `3.2972` found nats (stopped early; mixed summary fixed) | Stopped; retired |
| v5.0 [3] (fresh) | 53.03M (`12×512`) | 7,168 (5,024 kept) | `1.7376` dlg BPB (`53,160` B); `0/24` dev turns; `5.38%` GPT-4 | Retired (contaminated) |
| Clean Phase 2–3 | 7.69M & 53.03M | 256–2,112 | v2.1 RMSNorm + L2-RMS Adam + `doc_iso` + multidomain (`1.4653` prose) | Ablation verified |
| **Clean Phase 4 (live)** | **131.44M (`12×1024`)** | **4,480 (M11; `seg_45` done)** | **M11 `1.4422`/`1.5181` (`seg_45`: `1.4410`/`1.5122`); `0%` GPT-4; `ef=0`** | **Active (`seg_46` queued)** |

Four empirical discoveries from v5.0 (`10.5281/zenodo.25459880`) directly shaped Unison v2.1:
1. **Causal prefix-echo repetition (`step=6,592`):** Replacing two earlier reply nouns collapsed the pre-guard probability of `" choice"` from `44.54%` to `0.19%–7.77%` across eight substitutions (reproduced across `550,830` token masses in Lean), whereas changing the user question left it above `44%`.
2. **History sensitivity vs factual binding (`step=7,168`):** Original history gave lower whole-reply loss in `30/37` cases (`25/37` first 8 tokens), yet balanced fact-swap forced choice sat at chance (`40/80`, `0/20` all-four).
3. **Late-turn starvation & contamination:** Only `23/683` distinct qualifying histories reached a 3rd+ turn, and `5.38%` (`4,185,247 / 77,856,768` audited targets) came from GPT-4-labelled text — leading to the locked 27 Dec 2026 clean-room charter (`GOAL_AND_GUIDANCE_20261227.md`).
4. **Precision & Q40 parity:** Matching Lean's exact Q40 logarithm order eliminated all `6/370` interval differences while keeping `970,510/970,510` identical logit derivatives.

---

## 2. Smithian Fold Theory Constraints and Exact Dyadic Arithmetic

Every primitive in Unison v2.1 satisfies seven constructive SFT invariants: **zero Lean axioms**, **zero free parameters**, **zero IEEE-754 floats**, **zero signed integers**, **zero semantic zero** (`absent` vs `present (o : Orientation) (mag : Nat) (hPos : 0 < mag)`), **zero transcendentals**, and **zero PRNG**.

- **`DyadicCarrier.lean` (`92/92` zero-axiom decls):** Defines `Orientation` (`held`/`returned`), `DyadicPart B W` (`fastW=31` in `uint32`, `masterW=63` in `uint64`), no negative zero (`unpackRaw_no_negative_zero`), optimal nearest-grid rational rounding (`projectPositiveNat_minimizes_distance`), commutative/associative unsigned pair accumulation (`AccPair.combine_comm`, `AccPair.combine_assoc`), and exact unsigned offset inner-product equivalence (`posInner_exact`, `posInnerResolve_eq_fusedInnerAcc`).
- **`Tokenizer.lean` (`35/35` zero-axiom decls):** Proves disjoint byte (`0..255`), frame (`256..263`: `[TURN]`, `[MSG]`, `[WHY]`, `[/WHY]`, `[EOS]`), and merge (`264..V-1`) IDs (`Symbol.toId_injective`), lossless merge round-trip inversion (`decodeMerges_encodeMerges`), and strict `Nat` MDL descent (`mdl_strict_nat_descent`).

---

## 3. Unison v2.1 Architecture and Zero-Axiom Proofs

- **Exact Integer `RMSNorm` (`RMSNorm.lean`, `25/25` — NEW):** Binary natural-number exact and ceiling roots (`natIntRootAux_spec`, `natCeilIntRootAux_sq_ge`), natural Cauchy-Schwarz (`nat_cauchy_schwarz`), strict positivity without `ε` (`rmsDenom_pos_of_sumSq_pos`), norm bound (`sumSqMag_le_dim_mul_rmsDenom_sq`), and exact untied readout gauge cancellation (`untied_readout_gauge_exact`).
- **Exact `[EOS]` Document Isolation (`DocIsolation.lean`, `15/15` — NEW):** Proves that both causal attention rows and associative re-entry scans are invariant to arbitrary prefix documents preceding an `[EOS]` token (`docCausalHeadRow_doc_isolation`, `docCausalHeadRow_prefix_invariance`, `docHalfOneScan_doc_isolation`).
- **Fold-Sigmoid SwiGLU & Walsh Parseval (`Block.lean`, `42/42`):** Rational dyadic `foldSigmoid` strictly in `(0, 1)` (`foldSigmoid_strict_unit_interval`), exact complement symmetry `σ_F(u) + σ_F(-u) = 1` (`foldSigmoid_complement_one`), integer knots (`foldSigmoid_exp_integer_knot`), and exact Walsh-Hadamard Parseval conservation (`vector_walsh_parseval_exact`).
- **Dyadic Fold Softmax & Rational Log Intervals (`FoldPartition.lean`, `32/32`):** Exact halving (`psiF_halving`), `C^0` continuity (`psiF_c0_boundary`), strict monotonicity (`psiF_strict_decreasing`), concentration bound (`psiF_concentration_bound`), and two-sided `C^1` rational log bounds (`rho_lower_bound`, `rho_rational_upper_bound`).
- **D4 Phase (`Phase.lean`, `24/24`), Re-Entry (`Reentry.lean`, `25/25`), Decode (`Decode.lean`, `24/24`):** Brahmagupta norm-preserving octant rotation (`d4ApplyOctant_preserves_norm_sq`), associative re-entry monoid (`HalfOneScanElem.combine_assoc`), and cycle-guarded deterministic argmax decoding (`selectNextToken_in_bounds`).

---

## 4. Zero-Axiom Optimization Theory (`Learning.lean`, `121/121`) and Complete Lean Audit

- **Active L2-RMS Adaptive Preconditioning (`opt_mode=3`, NEW):** Strictly unsigned second-moment scaling (`activeL2RmsScale_preserves_bound`, `activeL2RmsScale_fixed_point`, `activeL2RmsScale_sq_outlier_bound`) with unit-bounded updates (`activeL2RmsAdam_dir_le_unit`) and zero `ε`.
- **Decoupled Dyadic Decay Ball:** For weight magnitude `w <= M = 2^(o+B)` and unit-bounded direction `d <= 2^B`, `w - R_{s+o}(w) + R_s(d) <= M` (`decoupled_dyadic_decay_invariant_ball`).
- **muP & Certified Window Gating:** Width/depth perturbation bounds (`mup_readout_logit_perturbation_bound`, `depth_balanced_parseval_rms_invariant`, `residualBoundaryDamped_quad_contraction`) plus strict rational interval window acceptance (`cand.hi < base.lo`, `windowedCertified_strict_descent_or_rollback`).

| Module | Audited | 0-Axiom | Live Disk SHA-256 |
|---|---:|---:|---|
| `UnisonV2.Core.DyadicCarrier` | 92 | 92 | `2819002f71bdee623c45741bcd14394f2ca66c2a82fc67513bb69323ca3090cd` |
| `UnisonV2.Core.Tokenizer` | 35 | 35 | `912a81f09611955edbc3a57fede05a0237119a44a5a78244fd02d9f0736126c0` |
| `UnisonV2.Core.Phase` | 24 | 24 | `72d0b9fe6074f96295379d2bc50c893afbffef08ad3b08b35417243b35d62c6a` |
| `UnisonV2.Core.FoldPartition` | 32 | 32 | `fd9093ece9c667ff2206da8901fc9dc86eacec7dd93a975974bbf89002b42257` |
| `UnisonV2.Core.RMSNorm` | 25 | 25 | `27bb632de0e4b5e21d55591047aa3cb7ccd7c6e47cd64f20b58d56ee20347688` |
| `UnisonV2.Core.DocIsolation` | 15 | 15 | `ee9706125cbdbbbf04bacdc04005029a22c8add6c04c798659c8b94a5e3130d6` |
| `UnisonV2.Core.Block` | 42 | 42 | `44312a96eaee754fccaee1bbdd4cf13a866dc0c0ef61958cf33ab30165bd0d5b` |
| `UnisonV2.Core.Reentry` | 25 | 25 | `2c37e9da9f0c1f4879b2fe9f8da67260ee822927516ba50538873cd8e215dd85` |
| `UnisonV2.Core.Learning` | 121 | 121 | `db180fde6164b94b1ec76b82555942134942896f5a57eea7f1f597fb91f41d3f` |
| `UnisonV2.Core.Decode` | 24 | 24 | `a1d4ec0c85208219168c10e69a08b086cc24a7c9c6ae050e37d8ec1051bde8c9` |
| `UnisonV2.Claims.Admission` | 37 | 37 | `c942d29cbdc3b70fa4e97c8eaceb29d4b967d2eee83dbfb947285e69968a476c` |
| **Total (11 mathematical modules)** | **472** | **472** | **0 axioms · all SHA-matched** |

*(Scope boundary: POSIX I/O harness `UnisonV2.Core.Main` has `2/8` zero-axiom declarations and sits outside the mathematical proof boundary. `Admission.lean` certifies all 8 claims × 256 Cartesian candidates with unique survivors and 0 engine-gate violations.)*

---

## 5. Native Apple M3 Ultra Metal Engine, Parity Gates and Clean-Room Stream v2

1. **Static Purity Gate (`purity_gate.py` + live v2.1 check):** `13` Lean + `3` core Metal files + `2` live v2.1 training files (`phase2.metal` `4b924a230989`, `phase2_host.m` `1f97b8c27777`), **`0` violations** (`passed: true`).
2. **Foundation v2.0 Parity & Gradient Checks (`unison_v2_kernels.metal` `f73cbae3...`):** Tier-1 live differential parity **`24/24` cases, `0-bit` difference**; analytic gradient check max relative error **`0.007503`**; Micro-Gate 3A loss `7.725852 -> 0.000741` with **`80/80` exact verbatim token recall**.
3. **Live Clean-Room v2.1 Parity & Doc-Isolation (`v21_verify_receipt.json`, `verify_phase2_receipt.json`):** **`0` mismatches** across RMSNorm/SwiGLU/L2-RMS Adam parity checks, **`15/15` gradient checks**, **`docB_logit_diffs = 0`** under `doc_iso=1` (vs **`5,712`** cross-document logit leaks under `doc_iso=0`), and `seg10` regression check (`1.462802` vs `1.462803`, `ef=0`). *(Full end-to-end Tier-3 checkpoint replay on the final frozen `phase2.metal` `pos16=5` candidate is reserved for Phase 5.)*
4. **Runtime Overflow Gate:** Aggregate numeric error/overflow flag sum **`ef = 0`** across all `44` segments (`184,549,376` dir tok, `330` accepted windows).
5. **Clean-Room Stream v2 (`manifest.json`):** **`503,316,480` total tokens** (`402,653,184` dir + `100,663,296` sel; `415,457,628` unique prose tokens, repeat `1.152×` dir / `1.119×` sel; `94.531%` prose + `5.469%` human QA from `OASST1` `1,980` + `Dolly` `13,768`, `17` overlapping items blocked, **`0.0%` GPT-4**, **`0.0%` eval/withheld overlap**), clean MDL tokenizer `V=2,729` (`ead36d22fc4d296d...`), locked Constitution (`f4433fef983d2c01...`).

---

## 6. Controlled Architectural Ablations (`7.69M` and `53.03M`)

- **Stage 2A (`7.69M`, `4.19M` dir tok):** Document isolation (`A1_doc_iso`) slashed clean BPB by **`-0.403`** (`2.5539 -> 2.1507`), prose by `-0.341`, dialogue by `-0.399` (`16/16` accepts). Disabling B-Tap Re-Entry (`A2_no_reentry`) cut clean BPB another `-0.125` to **`2.0260`** (`-0.528` below baseline). Polarity descent (`A4`) failed (`6` holds, `2.6916`). Stage 2B at `53.03M` confirmed `doc_iso=1` beat baseline across all 3 splits while speeding up `2,394 -> 3,785 tok/s`.
- **v2.1 Co-Design (`7.69M` `V0–V3`):** Full v2.1 (`v21=15`) under L1-EMA (`V2`) regressed (`2.8865` prose vs `V0` `2.4730`). Pairing exact v2.1 with zero-axiom **L2-RMS Adam (`opt_mode=3`, `V3`)** reversed the gap by `-0.441` and beat v2.0 on both prose (`2.4457`) and dialogue (`2.4714`) with `16/16` accepts and zero final-gain drift (`gf=1`).
- **Phase 3 (`53.03M`):** `shuf128` (`62.9M` tok: `1.9736` prose) -> `v21_l2adam` (`69.2M` tok: `1.3088` clean / `1.7021` prose) -> `v21_multidomain` (`31.5M` tok: **`1.4653` prose / `1.5674` dialogue**), validating scale-up to `131.44M` on Stream v2.

---

## 7. The `131.44M` Clean-Room Stage 4A Campaign (`seg_01` → `seg_44`)

Across 44 segments (`184,549,376` dir tokens = `36.7%` Stream v2, `330` accepts, `42` holds, `43.06` GPU-hours, `ef=0`):

| Segment | Step | Dir Tok | Acc | `k*` | `clean_val` | `found_v3_val` | `conv_val` | `fact_swap` (NLL) | `EOS` | `rep4` | `swap_echo` |
|---|---:|---:|---|---:|---:|---:|---:|---|---|---:|---|
| `seg_01` | 128 | 4.19M | 16/16 | 1 | 2.1905 | 2.3961 | 2.3396 | 40/80 (4.2906) | 0/24 | 0.575 | 0/24 |
| `seg_04` (M1) | 512 | 16.78M | 14/16 | 2 | 1.6727 | 1.6974 | 1.7489 | 39/80 (2.9713) | 11/24 | 0.487 | 5/24 |
| `seg_08` (M2) | 1,024 | 33.55M | 13/16 | 4 | 1.5645 | 1.5547 | 1.6193 | 40/80 (2.6407) | 8/24 | 0.491 | 5/24 |
| `seg_12` (M3) | 1,536 | 50.33M | 14/16 | 6 | 1.5407 | 1.5198 | 1.5919 | 40/80 (2.5448) | 9/24 | 0.411 | 6/24 |
| `seg_16` (M4) | 2,048 | 67.11M | 6/8 | 4 | 1.5242 | 1.5065 | 1.5879 | 40/80 (2.4680) | 15/24 | 0.275 | 8/24 |
| `seg_20` (M5) | 2,560 | 83.89M | 7/8 | 5 | 1.5055 | 1.4854 | 1.5640 | 39/80 (2.4362) | 15/24 | 0.229 | 10/24 |
| `seg_24` (M6) | 3,072 | 100.66M | 7/8 | 6 | 1.4927 | 1.4665 | 1.5443 | 39/80 (2.4023) | 10/24 | 0.366 | 6/24 |
| `seg_28` (M7) | 3,584 | 117.44M | 4/4 | 7 | 1.4876 | 1.4601 | 1.5351 | 41/80 (2.3697) | 16/24 | 0.232 | 5/24 |
| `seg_32` (M8) | 4,096 | 134.22M | 3/4 | 9 | 1.4850 | 1.4567 | 1.5325 | 41/80 (2.3818) | 15/24 | 0.283 | 3/24 |
| `seg_36` (M9) | 4,224 | 150.99M | 4/4 | 5 | 1.4827 | 1.4535 | 1.5302 | 40/80 (2.3890) | 13/24 | 0.340 | 7/24 |
| `seg_40` (M10) | 4,352 | 167.77M | 4/4 | 5 | 1.4794 | 1.4498 | 1.5243 | 41/80 (2.3991) | 7/24 | 0.438 | 7/24 |
| `seg_44` (M11) | 4,480 | 184.55M | 4/4 | 5 | 1.4739 | 1.4422 | 1.5181 | 42/80 (2.3286) | 13/24 | 0.328 | 12/24 |
| **GPT-2 `124M`** | frozen | — | — | — | — | **1.0576** | **1.0445** | — | — | — | — |

---

## 8. Discovery of the Gradient Quantization Bloat Trap and `pos16=5` (`seg_28`)

Under single-shift 16-bit backward quantization (`pos16=1`), CPU activation X-ray (`xray_l5_pos`) revealed severe monotonic residual bloat: `x_final_rms` surged `2.36` (`seg_12`) -> `6.707` (`seg_25`) -> **`7.200` (`seg_28`)**, with Layer 5 `t=0` BOS-sink energy reaching **`2,369.3`** and `logits_max > 30.0`, forcing `k*` down to `k=7..9`.

Our 8-arm precision dissection (`P0–P7` from `seg_28.u2ckpt` on `524,288` identical unseen tokens, `sel_base=3.041476`):
- `P2` (`pos16=1`, `k=6`): `Δsel = -0.001456`, `x_final_rms` **grew** `7.200 -> 7.249` (`P3` at `k=5`: `Δsel = -0.000084`, **grew** to `7.284`).
- `P0` (`pos16=0`, full `B=24` oracle, `k=6`): `Δsel = -0.002133` (**+46.5%** deeper; `P1` at `k=5` was **10.3×** deeper than `P3`), `x_final_rms` **shrank** to `7.188`, `590 tok/s`.
- **`P7` (`pos16=5`: per-row `POS16` + `B=24` `dWd` + `B=24` attn bwd — WINNER):** **`Δsel = -0.002128` (`99.8%` of full `B=24` oracle!)**, `Δprose = -0.000237` (vs `-0.000239`), `Δconv = -0.003225` (vs `-0.003228`), `x_final_rms = 7.182` (healed!), at **`1,390 tok/s` (`2.36×` oracle speed!)**, `ef=0`.

---

## 9. 16-Segment Residual Healing, `2.38×–2.70×` Re-Acceleration and Quadratic Curvature Fit

Deploying `pos16=5` (`seg_29`) + `da=64, sel=64` (`seg_33`) produced **16 consecutive segments of monotonic activation healing**:
- `x_final_rms`: `7.200` (`seg_28`) -> `7.064` (`seg_32`) -> `6.944` (`seg_36`) -> `6.743` (`seg_40`) -> **`6.504` (`seg_44`, `-0.696` total)**
- Layer 5 `t=0` BOS-sink: `2,369.3 -> 2,233.8` (`-135.5` total); `logits_max`: `>30.0 -> 28.78` (first `<29.0`!)
- Step size recovered **16×** from `k=9` (`seg_32`) -> `k=7 -> 6 -> 5`, locking **`28/28` straight clean `k*=5` accepts** through completed `seg_45` (which also hit a 17th X-ray heal `x_final_rms 6.470`, `logits_max 28.71`, and `val_surp 3.3984 < 3.40`)!
- **4-Segment Velocity Re-Acceleration (`M10 -> M11` vs `M8 -> M9`):** `clean -0.0056` (**`2.42×`**), `prose -0.0076` (**`2.38×`**, faster than `M6 -> M7` `-0.0064`), `conv -0.0062` (**`2.70×`**), `fact_swap` NLL **`-0.0705`** (`2.3991 -> 2.3286`).
- **Exact 2-Point Quadratic Curvature Fit at Milestone #10 (`seg_40` `T0` vs `T1` vs `T2`):** `T0` (`da=64, k=5, w8`, `Δsel=-0.001120`, sum BPB `-0.00207`, all 3 splits down) beat `T1` (`da=64, k=4`, `hold=1`, `Δsel=+0.001766`) and `T2` (`da=32, k=5, w16`, `Δsel=-0.000693`, regressed `clean +0.00062`, sum `-0.00121`). Fitting `ΔL(u) = -Au + Bu^2` gives `A = 0.003123`, `B = 0.002003`, **`k_opt = 5.36`** (`k=5` captures **`92.0%`** of the theoretical optimum `-0.001217`).

---

## 10. Systematic Falsification Record (14 Controlled Negative Results)

All 14 discarded hypotheses across the `131M` campaign (every arm tested on matched unseen tokens from the same parent checkpoint, `ef=0`):
`E1` (`pol=8 k=3 w64`, hold), `F2` (`pol=10` Complete muP, 39% slower clean + bloat), `F3` (`da=32` under `pos16=1`), `G1` (`k=5 w32`, hold), `G2` (`pol=9` muP readout, hold), `G3` (`k=6 w32`, regressed clean/conv), `G4` (`da=32 k=5` under `pos16=1`, hold), `H1/H2` (`pol=7` empirical Fisher trace, both hold), `P5` (`B=24` full FFN bwd, zero gain over `dWd`), `Q1/Q2` (slower EMA `k1=4,k2=6` & `k1=5,k2=7`, both hold), `R2` (`pol=12` boundary damping, hold), `S0` (fresh optimizer reset `--init-from`, hold), `T1` (`da=64 k=4` at `M10`, hold), and `T2` (`da=32 k=5 w16`, regressed `clean` and `42%` worse total BPB).

---

## 11. Qualitative Verbatim Audit at Milestone #11 (`seg_44`)

- **Emergent In-Context Noun Copying (`swap_echo = 12/24 = 50.0%`, 4 full pairs):**
  - `cedar` / `granite`: `"The bench by the cedar gate is the cedar gate.[EOS]"` | `"The bench by the granite gate is the bench by the granite gate. The bench is the bench by the granite gat..."`
  - `harbour`: `"There are many ways to sketch the harbour at dawn. The harbour is a bigger way to sketch the harbour. The harbour i..."`
  - `lighthouse`: `"There are many ways to make it easy to get to the coastal lighthouse yesterday.[EOS]"`
  - `marigold`: `"It is a great way to make a hallway door clean. How many hallway door marigolds are?[EOS]"`
- **Candid Unresolved Failures (Raw Stage 4A Base — NOT Conversational Yet):**
  - `D01 T1` (loop, no `[EOS]`): `"There are many ways to get a coats at a party in a party that is awful. The most important thing is to get a coats at a party in a party that is awful. The most..."`
  - `D08 T1` (`0/3` `[EOS]`, `rep4=0.52`): `"I'm not sure if I'm not sure if you're not sure if you've been sure if you're not sure if you're sure if you've been sure if you're sure if you've got a fe..."`
  - `sky`: `"The sky is a bigger sunset. It is a bigger sunset.[EOS]"` | `gravity_followup`: `"The Moon is a piece of Earth that is a piece of Earth.[EOS]"`
  - `zephyria_recall` (29th consecutive miss since `seg_15`; hit `"Lumina"` on `seg_06–15`): `" the capital of the capital. The capital is the capital of the capital.
The capital is the capital of the capital. ..."`
  - `honesty_missing_info`: `"There were many different types of kitchens that were used to make thermometer in thermometer and were used to make thermometer in ther..."`
  - **`fact_swap` paradox:** Mean NLL fell `4.2906 -> 2.3286`, yet binary accuracy remains coin-flip (`42/80`, `0/20` all-four, `corr 2.3286` vs `foil 2.3281`, balanced `8–9/16` across all 5 families).

---

## 12. Limitations, Open Problems and Roadmap

- **Proven:** `472/472` zero-axiom Lean 4.35.0 declarations (`11` modules), `0` purity violations (incl. live `phase2.metal` & `phase2_host.m`), foundation v2.0 `24/24` `0-bit` parity & `80/80` recall + live v2.1 `0`-mismatch RMSNorm/SwiGLU/L2Adam & `0` doc-leak verification, `131.44M` clean-room training (`ef=0`), causal proof & cure of gradient-quantization residual bloat (`pos16=5`, 16 heals through M11 / 17 through `seg_45`), `2.38×–2.70×` re-acceleration (`28/28` `k*=5` accepts).
- **Open:** Remaining GPT-2 `124M` gaps (`0.3846` prose / `0.4736` dialogue), relational `fact_swap` discrimination (`42/80`), Stage 4A completion through `seg_48` (re-testing `k=4` once `x_final_rms < ~6.3`) and `seg_96` (plus clean-room `Stream v3` if needed), author-gated Stage 4B `[WHY]...[/WHY]` + spoken-reply annealing on abliterated `:8084`, sealed 16-conversation `withheld/` evaluation, Tier-3 verification, and Maria Smith's unscripted live Discord chat test.

---

## 13. Cryptographic Provenance and References

| Artefact | Verified SHA-256 |
|---|---|
| DyadicCarrier.lean (92/92, 0 axioms) | `2819002f71bdee623c45741bcd14394f2ca66c2a82fc67513bb69323ca3090cd` |
| Learning.lean (121/121, 0 axioms) | `db180fde6164b94b1ec76b82555942134942896f5a57eea7f1f597fb91f41d3f` |
| Block.lean (42/42, 0 axioms) | `44312a96eaee754fccaee1bbdd4cf13a866dc0c0ef61958cf33ab30165bd0d5b` |
| RMSNorm.lean (25/25, 0 axioms) | `27bb632de0e4b5e21d55591047aa3cb7ccd7c6e47cd64f20b58d56ee20347688` |
| DocIsolation.lean (15/15, 0 axioms) | `ee9706125cbdbbbf04bacdc04005029a22c8add6c04c798659c8b94a5e3130d6` |
| FoldPartition.lean (32/32, 0 axioms) | `fd9093ece9c667ff2206da8901fc9dc86eacec7dd93a975974bbf89002b42257` |
| Tokenizer.lean (35/35, 0 axioms) | `912a81f09611955edbc3a57fede05a0237119a44a5a78244fd02d9f0736126c0` |
| Admission.lean (37/37, 0 axioms) | `c942d29cbdc3b70fa4e97c8eaceb29d4b967d2eee83dbfb947285e69968a476c` |
| Phase / Reentry / Decode (73/73, 0 ax) | `72d0b9fe6074f9629537 / 2c37e9da9f0c1f4879b2 / a1d4ec0c85208219168c` |
| Clean-room MDL tokenizer (V=2,729) | `ead36d22fc4d296d97474b622f960e81104bf5159dffbf14861e1b21266f8f6c` |
| Stream v2 train.u32 / val.u32 | `da7ac9429a0e142f39a5556b1da1 / adf7a7f6a8f4a88a8334c6a4b343` |
| Locked UNISON_CONSTITUTION.txt | `f4433fef983d2c014c31fec59b59daf3622b1bcb1cdaac2d3a05df1798261298` |
| Frozen GPT-2 124M FP32 safetensors | `248dfc3911869ec493c76e65bf2fcf7f615828b0254c12b473182f0f81d3a707` |
| Matched dialogue target (53,160 B) | `b0155771b9f9ea05b994fb471c88fe35b01d5a66262c9a9e15f1a7908988e05d` |
| Matched prose target (50,911 B) | `4b5db20089ed4006f1038d0707c1fcf505bc05bda772f50007239f2359cc36e4` |
| 131M seg_01 checkpoint (4.19M tok) | `06f2700ec18bc2836ffcf7d409da4e789bd9f5dffa654a1fab52a0b5d2817fcc` |
| 131M Milestone #11 seg_44 checkpoint | `49c5f965b11771d5b9f89425dcbbc58b7bb345108e5b3a93a930e1595a40acc0` |
| eval_seg_44.json (Milestone #11) | `2830c2b1190140ac2acc33b1d280bc04ac098d2b55ce8a7f4ce56740eafb99e0` |
| Live v2.1 Metal: phase2.metal / host | `4b924a2309891399fba3c6433f3c / 1f97b8c27777de49b8b091b30e77` |
| Foundation Tier-1 Metal (v2.0 receipt) | `f73cbae3df9486fcc9a6c5c749139f44a3164bbbf3da082bc9539d610eba6c83` |

### References
1. Smith, M. (2026). *Unison: Smithian Fold Theory as a Computational Architecture for Exact-Integer Language Learning.* Versions 1.0–3.0. Zenodo (`10.5281/zenodo.25071741`, `25071945`, `25072119`). Withdrawn.
2. Smith, M. (14 Dec 2026). *Unison v2: Formal Correction of Versions 1.0–3.0 and Progress Report on Strictly Unsigned, Zero-Axiom Smithian Fold Theory Language Learning.* Version 4.0. Zenodo (`10.5281/zenodo.25215542`).
3. Smith, M. (20 Dec 2026). *Unison v2: Language Prediction, Repetition and Multi-Turn Conversation in Smithian Fold Theory.* Version 5.0. Zenodo (`10.5281/zenodo.25459880`, Concept `10.5281/zenodo.25071740`).
4. Smith, M. (2026). *Smithian Fold Theory: Zero-Axiom, Zero-Free-Parameter Derivations from First Principles — Lean 4 Formal Verification.* Zenodo (`10.5281/zenodo.25056363`).
5. Radford, A. et al. (2019). *Language Models are Unsupervised Multitask Learners.* OpenAI (`openai-community/gpt2`, 124M frozen control).
6. Zhang, B. & Sennrich, R. (2019). *Root Mean Square Layer Normalization* (NeurIPS); Yang, G. et al. (2022). *Tensor Programs V: Tuning Large Neural Networks via Zero-Shot Hyperparameter Transfer* (ICML).
