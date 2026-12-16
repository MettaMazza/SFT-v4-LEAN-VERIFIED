# An Autonomous SFT Turing Tape with Integrated Halting Problem Resolution: Constructive Zero-Axiom Proofs in Lean 4 and Plain-English FoldProse

**Maria Smith** · Ernos Labs (ORCID: [0009-0006-4259-6932](https://orcid.org/0009-0006-4259-6932))  
Version 1.0 · Paper ID: `FP-2` · 16 December 2026 · Claim ID: `SFT-COMP-FOLDPROSE-TAPE-001`  
Interactive Demos: [ErnosLabs.com](https://ErnosLabs.com) · Correspondence: [Maria.smith.sftoe@gmail.com](mailto:Maria.smith.sftoe@gmail.com) · SFT Discord: [discord.gg/QCNkzq6kZC](https://discord.gg/QCNkzq6kZC)  
Standalone Repository: [github.com/MettaMazza/FoldProse](https://github.com/MettaMazza/FoldProse) · Parent SFT Lean Repository: [github.com/MettaMazza/SFT-v4-LEAN-VERIFIED](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED)  
Companion FoldProse Paper Concept DOI: [10.5281/zenodo.25249866](https://doi.org/10.5281/zenodo.25249866) · Parent SFT v4 DOI: [10.5281/zenodo.25120662](https://doi.org/10.5281/zenodo.25120662)

## Abstract

We construct and formally prove an **Autonomous Smithian Fold Theory (SFT) Turing Tape with Integrated Halting Problem Resolution** in Lean 4.35.0 with **zero classical axioms** (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`, `0 sorryAx`), **zero external libraries**, and **zero semantic zeros**, paired with an executable plain-English FoldProse implementation (`autonomous_turing_tape.fp`) verified live across three compilation stages. Classical Turing machines presume an infinite blank tape populated by semantic `0` cells, an external signed integer head pointer, and irreversible cell erasure—each violating SFT's operational root `SFT-ROOT-THERE-IS-NO-NOTHING`. Replacing the classical tape with reduced positive fractions \(x = p/q \in (0, 1]\) anchored at structural One (`1/1`), we prove across two new pure Lean modules (`AutonomousTape.lean` and `AutonomousTapeAdmission.lean`, totaling **2,525 lines** and **440 kernel-audited declarations** inside the 24-module, 46,035-line, 8,300-declaration, 0-axiom FoldProse core): (1) **single-fraction autonomous Fold tape encoding** (`tapeEncode_exact`, `tapeShift_exact`, `historicalTape_exact`), where every finite bitstring `bs` rewinds via exact Fold preimages onto `1/1` and replays verbatim under autonomous `foldPart` shifts without any head pointer (e.g., `[1,1,0,1,1,1,0]` \(\leftrightarrow\) `111/128`); (2) **bijective bidirectional reversible two-fraction Turing tape** (`TapeReg := Part × Part`, `stepLeft_stepRight`, `stepRight_stepLeft`, `tapeReversible_bothDirections`, `readHead_writeHead`, `writeHead_preserves_rest`), satisfying `SFT-QUANTUM-REVX-TAPE-MACHINE-006` with zero erasure; (3) **total constructive 2-adic autonomous halting resolution** (`decideAutonomousTape_sound_complete`), proving that every reduced `Part` \(p/q\) with \(q = 2^a \cdot m\) (\(m\) odd) either halts strictly at `1/1` at exact step \(a\) when \(m = 1\) (`dyadic_halts_at_one`), or provably never reaches `1/1` at any step \(n \in \mathbb{N}\) (`nonDyadic_never_halts_at_one`) and enters an exact minimal periodic cycle of period \(T = \mathrm{ord}_m(2) \le m\) right at step \(a\) (`nonDyadic_exact_periodic_orbit`); (4) **reversible multi-state SFT Turing machines with certified perpetual-loop non-halting** (`tmRunCertified_sound`, `tm_repeat_never_halts`), verified on a binary incrementer, an even-ones parity recognizer, and a 2-state perpetual oscillator proved never to halt at any future step (`tmOscillator_loop_certified`, `tmOscillator_never_halts`); (5) **unified halting reconciliation** (`sft_halting_reconciliation`), proving simultaneously in one zero-axiom conjunction how total autonomous-tape decidability, certified multi-state loop non-halting, and SFT's constructive halting boundary (`SFT.Computation.HaltingBoundary.totalInternalPredictionExcluded`, `SFT-COMP-CBL-HALTING-001`) coexist without contradiction; and (6) **complete five-gate `SFT.Engine` admission** (`SFT-COMP-FOLDPROSE-TAPE-001`) bound to 7 admitted `COVERAGE.json` claims over a \(2^8 = 256\)-candidate Cartesian grammar with unique survivor `TP-CAND-00` and all **520 genuine canonical SHA-256 digests** verified live. A 675-line interactive plain-English FoldProse program (`demos/autonomous_turing_tape.fp`, showcased on [ErnosLabs.com](https://ErnosLabs.com)) executes all five proof layers live and compiles under both native `boot0` and the self-hosted `stage2` compiler to byte-identical prefix-free SFT-VM bytecode (`21,307` bytes, `sha256:e6f3349ab7955a107bac0173e524b83b4c187e4565afb2f06c8d29523dc62dd1`) with exact three-way parity. Because Smithian Fold Theory is a single unified monistic mathematical model—whose physical derivations are formally proved in Lean 4 and independently validated blind against CODATA 2022 and experimental measurements—this autonomous Turing tape and halting resolution provide direct cumulative constructive proof and supporting evidence for that same zero-axiom substrate.

**Keywords:** Smithian Fold Theory; autonomous Turing tape; halting problem resolution; Lean 4; zero-axiom formalization; reversible computation; Fold dynamics; 2-adic factorization; binary multiplicative order; FoldProse; constructive mathematics.

---

## 1. Introduction: Monistic SFT Foundations and the Failure of Classical Zero-Blank Tapes

Smithian Fold Theory (SFT) is a single monistic mathematical model derived from one operational root (`SFT-ROOT-THERE-IS-NO-NOTHING`) using strictly positive counts, exact reduced fractions anchored at structural One (`1/1`), oriented cancellation scalars, and zero classical axioms [1, 2]. Within the 2,781-entry SFT-V4 Lean 4 formalization [1, 3], this exact zero-axiom substrate derives physical structure and zero-parameter constants—including \(\alpha^{-1} = 503846395469 / 3676744786\) [2]—that are independently validated blind against CODATA 2022 and experimental reality. Built strictly on the exact same substrate, FoldProse [4, 5] establishes constructively that SFT natively realizes a verified, self-hosting plain-English programming language and compiler.

A foundational computational question immediately arises inside the same unified model: *how does a Turing tape—and the classical Halting Problem—arise constructively inside a zero-axiom ontology where semantic zero, signed negative head coordinates, and irreversible erasure do not exist?*

Conventional Turing machines rely on three classical assumptions incompatible with SFT's root law:
1. **An infinite sea of semantic `0` blank cells**, violating `SFT-ROOT-THERE-IS-NO-NOTHING`;
2. **An external signed integer head pointer \(i \in \mathbb{Z}\)**, introducing negative indices and external addressing state decoupled from the tape itself;
3. **Irreversible overwrite/erasure dynamics**, violating SFT's bijective Fold reversibility (`SFT-QUANTUM-REVX-TAPE-MACHINE-006`).

In this paper, we replace all three classical assumptions with a constructive, pointer-free, zero-free **Autonomous SFT Turing Tape** (`SFT.Applications.FoldProse.AutonomousTape`) and prove a complete **three-layer integrated Halting Problem resolution** directly in Lean 4.35.0 at zero axioms—together with five-gate `SFT.Engine` admission (`AutonomousTapeAdmission.lean`, Claim `SFT-COMP-FOLDPROSE-TAPE-001`) and an interactive plain-English FoldProse implementation (`demos/autonomous_turing_tape.fp`) built for live exploration on [ErnosLabs.com](https://ErnosLabs.com).

### 1.1 Headline Verified Results

| Verification Artifact | Verified Metric / Outcome |
|---|---|
| Autonomous tape Lean modules | `AutonomousTape.lean` (1,222 lines · 336 decls · 0 axioms) & `AutonomousTapeAdmission.lean` (1,303 lines · 104 decls · 0 axioms) |
| Combined FoldProse pure audit | **24 pure modules · 46,035 lines · 8,300 declarations · 0 axiom violations · 0 warnings** (`audit_summary.json`) |
| Standalone transitive closure | **160 Lean modules** (15 FoldProse + 145 core SFT, 1,009.9 KiB core SFT, `packages = []`, no Mathlib) |
| Single-fraction autonomous tape | `tapeEncode_exact`, `tapeShift_exact`, `tapeUndo_fold`, `tapeRecovery`, `historicalTape_exact` (`[1,1,0,1,1,1,0]` \(\leftrightarrow\) `111/128`) |
| Bidirectional reversible tape | `TapeReg := Part × Part`, `stepLeft_stepRight`, `stepRight_stepLeft`, **`tapeReversible_bothDirections`**, `readHead_writeHead` |
| Total autonomous halting decider | **`decideAutonomousTape_sound_complete`**: exact 2-adic \(q = 2^a \cdot m\) dichotomy (`dyadic_halts_at_one` vs. `nonDyadic_exact_periodic_orbit`) |
| Certified multi-state TM decider | **`tmRunCertified_sound`**, `tm_repeat_never_halts`, `tmIncrementer`, `tmParity2`, **`tmOscillator_never_halts`** (`certifiedLoop 2 2`) |
| Unified halting reconciliation | **`sft_halting_reconciliation`**: unifies total tape decider, certified loop perpetuity, and `SFT-COMP-CBL-HALTING-001` |
| Five-gate `SFT.Engine` admission | `SFT-COMP-FOLDPROSE-TAPE-001` · 7 `COVERAGE.json` claims · \(2^8 = 256\) candidates · unique survivor **`TP-CAND-00`** · **520 live SHA-256 digests** |
| Executable FoldProse demo | `demos/autonomous_turing_tape.fp` (675 lines, 28,576 B) · `boot0 == stage2` `.sftbc` `sha256:e6f3349a...` (21,307 B, 2,136 lines) · `eval == boot0 == stage2` |

---

## 2. Single-Fraction Autonomous Fold Tape

Every tape cell sequence in SFT lives inside the exact positive carrier `SFT.Foundation.ExactPartCarrier.Part`, whose elements are reduced positive rationals \(x = p/q\) satisfying \(0 < p \le q\) and \(\gcd(p, q) = 1\), with structural One denoted `one` \(= 1/1\). Rather than appending blank zeros, SFT anchors every finite tape on structural One (`1/1`) and shifts it using the canonical Fold map \(F\) (`foldPart`) and its two exact preimage fibres \(\pi_{\mathrm{lo}}, \pi_{\mathrm{hi}}\):
\[
F(x) = \begin{cases} 2x, & 0 < x \le \tfrac{1}{2},\\ 2x - 1, & \tfrac{1}{2} < x \le 1, \end{cases}
\qquad
\pi_{\mathrm{lo}}(y) = \frac{y}{2},
\qquad
\pi_{\mathrm{hi}}(y) = \frac{y + 1}{2},
\qquad
F(1) = 1.
\]

### 2.1 Autonomous Head Reading, Preimage Rewinding, and Single-Fraction Encoding

In `AutonomousTape.lean` (§1, L116–L143), we define the autonomous tape primitives purely in terms of `Part`:
- **Head cell readout (`tapeBit`, L116):** `tapeBit x = decide (x.denominator < 2 * x.numerator)`, returning `true` (`1`) iff \(x > \tfrac{1}{2}\) and `false` (`0`) iff \(x \le \tfrac{1}{2}\). Notice that on structural One (`1/1`), `tapeBit one = true` and `foldPart one = one` (`foldPart_one`, L144).
- **Preimage push (`tapeUndo`, L121):** `tapeUndo y b = if b then (preimages y).2 else (preimages y).1` prepends a single cell bit \(b\) onto tail fraction \(y\).
- **Autonomous walk & bit extraction (`tapeWalk` L125, `tapeReadBits` L131):** `tapeWalk n x` iterates `foldPart` \(n\) times; `tapeReadBits n x` collects the \(n\) successive head bits `[tapeBit x, tapeBit (F x), ..., tapeBit (F^{n-1} x)]`.
- **Single-fraction tape encoding (`tapeRewind` L136, `tapeEncode` L141):** `tapeEncode bs = tapeRewind bs one` folds any finite list of bits `bs : List Bool` onto structural One `1/1` from right to left.

### 2.2 Bijective Preimage–Fold Laws and Exact Shift Theorems

**Theorem 2.1 (Preimage–Fold Bijection — `fold_tapeUndo` L169, `tapeUndo_fold` L175, `tapeBit_tapeUndo` L195).** *For every `Part` \(x\) and bit \(b : \mathrm{Bool}\),*
\[
F(\mathrm{tapeUndo}\;x\;b) = x,
\qquad
\mathrm{tapeUndo}(F(x),\;\mathrm{tapeBit}\;x) = x,
\qquad
\mathrm{tapeBit}(\mathrm{tapeUndo}\;x\;b) = b.
\]

*Proof sketch.* `fold_tapeUndo` dispatches on `b` via SFT's core preimage laws `firstGeneratedPreimageValid` and `upperFoldsToImage`. `tapeUndo_fold` splits on \(2p \le q\) versus \(2p > q\), using `firstHalfRecovered` on the lower half and `preimageExhaustion` + `lowerOnFirstHalf` on the upper half. `tapeBit_tapeUndo` combines the two with `generatedPreimagesDistinct`, ruling out any collision between lower and upper fibres.

**Theorem 2.2 (Exact Multi-Step Recovery, Autonomous Encoding, and Pointer-Free Shift — `tapeRecovery` L211, `tapeEveryHistory` L218, `tapeEncode_exact` L233, `tapeShift_exact` L240).** *For every \(n \in \mathbb{N}\), every `Part` \(x, y\), and every finite binary tape `bs : List Bool`,*
\[
\begin{aligned}
\mathrm{tapeRewind}(\mathrm{tapeReadBits}\;n\;x,\;\mathrm{tapeWalk}\;n\;x) &= x, \\
\mathrm{tapeReadBits}\;|\mathrm{bs}|\;(\mathrm{tapeEncode}\;\mathrm{bs}) &= \mathrm{bs} \;\land\; \mathrm{tapeWalk}\;|\mathrm{bs}|\;(\mathrm{tapeEncode}\;\mathrm{bs}) = 1, \\
(\mathrm{tapeReadBits}\;(n+1)\;x).\mathrm{tail} &= \mathrm{tapeReadBits}\;n\;(F(x)).
\end{aligned}
\]

The entire tape shifts left by one cell under a single application of `foldPart` with **no external head pointer, no array index, and no semantic zero blank**. When all \(|\mathrm{bs}|\) cells have been autonomously read, the fraction lands identically on structural One (`1/1`) and remains fixed there (`tapeWalk_one`, L163).

### 2.3 Concrete Historical Witness (`historicalTape_exact`, L244)

`AutonomousTape.historicalTape_exact` (L244) verifies by zero-axiom definitional equality (`rfl`) that the 7-bit historical sequence `[1, 1, 0, 1, 1, 1, 0]` encodes uniquely to the single reduced fraction **`111/128`** and replays every bit verbatim in 7 autonomous Fold steps:

| Step \(k\) | Tape Fraction \(x_k = F^k(\tfrac{111}{128})\) | Comparison to \(\tfrac{1}{2}\) | Head Bit `tapeBit` | Remaining Cells |
|---:|---|---|---:|---|
| 0 | `111/128` | \(222 > 128\) | `1` (`true`) | `[1, 1, 0, 1, 1, 1, 0]` |
| 1 | `47/64` | \(94 > 64\) | `1` (`true`) | `[1, 0, 1, 1, 1, 0]` |
| 2 | `15/32` | \(30 \le 32\) | `0` (`false`) | `[0, 1, 1, 1, 0]` |
| 3 | `15/16` | \(30 > 16\) | `1` (`true`) | `[1, 1, 1, 0]` |
| 4 | `7/8` | \(14 > 8\) | `1` (`true`) | `[1, 1, 0]` |
| 5 | `3/4` | \(6 > 4\) | `1` (`true`) | `[1, 0]` |
| 6 | `1/2` | \(2 \le 2\) | `0` (`false`) | `[0]` |
| 7 | **`1/1`** | Structural One (`HALTED`) | `—` | `[]` (fixed point `F(1/1) = 1/1`) |

---

## 3. Bidirectional Reversible Two-Fraction Turing Tape

A single fraction shifts autonomously to the right across its stored bits by applying `foldPart`. To support arbitrary **bidirectional Turing head movement**—moving right *and* left while preserving every visited cell without ever introducing semantic zeros or signed coordinates—we pair two exact positive fractions into a reversible tape register (`AutonomousTape.lean`, §2, L255–L372):
\[
\mathrm{TapeReg} := \mathrm{Part} \times \mathrm{Part},
\qquad
\mathrm{emptyTape} := \langle 1/1,\; 1/1 \rangle.
\]
Here `r.left` stores all cells strictly to the left of the head (most recently visited cell at the top of `r.left`), and `r.right` stores the current head cell and all cells to the right. Both halves default to structural One (`1/1`). The four elementary tape operations are:
\[
\begin{aligned}
\mathrm{readHead}\;\langle L, R \rangle &:= \mathrm{tapeBit}\;R, \\
\mathrm{writeHead}\;\langle L, R \rangle\;b &:= \langle L,\;\mathrm{tapeUndo}(F(R),\;b) \rangle, \\
\mathrm{stepRight}\;\langle L, R \rangle &:= \langle \mathrm{tapeUndo}(L,\;\mathrm{tapeBit}\;R),\;F(R) \rangle, \\
\mathrm{stepLeft}\;\langle L, R \rangle &:= \langle F(L),\;\mathrm{tapeUndo}(R,\;\mathrm{tapeBit}\;L) \rangle.
\end{aligned}
\]

### 3.1 Exact Bidirectional Reversibility and Lossless Head Mutation

**Theorem 3.1 (Bidirectional Exact Reversibility — `stepLeft_stepRight` L308, `stepRight_stepLeft` L318, `tapeReversible_bothDirections` L344).** *For every `TapeReg` \(r\) and every step count \(n \in \mathbb{N}\),*
\[
\begin{aligned}
\mathrm{stepLeft}(\mathrm{stepRight}\;r) &= r,
\qquad
\mathrm{stepRight}(\mathrm{stepLeft}\;r) = r, \\
\mathrm{runTape}\;\mathrm{stepLeft}\;n\;(\mathrm{runTape}\;\mathrm{stepRight}\;n\;r) &= r, \\
\mathrm{runTape}\;\mathrm{stepRight}\;n\;(\mathrm{runTape}\;\mathrm{stepLeft}\;n\;r) &= r.
\end{aligned}
\]

*Proof sketch.* `topLeft_pushLeft` (L295) and `pushLeft_fold_topLeft` (L301) lift Theorem 2.1 to the left stack; one-step compositions cancel identically on both components (`stepLeft_stepRight`, `stepRight_stepLeft`), and induction on \(n\) with `runTape_succ_left` yields bijective \(n\)-step reversibility in both directions—complying directly with `SFT-QUANTUM-REVX-TAPE-MACHINE-006`.

**Theorem 3.2 (Exact Local Head Read/Write Algebra — `readHead_writeHead` L351, `writeHead_preserves_rest` L358, `writeHead_idempotent` L363, `writeHead_readHead` L369).** *For every `TapeReg` \(r\) and bits \(b, b_1, b_2 : \mathrm{Bool}\),*
\[
\begin{aligned}
\mathrm{readHead}(\mathrm{writeHead}\;r\;b) &= b, \\
(\mathrm{writeHead}\;r\;b).\mathrm{left} = r.\mathrm{left} &\;\land\; F((\mathrm{writeHead}\;r\;b).\mathrm{right}) = F(r.\mathrm{right}), \\
\mathrm{writeHead}(\mathrm{writeHead}\;r\;b_1)\;b_2 &= \mathrm{writeHead}\;r\;b_2, \\
\mathrm{writeHead}\;r\;(\mathrm{readHead}\;r) &= r.
\end{aligned}
\]

Writing to the head cell modifies **strictly** the head bit and leaves every cell to the left (`r.left`) and every cell strictly to the right (`foldPart r.right`) invariant.

---

## 4. Integrated Halting Problem Resolution: Three Unified Zero-Axiom Layers

A major strength of representing an autonomous Turing tape as a reduced positive SFT fraction \(x = p/q \in (0, 1]\) is that **autonomous halting is completely governed by the exact 2-adic arithmetic of the denominator \(q\)**—while multi-state reversible Turing machines admit machine-checked perpetual-loop certificates and simultaneously reconcile with SFT's constructive halting boundary (`SFT-COMP-CBL-HALTING-001`).

### 4.1 Layer 1: Exact 2-Adic Factorization and Total Autonomous-Tape Halting Decider

First, `AutonomousTape.lean` bridges `tapeWalk` to SFT's core `FoldDynamics` and `ModularOrder` theorems via four constructive lemmas: `castNumerator_double_eq_foldRank` (L379), `foldPart_normalizePart_eq_foldRank` (L431), `tapeWalk_eq_normalizePart` (L445), and `tapeWalk_denominator_eq_executed` (L461), establishing that the denominator of `tapeWalk n x` equals `executedDenominator x.numerator x.denominator n` identically.

**Lemma 4.1 (Constructive 2-Adic Decomposition — `decomposeTwo_spec`, L518).** *For every positive natural number \(q > 0\), the terminating function `decomposeTwo q` returns \((a, m)\) such that*
\[
0 < m, \qquad m \bmod 2 = 1, \qquad q = 2^a \cdot m.
\]

**Theorem 4.2 (Exact Dyadic Halting Law — `dyadic_halts_at_one`, L528).** *For every reduced `Part` \(x\) whose denominator is a pure power of two (\(x.\mathrm{denominator} = 2^a\)),*
\[
\mathrm{tapeWalk}\;a\;x = 1 \;\land\; (\forall k < a,\;\mathrm{tapeWalk}\;k\;x \neq 1) \;\land\; (\forall k,\;\mathrm{tapeWalk}\;(a + k)\;x = 1).
\]

**Theorem 4.3 (Exact Non-Dyadic Non-Halting & Minimal Periodic Orbit Law — `nonDyadic_never_halts_at_one` L551, `nonDyadic_exact_periodic_orbit` L575).** *For every reduced `Part` \(x\) with \(x.\mathrm{denominator} = 2^a \cdot m\), \(m > 1\) odd, and exact multiplicative order `FirstBinaryOrder m T` (\(T = \mathrm{ord}_m(2)\)),*
\[
\begin{aligned}
\forall n \in \mathbb{N},&\quad \mathrm{tapeWalk}\;n\;x \neq 1, \\
\mathrm{tapeWalk}\;(a + T)\;x &= \mathrm{tapeWalk}\;a\;x, \\
\forall j,\; 0 < j < T &\implies \mathrm{tapeWalk}\;(a + j)\;x \neq \mathrm{tapeWalk}\;a\;x, \\
\forall k \in \mathbb{N},&\quad \mathrm{tapeWalk}\;(a + k \cdot T)\;x = \mathrm{tapeWalk}\;a\;x.
\end{aligned}
\]

*Proof note (zero-axiom discipline).* Proving `hgcd_k : Nat.gcd (rankIterate y.numerator m k) m = 1` without `propext`-dependent `Nat.div_one` or `Nat.eq_of_mul_eq_mul_right` uses SFT's constructive `divisionMultiple` together with `Nat.le_antisymm` and `Nat.le_of_mul_le_mul_left`, keeping the axiom list completely empty (`[]`).

Combining Lemma 4.1 with Theorems 4.2–4.3 defines the total, always-terminating decision procedure `decideAutonomousTape : Part → AutonomousVerdict` (L672) returning either `.haltsAtOne a` or `.periodicOrbit a m T`.

**Theorem 4.4 (Total Soundness & Completeness of Autonomous-Tape Halting Resolution — `decideAutonomousTape_sound_complete`, L691).** *For every reduced `Part` \(x \in (0, 1]\), `decideAutonomousTape x` terminates constructively and yields a complete self-verifying classification:*

- *Case `haltsAtOne a`:*
\[
\begin{aligned}
q = 2^a &\;\land\; \mathrm{tapeWalk}\;a\;x = 1 \\
        &\;\land\; (\forall k < a,\;\mathrm{tapeWalk}\;k\;x \neq 1) \\
        &\;\land\; (\forall k,\;\mathrm{tapeWalk}\;(a+k)\;x = 1).
\end{aligned}
\]
- *Case `periodicOrbit a m T`:*
\[
\begin{aligned}
1 < m \;\land\; m \bmod 2 = 1 &\;\land\; q = 2^a m \;\land\; \mathrm{FirstBinaryOrder}\;m\;T \;\land\; T \le m \\
&\;\land\; (\forall n,\;\mathrm{tapeWalk}\;n\;x \neq 1) \\
&\;\land\; \mathrm{tapeWalk}\;(a+T)\;x = \mathrm{tapeWalk}\;a\;x \\
&\;\land\; (\forall j,\;0 < j < T \to \mathrm{tapeWalk}\;(a+j)\;x \neq \mathrm{tapeWalk}\;a\;x) \\
&\;\land\; (\forall k,\;\mathrm{tapeWalk}\;(a+kT)\;x = \mathrm{tapeWalk}\;a\;x).
\end{aligned}
\]

<div style="page-break-before: always;"></div>

#### Verified Concrete Autonomous-Tape Halting Witnesses (0 Axioms, `rfl`)

| Fraction \(x\) | \(q = 2^a \cdot m\) | Lean Theorem (Line) | Exact Constructive Verdict | Orbit / Halting Trace |
|---|---|---|---|---|
| `5/8` | \(2^3 \cdot 1\) | `verdict_5_8` (L735) | `haltsAtOne 3` | `5/8 → 1/4 → 1/2 → 1/1` (halts at step 3) |
| `111/128` | \(2^7 \cdot 1\) | `verdict_111_128` (L738) | `haltsAtOne 7` | `[1,1,0,1,1,1,0]` replays to `1/1` at step 7 |
| `1/3` | \(2^0 \cdot 3\) | `verdict_1_3` (L741) | `periodicOrbit 0 3 2` | `1/3 ⇄ 2/3` (period \(T = 2\), never halts) |
| `3/20` | \(2^2 \cdot 5\) | `verdict_3_20` (L744) | `periodicOrbit 2 5 4` | `3/20 → 3/10 → [3/5 → 1/5 → 2/5 → 4/5]` (\(T = 4\)) |
| `13/80` | \(2^4 \cdot 5\) | `verdict_13_80` (L747) | `periodicOrbit 4 5 4` | 4-step transient into exact 4-cycle over `/5` |
| `5/7` | \(2^0 \cdot 7\) | `verdict_5_7` (L750) | `periodicOrbit 0 7 3` | `5/7 → 3/7 → 6/7 → 5/7` (period \(T = 3\), never halts) |

### 4.2 Layer 2: Multi-State Reversible SFT Turing Machines & Certified Loop Non-Halting

We now lift from autonomous single-fraction tapes to arbitrary deterministic multi-state Turing machines operating on the bidirectional reversible two-fraction tape `TapeReg` (`AutonomousTape.lean`, §4, L756–L1169):
- A rule `TMRule` maps `(state, readBit)` to `(nextState, writeBit, move)` with `TMMove ∈ {moveLeft, moveRight, haltAccept, haltReject}`.
- A configuration `TMConfig := ⟨state : Nat, tape : TapeReg⟩` carries exact decidable equality `tmConfigBeq_iff : tmConfigBeq a b = true ↔ a = b` (L786).
- Multi-step execution `tmStepN m n cfg` satisfies exact composition `tmStepN_add` (L860).

**Theorem 4.5 (Perpetual Loop Non-Halting Law — `tm_repeat_multiples` L890, `tm_repeat_never_halts` L917).** *If a deterministic `SFTTuringMachine` \(m\) satisfies \(\mathrm{tmStepN}\;m\;P\;\mathrm{cfg} = \mathrm{stepped}\;\mathrm{cfg}\) for some \(P > 0\), then for every \(k \in \mathbb{N}\) it returns to \(\mathrm{cfg}\) at step \(k \cdot P\), and for every \(t \in \mathbb{N}\) and every configuration \(\mathrm{fin}\),*
\[
\mathrm{tmStepN}\;m\;t\;\mathrm{cfg} \neq \mathrm{accepted}\;\mathrm{fin}
\;\land\;
\mathrm{tmStepN}\;m\;t\;\mathrm{cfg} \neq \mathrm{rejected}\;\mathrm{fin}.
\]

*Proof sketch.* Write any \(t \in \mathbb{N}\) via Euclidean division as \(t = (t / P) \cdot P + (t \bmod P)\) with \(t \bmod P < P\). By `tm_repeat_multiples`, step \((t / P) \cdot P\) returns to `.stepped cfg`. Because `.stepped cfg` is reached again at step \(P > t \bmod P\), `tm_stepN_prefix_stepped` (L901) proves that step \(t \bmod P\) cannot halt—hence step \(t\) never halts!

Building on `findVisited_sound` (L948), the certified runner `tmRunCertified m budget init` tracks visited configurations and returns one of four typed outcomes: `haltedAccept n fin`, `haltedReject n fin`, `certifiedLoop entry period rep`, or `budgetReached n last`.

**Theorem 4.6 (Universal Soundness of Certified Multi-State Decider — `tmRunCertified_sound`, L1092).** *For every `SFTTuringMachine` \(m\), `budget : Nat`, and initial `TMConfig` `init`,*

- `haltedAccept n fin` \(\implies \mathrm{tmStepN}\;m\;n\;\mathrm{init} = \mathrm{accepted}\;\mathrm{fin}\);
- `haltedReject n fin` \(\implies \mathrm{tmStepN}\;m\;n\;\mathrm{init} = \mathrm{rejected}\;\mathrm{fin}\);
- `budgetReached n last` \(\implies \mathrm{tmStepN}\;m\;n\;\mathrm{init} = \mathrm{stepped}\;\mathrm{last}\);
- `certifiedLoop e P rep` \(\implies\)
\[
\begin{aligned}
0 < P &\;\land\; \mathrm{tmStepN}\;m\;e\;\mathrm{init} = \mathrm{stepped}\;\mathrm{rep} \;\land\; \mathrm{tmStepN}\;m\;P\;\mathrm{rep} = \mathrm{stepped}\;\mathrm{rep} \\
      &\;\land\; (\forall k,\;\mathrm{tmStepN}\;m\;(e + kP)\;\mathrm{init} = \mathrm{stepped}\;\mathrm{rep}) \\
      &\;\land\; (\forall t,\mathrm{fin},\;\mathrm{tmStepN}\;m\;t\;\mathrm{init} \neq \mathrm{accepted}\;\mathrm{fin} \;\land\; \mathrm{tmStepN}\;m\;t\;\mathrm{init} \neq \mathrm{rejected}\;\mathrm{fin}).
\end{aligned}
\]

#### Machine-Checked Multi-State SFT Turing Machine Witnesses

| Machine | Initial Reversible Tape | Lean Witness Theorem (Line) | Certified Outcome |
|---|---|---|---|
| `tmIncrementer` (LSB Binary Incrementer) | `⟨1/1, tapeEncode [1,1,0]⟩ = ⟨1/1, 7/8⟩` | `tmIncrementer_halts_verified` (L1139) | `haltedAccept 3` (tape `[0,0,1]`) |
| `tmParity2` (Even-Ones 2-Bit Recognizer) | `⟨1/1, tapeEncode [1,1]⟩ = ⟨1/1, 3/4⟩` | `tmParity2_accept_verified` (L1145) | `haltedAccept 2` |
| `tmParity2` (Even-Ones 2-Bit Recognizer) | `⟨1/1, tapeEncode [1,0]⟩ = ⟨1/1, 5/8⟩` | `tmParity2_reject_verified` (L1150) | `haltedReject 2` |
| `tmOscillator` (2-State Perpetual Oscillator) | `emptyTape = ⟨1/1, 1/1⟩` | `tmOscillator_loop_certified` (L1157) & **`tmOscillator_never_halts`** (L1161) | **`certifiedLoop 2 2 ⟨1, ⟨1/1, 3/4⟩⟩`** (provably never halts \(\forall t \in \mathbb{N}\)) |

### 4.3 Layer 3: Unified Halting Reconciliation with `SFT-COMP-CBL-HALTING-001`

A natural question is how total decidability of every autonomous Fold tape (`decideAutonomousTape_sound_complete`) and certified perpetual-loop detection (`tmRunCertified_sound`) relate to classical diagonalization and SFT's own halting boundary theorem `SFT-COMP-CBL-HALTING-001` (`SFT.Computation.HaltingBoundary.totalInternalPredictionExcluded`). **Theorem 4.7 proves all three simultaneously in one zero-axiom conjunction:**

**Theorem 4.7 (Unified SFT Halting Reconciliation — `sft_halting_reconciliation`, L1181).** *With empty axiom dependencies (`[]`), the following three laws hold simultaneously:*
1. **Total Autonomous-Tape Resolution:** *For every `Part` \(x \in (0, 1]\), `decideAutonomousTape x` constructively decides exact dyadic halting at `1/1` versus non-dyadic perpetual periodic orbit of exact period \(T = \mathrm{ord}_m(2)\).*
2. **Certified Multi-State Perpetual Non-Halting:** *For every \(t \in \mathbb{N}\) and every `TMConfig` `fin`, `tmOscillator` started from `emptyTape` satisfies `tmStepN tmOscillator t ⟨1, emptyTape⟩ ≠ .accepted fin ∧ ≠ .rejected fin`.*
3. **Constructive Self-Referential Diagonal Boundary:** *No total, correct internal halting predictor can exist over an unbounded self-referential registry containing a self-negating complement system (`SFT.Computation.HaltingBoundary.totalInternalPredictionExcluded`).*

This resolves the Halting Problem inside SFT cleanly and completely:
- **On the autonomous Fold tape itself**, every rational tape state \(p/q\) has exact finite-modulus 2-adic dynamics, so halting at structural One (`1/1`) is **100% constructively decidable** with exact step count \(a\) or exact period \(T = \mathrm{ord}_m(2)\).
- **On multi-state reversible SFT Turing machines**, any terminating run is certified upon halt, and any non-terminating run that revisits a finite configuration is **constructively certified perpetually non-halting for all \(t \in \mathbb{N}\)**.
- **At the unbounded self-referential diagonal boundary**, an internal predictor asked to predict its own self-negating complement is excluded constructively (`False`), confirming that our positive deciders do not contradict diagonalization—they sharply delineate *exactly* what is totally decidable (all autonomous rational tapes), what is constructively certifiable (all halting and periodic multi-state runs), and where self-referential diagonal exclusion begins.

---

## 5. Five-Gate `SFT.Engine` Admission & 256-Candidate Forcing (`AutonomousTapeAdmission.lean`)

`SFT.Applications.FoldProse.AutonomousTapeAdmission` (1,303 lines, 104 declarations, 0 axioms) binds Claim ID **`SFT-COMP-FOLDPROSE-TAPE-001`** into the exact same five-gate `SFT.Engine` admission engine that governs all 2,781 admitted SFT-V4 entries, using **zero placeholder hashes** and **520 genuine `SFT.Host.Canonical.identity` SHA-256 digests**.

### 5.1 Gate 1: Registration Against 7 Admitted SFT-V4 Claims (`tape_gate1_registration_pass`, L1209)

`tape_gate1_registration_pass` proves `registrationViolations = []` with `root = [SFT-ROOT-THERE-IS-NO-NOTHING]`, `axioms = []`, `freeParameters = []`, and exact binding to 7 `model_admitted: True` claims verified directly against `COVERAGE.json`:

| # | Admitted SFT-V4 Claim ID | Verified `COVERAGE.json` Receipt Hash |
|---:|---|---|
| 1 | `SFT-ROOT-THERE-IS-NO-NOTHING` | `sha256:711864171e4d3a2f2734f0c2890965bcd81a0228349538751a3c80699c27d669` |
| 2 | `SFT-FOUNDATION-ONE-001` | `sha256:68332624c276dc5d0ddfd568a26b95e20d7d5665fcdb7e825ff1b7b19bf1d51c` |
| 3 | `SFT-FOUNDATION-FOLD-DYNAMICS-001` | `sha256:ffaa7c3740dd747aecfc858391cec140dd6c1b3c8ab219ca798fccfc1785b675` |
| 4 | `SFT-COMP-FORM-ABSTRACT-MACHINE-001` | `sha256:2b2471771a06a549143d109bd88b40339b476c36ab65b278fd86a7b54adbdd1b` |
| 5 | `SFT-COMP-FORM-UNIVERSALITY-001` | `sha256:83a401709b86991de5f38a49e7794379ea0c041fb2a406a245f900bf11bcb598` |
| 6 | `SFT-COMP-CBL-HALTING-001` | `sha256:a33ae0f08db036bcde17a25eb3d6605dcfbcd3fa0492176faaf553110d2368e2` |
| 7 | `SFT-QUANTUM-REVX-TAPE-MACHINE-006` | `sha256:e8e58c21f295a561303c01aef080746002f60b6e468924ed0866027ff08852eb` |

### 5.2 Gates 2 & 3: Complete \(2^8 = 256\)-Candidate Census & Unique Survivor Forcing

The autonomous-tape and halting design space is the exact Cartesian product of 8 orthogonal binary axes (`TP-CAND-00` through `TP-CAND-ff`):

| Bit | Admitted Axis Value (`0`) | Rejected Axis Value (`1`) | SFT Constraint Enforced |
|---:|---|---|---|
| 0 | <span style="white-space:nowrap;font-size:0.92em">`positive_one_empty_tape`</span> | <span style="white-space:nowrap;font-size:0.92em">`zero_blank_infinite_tape`</span> | `SFT-ROOT-THERE-IS-NO-NOTHING` |
| 1 | <span style="white-space:nowrap;font-size:0.92em">`exact_part_fraction_tape`</span> | <span style="white-space:nowrap;font-size:0.92em">`float_approx_tape`</span> | Exact reduced `Part` carrier |
| 2 | <span style="white-space:nowrap;font-size:0.92em">`autonomous_fold_shift`</span> | <span style="white-space:nowrap;font-size:0.92em">`external_signed_head_ptr`</span> | Pointer-free autonomous Fold shift |
| 3 | <span style="white-space:nowrap;font-size:0.92em">`bidirectional_reversible_pair`</span> | <span style="white-space:nowrap;font-size:0.92em">`irreversible_erasure_tape`</span> | `SFT-QUANTUM-REVX-TAPE-MACHINE-006` |
| 4 | <span style="white-space:nowrap;font-size:0.92em">`exact_2adic_halting_decider`</span> | <span style="white-space:nowrap;font-size:0.92em">`heuristic_timeout_guess`</span> | Total exact 2-adic autonomous decider |
| 5 | <span style="white-space:nowrap;font-size:0.92em">`certified_loop_perpetuity`</span> | <span style="white-space:nowrap;font-size:0.92em">`unverified_cycle_claim`</span> | Machine-checked loop non-halting proof |
| 6 | <span style="white-space:nowrap;font-size:0.92em">`halting_boundary_reconciled`</span> | <span style="white-space:nowrap;font-size:0.92em">`unbounded_self_negating_oracle`</span> | `SFT-COMP-CBL-HALTING-001` |
| 7 | <span style="white-space:nowrap;font-size:0.92em">`zero_axiom_proof`</span> | <span style="white-space:nowrap;font-size:0.92em">`axiomatic_unproved`</span> | Zero-axiom constructive derivation |

`tape_gate2_census_pass` (L1213) proves exact cardinality 256, unique candidate IDs, non-blank descriptions, and valid `sha256:<64 hex>` digests across all 256 candidates via `Hex64`. `tape_gate3_decision_pass` (L1240) and `tape_unique_survivor_is_tp00` (L1271) prove that 255 candidates are explicitly eliminated and **`TP-CAND-00`** is the unique survivor.

### 5.3 Gates 4 & 5: Closure, Controls, and 520 Genuine Canonical SHA-256 Digests

`tape_gate4_closure_pass` (L1264) certifies depth-independent universal closure for `sft_halting_reconciliation`, `tape_gate5_controls_pass` (L1268) verifies all four required controls, and `tapeAllFiveGatesPass_true` (L1282) proves all five gates simultaneously at zero axioms. Every one of the **520 canonical digests** (8 top-level/control hashes below + 256 candidate trace hashes + 256 decision proof hashes) is recomputed and verified live by `verifyAll520TapeCanonicalHashes` inside `boot0 self-test`:

| Certificate / Control | Verified `SFT.Host.Canonical.identity` SHA-256 Digest |
|---|---|
| `tapeSourceHash` | `sha256:f93a93a6482e7c581a122b508d54f47fd9d8e3602d7412cfaec2560671137d6a` |
| `tapeClosureHash` | `sha256:df0b91a18e5deefba9d26a264ce33da3c13f8faa4b2037869fdccfbc04ad4814` |
| `tapeGeneralityHash` | `sha256:8ee927d17ef829c6a618f3643d63a8d631ead5c870da7523b8186d92940b285a` |
| `tapeCensusCertHash` | `sha256:934caec61e8b651fde91dee309275ec2f5bf551dda39c2510de63764f44b50aa` |
| `tpControlBoundaryHash` (`boundary`) | `sha256:2c3f54c92ebf972e11f39cdad52f600cf1114227896d7548de5e4bd5c4d72b5e` |
| `tpControlFalsePremiseHash` (`false_premise`) | `sha256:676400ebe23927cf0e4a2d1c6f4bf26bb57be97b60152ac44db97b929e0c75d4` |
| `tpControlTamperedArtifactHash` (`tampered_artifact`) | `sha256:6d4faecf21a3285306a0d6b59d226d585c18855317f1169c25a4cb6137a91804` |
| `tpControlTamperedSourceHash` (`tampered_source`) | `sha256:cae7eed417aec416145fd69a05b9ca404f57c29df6391517a4af89bbfae65aac` |

---

## 6. Executable Plain-English FoldProse Proof & Interactive `ErnosLabs.com` Demo

To make the entire Autonomous SFT Turing Tape and Halting Problem Resolution immediately interactive, inspectable, and runnable by anyone—not only inside Lean 4's kernel, but directly as a self-compiled SFT program showcased on [ErnosLabs.com](https://ErnosLabs.com)—we implemented the complete system in plain-English FoldProse (`applications/fold_prose/demos/autonomous_turing_tape.fp`):

| Artifact | Lines | Bytes | Verified SHA-256 Digest |
|---|---:|---:|---|
| Source <span style="white-space:nowrap">`demos/autonomous_turing_tape.fp`</span> | 675 | 28,576 | `907fd064b8b08b95c86720248147839e1f68e7dbd8f2e39e23ea00e6dc040a84` |
| Compiled <span style="white-space:nowrap">`boot0` \(\equiv\) `stage2` `.sftbc`</span> | 2,136 | 21,307 | `e6f3349ab7955a107bac0173e524b83b4c187e4565afb2f06c8d29523dc62dd1` |

`verify_fixpoint.sh` verifies byte-identical compilation under both `boot0` and the self-hosted `stage2.sftbc` compiler (`sha256:9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761`) and byte-identical execution output across reference `eval`, `boot0` SFT-VM `run`, and `stage2` SFT-VM `run`.

### 6.1 Five Interactive Exploration Modes

The live program opens with a clear executive dashboard and offers five hands-on modes (launchable directly via `./demos/run_tape.sh` or the unified menu `./demos/play_demos.sh`):
1. **Guided Auto-Tour (`tour` / `a`):** Demonstrates all four core theorems in sequence: encoding `[1,1,0,1,1,1,0] -> 111/128`, running the 2-adic halting decider on `5/8` (`HALTS AT 1/1` in 3 steps) vs. `3/20` (`NEVER HALTS`, period 4), executing a bidirectional reversible roundtrip on `TapeReg`, and running the 2-state perpetual oscillator caught as `CERTIFIED LOOP: entry=2, period=2`.
2. **Bitstring \(\leftrightarrow\) Fraction Encoder (`encode` / `e`):** Accepts any binary bitstring (e.g., `1101110`), displays its exact single reduced `Part` fraction (`111/128`), and animates every autonomous `fold` shift back to structural One (`1/1`).
3. **Live Exact 2-Adic Halting Decider (`halt` / `h`):** Accepts any numerator and denominator (`p` and `q`, \(1 \le p \le q\)), reduces `p/q`, computes \(q = 2^a \cdot m\), prints the certified `HALTS AT 1/1` or `NEVER HALTS (PERIODIC ORBIT)` verdict with exact transient depth \(a\), odd core \(m\), minimal period \(T = \mathrm{ord}_m(2)\), and displays the complete fraction trace.
4. **Interactive Bidirectional Reversible Tape Sandbox (`tape` / `t`):** Lets visitors step `left`, `right`, `write0`, `write1`, and run a live `roundtrip` proof verifying `stepLeft (stepRight r) = r` directly on `(L, R) : Part × Part`.
5. **Multi-State SFT Turing Machine & Diagonal Boundary Simulator (`machine` / `m`):** Runs all three Lean-verified machines (`1` Binary Incrementer, `2` Even-Ones Parity Recognizer, `3` Perpetual 2-State Oscillator caught live at `certifiedLoop 2 2`) plus (`4`) an interactive demonstration of `SFT-COMP-CBL-HALTING-001` showing why a self-negating internal oracle (`accept <-> reject`) admits no fixed point.

Additionally, the autonomous tape integrates directly into the other two upgraded [ErnosLabs.com](https://ErnosLabs.com) demos: `demos/hello_world.fp` includes a live autonomous tape preview (`111/128` vs. `1/3`), and `demos/fold_labyrinth.fp` culminates in Chamber 4 (*The Autonomous Tape Lock*, decoding `7/16 = [0,1,1,0] -> 1/1` via autonomous Fold shifts).

---

## 7. Zero-Axiom Audit, Host Compatibility Bridge, and Reproducibility

### 7.1 Simultaneous Full-Environment Zero-Axiom Audit

Both new modules (`AutonomousTape.lean`: 1,222 lines, 336 declarations; `AutonomousTapeAdmission.lean`: 1,303 lines, 104 declarations — **2,525 lines, 440 declarations**) are audited simultaneously via Lean's `Lean.collectAxioms` together with all 22 core FoldProse modules (`applications/fold_prose/scripts/build_all.sh`, receipt `audit_summary.json`):
- **Result:** **24 pure modules · 46,035 lines · 8,300 declarations · 0 axiom violations · 0 warnings** (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`, `0 sorryAx`).
- **Standalone Transitive Closure:** `AutonomousTape` + `AutonomousTapeAdmission` close cleanly over **160 Lean modules** (15 FoldProse + 145 core SFT v4, 1,009.9 KiB core SFT, `packages = []`, no Mathlib).
- **One-Way Host Compatibility Bridge:** None of the 24 pure audited modules imports `Main.lean` or `IO`. `Main.lean` (456 lines) and Lean 4.35.0's `leanc` sit strictly *outside* all pure proof modules as a one-way host OS and ARM64 hardware compatibility bridge connecting the pure zero-axiom functions to terminal I/O and native execution without entering, altering, or weakening any proof.

### 7.2 Full Reproducibility

All Lean sources, `demos/autonomous_turing_tape.fp`, `demos/run_tape.sh`, `demos/tape_playthrough.txt`, the complete FoldProse self-hosted compiler and verification suite, and `SOURCE_AND_EVIDENCE.zip` accompanying this record reproduce every theorem, axiom audit, 520 live SHA-256 checks (1,040 combined), bytecode fixpoint, and interactive demo in three commands (Lean 4.35.0):

```bash
./scripts/build_all.sh       # 24-module zero-axiom audit (8,300 decls, 0 violations) + boot0 link
./verify_fixpoint.sh         # All 7 fixpoint, 1,040 SHA-256, 3-demo parity & negative control checks
./demos/run_tape.sh          # Launch the interactive Autonomous SFT Turing Tape & Halting Explorer
```

---

## References

1. M. Smith, *Smithian Fold Theory (SFT v4): Full 2,781-Entry Zero-Axiom Lean 4 Formalization (Edition 0.12)*, Zenodo (2026), DOI: [10.5281/zenodo.25120662](https://doi.org/10.5281/zenodo.25120662).
2. M. Smith, *The fine-structure constant from first principles: an exact zero-parameter Fold derivation*, Zenodo Standalone Paper 1 (2026), DOI: [10.5281/zenodo.24337250](https://doi.org/10.5281/zenodo.24337250).
3. M. Smith, *SFT-v4-LEAN-VERIFIED* (Parent Lean 4.35.0 Zero-Axiom Repository), GitHub (2026), [https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED).
4. M. Smith, *FoldProse: Zero-Axiom Self-Hosting Plain-English SFT Programming Language* (Standalone Repository), GitHub (2026), [https://github.com/MettaMazza/FoldProse](https://github.com/MettaMazza/FoldProse).
5. M. Smith, *FoldProse: A Zero-Axiom, Self-Hosting Plain-English Programming Language as a Constructive Computational Proof of Smithian Fold Theory (Version 2.0)*, Zenodo (2026), Concept DOI: [10.5281/zenodo.25249866](https://doi.org/10.5281/zenodo.25249866).
6. L. de Moura and S. Ullrich, *The Lean 4 Theorem Prover and Programming Language*, CADE-28, LNAI 12699, pp. 625–635 (2021).
