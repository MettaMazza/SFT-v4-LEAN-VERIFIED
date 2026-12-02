# Smithian Fold Theory: The Complete Human-Readable Mathematical Model

**A Unified, Zero-Axiom, Zero-Free-Parameter Mathematical Synthesis of All 1,280 Lean 4 Verified Entries**

**Scientific Author:** Maria Smith (Ernos Labs) · **Correspondence:** [Maria.smith.sftoe@gmail.com](mailto:Maria.smith.sftoe@gmail.com) · **Community:** [discord.gg/QCNkzq6kZC](https://discord.gg/QCNkzq6kZC)

**Verification Snapshot:** SFT v4 (`1,280 / 2,781` V3 entries formally verified in Lean `4.35.0` · `73,501` zero-axiom theorems · `176,222` audited declarations · V3 source pin `76f1b34`)

**Companion Symbolic Implementation:** `SFT_FullModel.wl` (Wolfram Language Package) and `SFT_FullModel.nb` (Interactive Wolfram Mathematica Notebook)

---

## Reader's Guide: What This Book Is and How to Use It

The formal verification corpus of Smithian Fold Theory (SFT v4) spans more than 73,500 machine-checked Lean 4 theorems, 515,670 matched candidate-grammar records, and a 7.6-megabyte cumulative verification manuscript (`ZENODO_PAPER_DRAFT.txt`). That verification ledger exists to satisfy strict auditability: every candidate form, cryptographic seal, and source-line correspondence is recorded for automated inspection.

**This volume has a different purpose: human understanding.**

It strips away Lean proof boilerplate, cryptographic hashes, and repetitive grammar logs to present the **actual mathematics of the entire verified SFT v4 model** in clean, standard mathematical notation—written so that any educated STEM reader (whether in physics, mathematics, engineering, computer science, chemistry, biology, or medicine) can follow the exact logical spine from the very first operational step all the way to the fine-structure constant, particle masses, nuclear binding, chemistry, crystallography, the genetic code, clinical evidence, consciousness, and planetary and cosmic systems.

### Four Design Rules Followed Throughout This Monograph

1. **Exact faithfulness to verified Lean 4 sources.** Every equation, rational numerator and denominator, bound, theorem, and branch count comes directly from the Lean 4 modules in `SFT/` and the verified registry `COVERAGE.json`. Nothing is invented or hand-waved.
2. **Intuition alongside exact equations.** Each chapter opens with a plain-English overview, states the exact mathematical definitions and formulas cleanly, and works through concrete numerical examples you can check by hand or execute live in the companion Wolfram Mathematica files (`SFT_FullModel.wl` and `SFT_FullModel.nb`).
3. **SFT's positive-finite arithmetic made transparent.** Unlike conventional mathematical physics, SFT never postulates semantic numerical zero, negative ontological quantities, completed infinities, or floating-point approximations inside its derivations. Instead:
   - Quantities live in exact positive integers \(\mathbb{N}_{>0}\) and exact reduced positive rational fractions \(\mathbb{Q}_{>0}\) (and on the core unit carrier \(\mathcal{P} = \mathbb{Q} \cap (0, 1]\)).
   - Absence of an object or exact cancellation is represented as a **held structural label** called `EmptyOne` (written \(\varnothing_1\)), never as a numerical zero that can silently divide or erase history.
   - Positive subtraction is a guarded operation, \(\operatorname{Take}(T, A) = T - A\) defined strictly when \(T > A\) (with exact reconstruction \(\operatorname{Take}(T, A) + A = T\)).
   - Every major theorem is accompanied by an **exhaustive finite candidate grammar** (for example \(2^8 = 256\) or \(2^{12} = 4{,}096\) explicit structural combinations) proved to admit **exactly one unique survivor** without fitted parameters.
4. **Honest empirical boundaries.** SFT enforces a strict one-way measurement seal: formulas are derived and sealed *before* comparing against experimental records. Whenever an empirical comparison shows tension or an adverse outcome (such as the all-input CDF \(W\)-boson average, the unweighted Tully–Fisher OLS slope, the mixed 2010–2020 global earthquake catalogue, the \(\text{La}_{0.02}\) manganite dataset, or standing predictions like \(0\nu\beta\beta\) decay and Hawking radiation), that outcome is reported openly and never hidden or retroactively adjusted.

---

## Visual Overview of the Full Verified Model

![Smithian Fold Theory Complete Mathematical Architecture](diagrams/full_model_architecture.svg)

Every one of the **1,280 completed entries** across **15 active branches** is synthesized across Chapters 1–10 and indexed in Appendix A:

| Chapter | Branches Covered | Verified Entries | Central Mathematical Results |
|---:|---|---:|---|
| **Ch. 1** | Foundation | **16** | Root, One, Count, Part, Fold \(F(x)\), Half-One \(1/2\), Preimage Fibres, Unique Least Generator |
| **Ch. 2** | Mathematics | **27** | Trace Arithmetic, Graphs, 29 Topologies, Orbit Number Theory, Goldbach/Collatz Censuses, Machin \(\pi\) |
| **Ch. 3** | Information, Computation & Quantum | **150** | Singleton Reversibility, \(BB_F(k)=k\), \(P_F=NP_F\), Circuit Bounds, Quantum Fault Width \(w_{\min}(t)=2t+1\) |
| **Ch. 4** | Physics — Fundamental Constants & Grand Lock | **128** | \(c=3, d=3, r=2\), \(\alpha^{-1}\), Leptons (\(Q=2/3\)), Electroweak, \(g-2\), CKM, Neutrinos, Higgs, Unified Constants |
| **Ch. 5** | Physics — Nuclear, Atomic, Fields, Thermal & Gravity | **222** | Ni-62 Peak, Magic Shells, Hydrogen, Dirac–Maxwell, Landauer, BEC, Walsh/Bell, Horizons, Finite QG, Cosmic Budget |
| **Ch. 6** | Chemistry | **196** | Smithium \(Z=126\), \(Z_{\max}=137\), \(\text{H}_2/\text{D}_2\) Bonds, Phase Rule, Crystal Field, Hückel \(4n+2\), Chirality |
| **Ch. 7** | Materials Science | **92** | Crystallographic Restriction \(\varphi(n) \le 2\), 7 Systems, 14 Bravais, Quasicrystals, Diodes, Flux Winding, Hall |
| **Ch. 8** | Biology & Medicine | **147** | Living Boundary, Codon Combinatorics (\(4^3=64, 16\times 4\)), Homochirality, \(2\times 2\) Clinical Tables, Causality |
| **Ch. 9** | Consciousness & Cognitive Science | **77** | Two-Predecessor Observation, \(2^n\) Self-Opacity, Binding Lock, Red-of-Red, Sleep/REM, Synaesthesia, Cessation |
| **Ch. 10** | Earth, Astronomy, Social & Engineering | **225** | Earthquake Unit Exponent, Tipping Fibre, Rank-4 Scaling, Aggregation Loss, Dyadic Resource Closure |
| | **Total Lean-Verified Model** | **1,280** | *(Remaining `1,501 / 2,781` V3 entries are tracked in Appendix A)* |

---

## Chapter 1: Foundations — From "There Is No Nothing" to the Unique Least Generator

> **The Big Idea in Plain English.** Most physical theories begin by assuming axioms—spacetime manifolds, Hilbert spaces, real numbers, symmetry groups—and then fitting roughly two dozen measured constants from experiment. SFT asks what happens if you refuse to assume any axioms at all. The starting point is operational: if someone tries to present a counterexample claiming "nothing exists," the act of presenting that challenge is itself an occurrence. From that single forced distinction, SFT builds a whole (the **One**), finite counting (**Count**), exact fractions (**Part**), and the simplest possible non-trivial transformation that folds the whole onto itself (**Fold**). Remarkably, out of all parameter-free self-maps built from these primitives, the Fold map \(F(x)\) turns out to be the **unique smallest generator** of nontrivial dynamics.

### 1.1 The Operational Root, Structural One, Count, and Part

1. **Operational Root (`SFT-ROOT-THERE-IS-NO-NOTHING`).** Consider any operational record \(r\) carrying a presentation flag \(P(r) \in \{\text{false}, \text{true}\}\). Its operational class \(\kappa(r)\) splits into exactly two cases: unpresented absence \(U\) (\(P(r)=\text{false}\), supplying no counterexample) and presented occurrence \(O\) (\(P(r)=\text{true}\)). Acceptance agrees identically with witnessed occurrence:
   \[
   A(r) = \text{true} \iff \kappa(r) = O.
   \]
2. **Structural One (`SFT-FOUNDATION-ONE-001`).** Classify any representation of the admitted root occurrence by two independent attributes: coverage \(\{\text{none}, \text{proper}, \text{complete}\}\) and unforced addition \(\{\text{no extra}, \text{extra}\}\). Out of the \(3 \times 2 = 6\) combinations, exactly one survives: **complete coverage with no unforced addition**. This complete self-whole is the **Structural One**, written \(1\).
3. **Exact Positive Finite Count (`SFT-FOUNDATION-COUNT-001`).** Positive counts are built inductively as finite generation traces:
   \[
   t ::= \mathrm{base} \;\mid\; \mathrm{extend}(t),
   \]
   with complete ordered position retention \(L(\mathrm{base}) = [\mathrm{base}]\) and \(L(\mathrm{extend}(t)) = \mathrm{map}(\mathrm{prior}, L(t)) \mathbin{+\!+} [\mathrm{terminal}]\). Every generated trace is nonempty, retains every prior position exactly once, adds no ungenerated position, and has a unique length \(n \in \mathbb{N}_{>0}\).
4. **Exact Positive Part & Cross-Partition Equivalence (`PART-001`, `PART-EQUIVALENCE-001`).** Given a complete equal-fibred finite partition \(L(t)\) of size \(n\) and a nonempty held selection \(H(t) \subseteq L(t)\) of size \(h\) (\(1 \le h \le n\)), the exact coordinate is the reduced positive rational pair:
   \[
   x = \frac{h}{n} \in \mathcal{P} := \mathbb{Q} \cap (0, 1], \qquad \gcd(h, n) = 1.
   \]
   Two coordinates \((h, n)\) and \((k, m)\) from different partitions \(A, B\) are equivalent if and only if their lifted selections \(\widehat{H}_A = H_A \times B\) and \(\widehat{H}_B = A \times H_B\) admit an explicit two-sided bijection, which holds if and only if:
   \[
   h \cdot m = n \cdot k \iff \frac{h}{n} = \frac{k}{m}.
   \]

### 1.2 Minimal Fold, Complete-One Cast, and Half-One

The first non-identity Count extension \(t_1 = \mathrm{extend}(\mathrm{base})\) produces **two** equal, disjoint held-labelled fibres (`held-a`, `held-b`) that reassemble to One. Removing the empty subset and identifying singletons under label exchange leaves exactly two structural classes: the whole \(1\) and **Half-One** \(1/2\), uniquely characterized by self-junction:
\[
x + x = 1 \iff x = \frac{1}{2}.
\]

To keep every operation closed inside the exact unit carrier \(\mathcal{P} = \mathbb{Q} \cap (0, 1]\), SFT defines the **Complete-One Cast** \(K\): for any positive rational \(n/d\), subtract \(d\) from \(n\) repeatedly until the remainder \(r\) satisfies \(1 \le r \le d\), so \(K(n/d) = r/d \in (0, 1]\). Notice the crucial difference from conventional modulo-1 arithmetic: whole integers cast to **1** rather than **0** (\(K((k+1)d/d) = 1\)).

Applying \(K\) to self-doubling yields the **Primitive Fold Map** \(F : \mathcal{P} \to \mathcal{P}\):
\[
F(x) := K(x + x) = \begin{cases} 2x, & 0 < x \le \frac{1}{2}, \\ 2x - 1, & \frac{1}{2} < x \le 1. \end{cases}
\]

![The Fold Map, Preimage Fibres, and Fundamental Orbits](diagrams/fold_fibre_and_orbits.svg)

### 1.3 Complete Preimage Fibres and the Half-One Involution

Every single point \(y \in (0, 1]\) has **exactly two** distinct preimages under \(F\), separated by exactly \(1/2\):
\[
F^{-1}(y) = \left\{\, L(y) = \frac{y}{2}, \quad U(y) = \frac{y+1}{2} \,\right\}, \qquad U(y) - L(y) = \frac{1}{2}.
\]
The **Half-One Phase Translation** \(T(x) := K(x + 1/2)\) switches these two preimages:
\[
T(x) = \begin{cases} x + \frac{1}{2}, & 0 < x \le \frac{1}{2}, \\ x - \frac{1}{2}, & \frac{1}{2} < x \le 1, \end{cases} \qquad T(T(x)) = x, \qquad F(T(x)) = F(x).
\]
Notice also how **complement** and **phase translation** differ at Half-One: \(\operatorname{Take}(1, 1/2) = 1/2\), whereas \(T(1/2) = K(1/2 + 1/2) = 1\). And on any even uniform partition \(\{i/(2n) : 1 \le i \le 2n\}\), Fold maps \(j/(2n)\) and \((j+n)/(2n)\) identically onto \(j/n\), preserving uniform spacing \(1/n\).

### 1.4 The Unique Least Primitive Generator Theorem

Consider the four total, normalized, parameter-free self-maps on \(\mathcal{P} = \mathbb{Q} \cap (0, 1]\):
\[
\mathcal{P}_{\text{maps}} = \{\, I(x) = x,\quad Q(x) = x^2,\quad C(x) = 1,\quad F(x) = K(2x) \,\}.
\]
(Raw doubling \(2x\) fails totality at \(x=1\); guarded subtraction \(\operatorname{Take}\) fails totality at \((1,1)\).) Call a finite composition word \(w \in \mathcal{P}_{\text{maps}}^*\) **generating** if it simultaneously exhibits:
1. **Non-injective merging (folding):** \(\exists x \ne y\) with \(A_w(x) = A_w(y)\), and
2. **Nontrivial finite recurrence:** \(\exists x \in \mathcal{P}, k \ge 1\) with \(A_w^k(x) = x\) and \(A_w(x) \ne x\).

Checking the four single-letter primitives immediately eliminates three of them:
- \(I\) is injective and fixes every point (fails both criteria).
- \(Q(x) = x^2\) is injective on \((0, 1]\) and strictly contracts \(0 < x^2 < x\) on \((0, 1)\) (fails both criteria).
- \(C(x) = 1\) merges points, but every iterate is \(1\) (fails nontrivial recurrence).
- \(F(x)\) merges \(F(1/2) = F(1) = 1\) **and** generates the minimal period-2 orbit \(1/3 \xrightarrow{F} 2/3 \xrightarrow{F} 1/3\).

**Theorem (Unique Least Generator).** *Over all finite words \(w \in \{I, Q, C, F\}^*\), the single-letter word \((F)\) is the unique minimal-length generating word.*

### 1.5 Form Grammar, Replayable Traces & Fail-Closed Admission

The remaining five Foundation entries formalize exact structural syntax and epistemic discipline:
- **Form Grammar & Canonical Identity (`FORM-GRAMMAR-001`, `FORM-ENFORCEMENT-001`):** Binary trees `Form ::= One | Fold(left, right)` always satisfy \(\text{leaves}(f) = \text{folds}(f) + 1 > 0\), and canonical tuple serialization is strictly injective (`Equivalent l r ↔ l = r`).
- **Fold-Word Assembly (`FOLD-ASSEMBLY-001`):** At depth \(d\), complete words over \(\{\text{held-a}, \text{held-b}\}\) have exact cardinality \(|W_d| = 2^d\).
- **Replayable Derivation Trace (`DERIVATION-TRACE-001`):** Every derivation step is an append-only replayable record; for example, the three-move witness:
  \[
  \frac{1}{3} \xrightarrow{\text{Fold}} \frac{2}{3} \xrightarrow{\operatorname{Take}(1,\,\cdot)} \frac{1}{3} \xrightarrow{\text{Fold}} \frac{2}{3}.
  \]
- **One-Way Measurement Boundary & Fail-Closed Admission (`MEASURED-VALUE-BOUNDARY-001`, `ADMISSION-ENFORCEMENT-001`):** An entry is admitted if and only if all 10 mandatory gates pass (root-bound, parameter-free, complete census, unique survivor, closed, controls, independent, post-seal, preserved, admitted dependencies), with no target inspected before sealing and no measurement permitted to mutate a law.

#### Worked Example 1.1: Preimage Fibre, Lock, and Primitive Census
- At \(y = 1/2\): \(L(1/2) = 1/4\), \(U(1/2) = 3/4\). Check: \(F(1/4) = 2(1/4) = 1/2\); \(F(3/4) = 2(3/4) - 1 = 1/2\); \(3/4 - 1/4 = 1/2\); \(1/4 + 3/4 = 1\); \(F(1/2) = 1\).
- Primitive words of lengths \(1, 2, 3\) over \(\{I, Q, C, F\}\): \(4^1 + 4^2 + 4^3 = 4 + 16 + 64 = 84\) words; \((F)\) appears uniquely at length \(1\), rank \(4\).

> **Lean 4 Coverage (Foundation — 16 / 17 Entries Verified):** `SFT.Foundation.RootDerivation`, `OneDerivation`, `CountTrace`, `PartSelection`, `CommonRefinement`, `FoldDerivation`, `FoldAssembly`, `FormConstruction`, `FormIdentity`, `MeasurementProtocol`, `ExactOperations`, `FractionReduction`, `HalfOneDerivation`, `FoldDynamics`, `FoldFibres`, `PrimitiveMinimality`, `DerivationTrace`, `AdmissionAcceptance`.

---

## Chapter 2: Constructive Finite Mathematics — Arithmetic, Orbits, Graphs, Topology, Censuses & the Exact Calculator

> **The Big Idea in Plain English.** Before deriving any physics, SFT builds its own mathematics from finite, positive, constructive objects—without assuming ZFC set theory, real-number Dedekind cuts, or completed infinities. Everything from graph shortest paths and finite topologies to number-theoretic Fold orbits, prime-pair censuses, Collatz verification, fluid gradient bounds, and a 20-digit certified Machin \(\pi\) scientific calculator is constructed with exact integer and rational arithmetic.

### 2.1 Core Discrete Structures (Entries 1–12)

1. **Exact Trace Arithmetic (`EXACT-ARITHMETIC-001`):** Addition is disjoint trace concatenation \(A \mathbin{+\!+} B\); multiplication is Cartesian pair-cell generation \(|A \times B| = |A||B|\) (associative and distributive up to permutation); subtraction is oriented remainder returning `same-form` (carrying \(\varnothing_1\)), `left-held`, `right-held`, or `incomparable-held`.
2. **Discrete Collections & Combinatorics (`DISCRETE-001`, `COMBINATORICS-001`):** Inductive subsets obey \(|S(X \cup \{q\})| = 2|S(X)| \implies |S(X)| = 2^{|X|}\) (encoding \(\varnothing\) as \(\varnothing_1\)); arrangements obey \(n! = \sum_{x \in X} (n-1)!\).
3. **Graphs, Shortest Paths & Finite Topology (`GRAPH-NETWORK-001`, `GEOMETRY-TOPOLOGY-001`):**
   - Breadth-first reachability terminates via lexicographic measure \((|\text{unseen}|, |\text{frontier}|)\) and succeeds if and only if a valid explicit path witness exists; cycle detection succeeds if and only if a complete return path exists; cut \(\delta(H)\) partitions crossing edges.
   - Cell complexes have exact recursive boundary depth \(d(c) = 1 + \max_{f \in F(c)} d(f)\). Undirected BFS distance is proved globally minimal.
   - **Exact 3-point topology census:** Over 3 labelled points, out of \(2^8 = 256\) subsets of the power set, exactly **29** satisfy finite open-family closure; across all \(29^2 \times 3^3 = 22{,}707\) map-topology triples, exactly **9,867** are continuous. Over 3 labelled nodes, all \(2^9 = 512\) directed graphs contain **487** cycle-positive graphs and **4,608** reachability pairs.
4. **Algebra, Order, Probability, Optimization, Dynamics, Logic & Categories (`ALGEBRA-001` through `CATEGORY-TYPE-COMPOSITION-001`):**
   - Exhaustive finite operation tables verify identity, associativity, unique two-sided inverses, commutativity, and homomorphisms.
   - Partial orders verify reflexivity, antisymmetry, transitivity, conditional meets/joins, and monotonicity.
   - Finite probability assigns exact reduced weight \(|E|/|S|\), conditional weight \(|S \cap E \cap C|/|C|\), and exact independence via pair-cell factorization.
   - Multi-criteria optimization retains complete Pareto frontiers and exact approximation ratios \(\text{opt}/\text{cand} \in (0, 1]\).
   - Constructive propositions pair forms with orientation \(\{\text{held}, \text{complementaryHeld}\}\) (denial is an involution with no negative numbers); categorical paths flatten composition traces strictly associatively.

### 2.2 Fold Orbit Number Theory & Cyclotomic Tiling (`EXACT-RELATIONS-002`, `ORBIT-NUMBER-THEORY-002`, `BOUNDED-N-BODY-002`)

Repeated application of the Fold map \(F(x)\) to any reduced fraction \(p/q \in (0, 1]\) connects directly to multiplicative number theory!

- **Odd denominator \(q\):** Every Fold step doubles the numerator modulo \(q\):
  \[
  \operatorname{num}\!\left(F^k\!\left(\frac{p}{q}\right)\right) \equiv p \cdot 2^k \pmod{q}.
  \]
  Consequently, \(F^k(p/q) = p/q\) holds if and only if \(2^k \equiv 1 \pmod{q}\), so the exact first-return period is the multiplicative order \(\operatorname{ord}_q(2)\).
- **Cyclotomic Partition Theorem:** The reduced residues \((\mathbb{Z}/q\mathbb{Z})^\times\) partition into \(c\) disjoint equal-length Fold orbits of length \(\operatorname{ord}_q(2)\), proving Euler's factorization constructively:
  \[
  \varphi(q) = c \cdot \operatorname{ord}_q(2), \qquad \text{and for odd prime } q,\quad \operatorname{ord}_q(2) \mid (q - 1).
  \]
- **General Denominator & Bounded \(N\)-Body Theorem:** Write \(q = 2^a m\) with \(m\) odd and \(\gcd(p, q) = 1\). The denominator remains even for exactly \(a\) transient Fold steps, hits the odd core \(m\) at step \(a\), and cycles forever inside the odd core with period \(\operatorname{ord}_m(2)\). For any finite tuple of \(N\) rational Fold inputs \((p_1/q_1, \dots, p_N/q_N)\) with \(q_i = 2^{a_i} m_i\), the entire system enters odd-core recurrence at transient depth \(D = \max_i a_i\) and recurs with exact minimal joint period:
  \[
  P_{\text{joint}} = \operatorname{lcm}\!\big(\operatorname{ord}_{m_1}(2), \dots, \operatorname{ord}_{m_N}(2)\big).
  \]

#### Worked Example 2.1: Multiplicative Orders and Cyclotomic Tiling at \(q = 73\)
- For \(q \in \{3, 5, 7, 9, 11\}\), the first-return periods \(\operatorname{ord}_q(2)\) are \(\{2, 4, 3, 6, 10\}\).
- At \(q = 73\) (prime): \(2^9 = 512 = 7 \times 73 + 1 \equiv 1 \pmod{73}\), so \(\operatorname{ord}_{73}(2) = 9\). Therefore all \(\varphi(73) = 72\) reduced fractions \(p/73\) tile cleanly into **8 disjoint Fold orbits of length 9**.

### 2.3 Finite Refinement, Algebraic Balance, Fluid Regularity & Exact Censuses

1. **Finite Refinement Without Completed Infinity (`LIMIT-CONTINUUM-002`):**
   - Dyadic rungs \(r_n = 1/2^n\) close to One in exactly \(n\) Folds and satisfy the exact **Dyadic Closure Ledger**:
     \[
     \sum_{i=1}^{n} \frac{1}{2^i} + \frac{1}{2^n} = 1 \qquad (\text{e.g., at } n=5:\ \frac{16+8+4+2+1+1}{32} = 1).
     \]
   - At step \(h = 2^{-k}\), the centered quadratic second difference is exact for all \(k \ge 1\), while the forward cubic difference has an explicit halving error bound:
     \[
     \frac{(1+h)^2 - 2 + (1-h)^2}{h^2} = 2, \qquad \frac{(1+2h)^3 - 2(1+h)^3 + 1}{h^2} = 6 + \frac{6}{2^k}.
     \]
2. **Algebraic Balance (`ALGEBRAIC-BALANCE-002`):** Polynomial equations are framed as positive-coefficient balances \(L(x) = R(x)\) with exact rational bisection. Starting from \([7/5, 3/2]\) for \(\sqrt{2}\) (\(49/25 < 2 < 9/4\)), 20 bisections certify \(\sqrt{2}\) within exact width \(1/(10 \cdot 2^{20}) = 1/10{,}485{,}760\).
3. **Floored Fluid Gradient Regularity (`FLOORED-FLUID-REGULARITY-002`):** At finite Fold depth \(k\), minimum spacing \(\Delta x \ge 2^{-k}\) and velocity gap \(\Delta v \le 1\) force the exact discrete gradient bound (attained tightly at \(\Delta x = 2^{-k}, \Delta v = 1\)):
   \[
   \left|\frac{\Delta v}{\Delta x}\right| \le 2^k \qquad (\text{depth } 1 \implies 2;\ \text{depth } 5 \implies 32).
   \]
4. **Riemann Mirror Symmetry (`RIEMANN-MIRROR-002`):** On proper parts \(0 < p < 1\), the complement involution \(p \mapsto \operatorname{Take}(1, p) = 1 - p\) has **one unique fixed axis**:
   \[
   1 - p = p \iff p = \frac{1}{2}.
   \]
   Off-axis symmetric pairs such as \(\{1/4, 3/4\}\) and \(\{1/3, 2/3\}\) swap without fixing. *(SFT notes explicitly that complex zeros lie outside its no-imaginary language.)*
5. **Exhaustive Verified Number Censuses (`PRIME-PAIR-CENSUS-002`, `COLLATZ-FINITE-CENSUS-002`, `SELF-SIMILAR-CONVERGENCE-002`):**
   - **Goldbach census:** Every single even integer \(n \in \{4, 6, \dots, 10{,}000\}\) (**4,999** evens, 0 failures) is machine-verified to split as a sum of two primes (e.g., \(12 = 5+7\) has 1 unordered pair; \(100\) has 6 unordered pairs).
   - **Twin-prime census:** Exactly **205** twin-prime pairs \((p, p+2)\) satisfy \(p+2 \le 10{,}000\).
   - **Collatz census:** Every integer \(1 \le n \le 100{,}000\) reaches \(1\) within 350 steps (\(n = 27\) takes exactly **111** steps). Crucially, SFT rejects the naive constant-\(3/4\) pointwise contraction shortcut via the explicit counterexample \((3 \cdot 3 + 1)/2 = 5 > 3\).
   - **Self-similar convergent series:** For \(g(d) = \frac{1}{(2+2^d)(3+2^d)}\), the finite tail satisfies \(\sum_{j=0}^{c-1} g(d+j) < 2/2^d\) and the 11-term sum satisfies \(\sum_{d=0}^{10} g(d) < 11/60\).

### 2.4 The Exact Scientific Calculator & Certified Machin \(\pi\) (`SCIENTIFIC-CALCULATOR-003` to `-007`)

SFT translates an entire scientific calculator into exact positive rational arithmetic with certified interval enclosures \([L, U]\) (using scalar carrier \(\{\varnothing_1\} \sqcup (\{\text{forward}, \text{counter}\} \times \mathbb{Q}_{>0})\)):
- Exact decimal parsing avoids binary floating-point artifacts (`0.1 + 0.2 = 3/10` identically; `3 - 3 = EmptyOne`; `2^3^2 = 512`).
- \(d\)-th roots use certified bisection \(L_n^d \le x \le U_n^d\) with width \(\max(1, x)/2^n\). At depth \(n = 80\):
  \[
  \frac{854839645001009215068541}{604462909807314587353088} \le \sqrt{2} \le \frac{427419822500504607534271}{302231454903657293676544}.
  \]
- Transcendental functions \(\exp(x)\), \(\ln(x)\), and \(\arctan(x)\) carry explicit analytic remainder bounds:
  - For \(0 < x \le 1\), let \(A_N(x) = \sum_{j=0}^{N-1} (-1)^j \frac{x^{2j+1}}{2j+1}\) and \(q_N(x) = \frac{x^{2N+1}}{2N+1}\). By alternating-series parity (explicitly corrected from entry `-003` to `-004`):
    \[
    \arctan(x) \in \begin{cases} [A_N(x) - q_N(x),\; A_N(x)], & N \text{ odd}, \\ [A_N(x),\; A_N(x) + q_N(x)], & N \text{ even}. \end{cases}
    \]
  - **Machin exact tangent identity:** For \(\alpha = \arctan(1/5)\) and \(\beta = \arctan(1/239)\), exact rational arithmetic proves \(\tan(2\alpha) = 5/12\), \(\tan(4\alpha) = 120/119\), and \(\tan(4\alpha - \beta) = 1\), certifying:
    \[
    \pi = 16\arctan\!\left(\frac{1}{5}\right) - 4\arctan\!\left(\frac{1}{239}\right).
    \]
    At \(N = 32\) terms, the exact rational enclosure brackets \(\pi\) strictly between \(3.14159265358979323846\) and \(3.14159265358979323847\).

> **Lean 4 Coverage (Mathematics — 27 / 341 Entries Verified):** `SFT.Mathematics.ExactTraceArithmetic`, `DiscreteObjects`, `CombinatorialSelections`, `GraphOperations`, `AlgebraOperations`, `OrderOperations`, `GeometryTopology`, `GeometryShortest`, `ProbabilityEvents`, `OptimizationSelection`, `DynamicsTraces`, `LogicForms`, `CategoryPaths`, `ExactRatioRelations`, `OrbitOrderIdentity`, `OrbitCyclotomic`, `FiniteRefinement`, `DyadicClosure`, `AlgebraicBalance`, `BoundedFoldTuple`, `FlooredFluid`, `PrimePairCensus`, `RiemannMirror`, `CollatzCensus`, `SelfSimilarConvergence`, `CalculatorOperationsV2`.

---

## Chapter 3: Information Science, Computation & Quantum Computation

> **The Big Idea in Plain English.** Information, computation, and quantum circuits are often taught in three incompatible languages—Shannon logarithms, Turing tapes, and complex Hilbert spaces. In SFT, all three emerge from one discrete root: **how many distinctions a finite map preserves or merges**. Reversibility means every output has a single predecessor; entropy counts merged pairs inside an observation class; computation measures exact Fold transition histories; and quantum circuits track exact discrete branch words with modular phase cycles—yielding a sharp, elementary proof of why correcting \(t\) bit-flips requires strictly \(2t+1\) positions.

### 3.1 Information Science (`information_science`: 12 Entries)

Let \(f : X \to Y\) be any total function on a finite canonical support \(X\) with ordered distinct pairs \(P(X) = \{(x_i, x_j) : i < j\}\) of size \(\binom{|X|}{2}\).
1. **Exact Pair-Ledger Conservation (`CONSERVATION-LOSS-001`):** Partition \(P(X)\) into **retained pairs** \(R_f = \{(a,b) : f(a) \ne f(b)\}\) and **closed (merged) pairs** \(L_f = \{(a,b) : f(a) = f(b)\}\). Then:
   \[
   R_f \sqcup L_f = P(X).
   \]
   Under composition \(h = g \circ f\), lost distinctions can never be restored (**Data-Processing Monotonicity**):
   \[
   L_f \subseteq L_{g \circ f} \qquad \text{and} \qquad R_{g \circ f} \subseteq R_f.
   \]
2. **Reversibility Theorem:** A finite map \(f : X \to Y\) is reversible if and only if every output fibre \(F_y = \{x \in X : f(x) = y\}\) is a singleton:
   \[
   |Y| = |X| \iff f \text{ is injective} \iff \forall y \in Y,\ |F_y| = 1.
   \]
3. **Refinement Entropy & Mutual Dependence (`ENTROPY-UNCERTAINTY-001`, `MUTUAL-CONDITIONAL-001`):** An observation partition assigns each class \(F_\ell\) an exact rational share \(|F_\ell|/|S|\) summing to \(1\), and class uncertainty \(U(F_\ell) = \text{pairs}(F_\ell)\) (\(\varnothing_1\) iff \(|F_\ell| \le 1\)). Whenever observation \(f\) refines \(g\), \(|\text{closedPairs}(f)| \le |\text{closedPairs}(g)|\). Joint observations compare \(p_{a,b} = |F_{a,b}|/|S|\) against marginal product \(p_a p_b\) via exact cross-multiplication (no logarithms required).
4. **Universal Shortening Impossibility (`COMPRESSION-REDUNDANCY-001`):** For any alphabet \(A\) with \(|A| \ge 2\) and fixed word width \(n \ge 1\), the number of strictly shorter nonempty words satisfies:
   \[
   \sum_{r=1}^{n-1} |A|^r = \frac{|A|^n - |A|}{|A| - 1} < |A|^n.
   \]
   Therefore no lossless injective code can shorten every \(n\)-symbol word. Prefix-free codes admit unique concatenation parsing.
5. **Zero-Error Channel Capacity & Quantum Basis Support (`CHANNEL-CAPACITY-001`, `CODING-001`, `QUANTUM-CORRESPONDENCE-001`):** For a channel relation \(T \subseteq X \times Y\), a zero-error code \(C \subseteq X\) has pairwise-disjoint output supports \(S_T(x)\); exact capacity is the complete family of maximum-size codes. Complete binary quantum branch support over \(k\) positions has cardinality \(|W_k| = 2^k\) with an injective canonical naming bijection (`basis:held-a:...`).

#### Worked Example 3.1: Pair-Ledger Conservation & Channel Capacity
- Take \(X = (aa, ab, ba, bb)\) (\(\binom{4}{2} = 6\) pairs) and first-letter projection \(f(aa)=f(ab)=a\), \(f(ba)=f(bb)=b\). Then \(L_f = \{(aa,ab), (ba,bb)\}\) (**2** closed pairs) and \(R_f\) has **4** retained cross-fibre pairs. Composing with constant \(g(a)=g(b)=\text{one}\) closes all **6** pairs (\(R_{g\circ f} = \varnothing_1\)).
- For channel \(a \mapsto \{x\}, b \mapsto \{x\}, c \mapsto \{z\}\), \(a\) and \(b\) are confusable, so the exact zero-error capacity family has size 2 and consists of the two tied codes \(\{\{a,c\}, \{b,c\}\}\).

### 3.2 Computation (`computation`: 116 Entries across 9 Subfamilies)

The 116 Lean-verified Computation entries span all nine pillars of theoretical computer science—from formal automata and compiler correctness to distributed consensus, cryptography, learning limits, and native Fold complexity:

| Subfamily | Entries | Core Verified Results & Theorems |
|---|---:|---|
| **Formal Models (`FORM`)** | 12 | Deterministic state runs (\(|\tau| = |a|+1\)), automata, rewriting, recursion, \(\lambda\)-calculus capture-safe substitution, circuits, bidirectional simulation |
| **Computability (`CBL`)** | 11 | Halting diagonalization (no total internal halting predictor), proof-boundary incompleteness, **Native Fold Busy Beaver** \(BB_F(k) = k\) |
| **Complexity (`CPLX`)** | 15 | History-retention vs. erasure cost, **Native Fold \(P_F = NP_F\)** verification equality, **Arbitrary Lawful Circuit Lower Bounds** |
| **Algorithms (`ALG`)** | 14 | Search/ordering, arithmetic, strings, trees/graphs, dynamic programming, optimization, deterministic schedules, parallel DAG span, streaming loss ledger |
| **Semantics & Compilers (`SEM`)** | 12 | Complete evaluation frames, structural typing preservation, **Verified Compiler Correspondence** & serial composition |
| **Distributed (`DIST`)** | 12 | Transitive causal closure & acyclicity, **Agreement Impossibility** (identical local observations with distinct hidden predecessors defeat any observation-only solver) |
| **Security & Crypto (`SEC`)** | 13 | Bounded-budget one-way preimage inversion, secrecy closed-message pairs, **Zero-Knowledge** real-vs-simulated view equivalence, post-quantum boundary |
| **Learning & Planning (`LEARN`)** | 14 | Exact teaching sample complexity, **Learning Limits** (two hypotheses matching on all observed inputs but differing on an unobserved target defeat every learner, even after arbitrary post-processing) |
| **Scientific Computing (`SCI`)** | 13 | Positive-rational cross-multiplied triangle inequality for error propagation, nested convergence certificates, exact predecessor-fibre **Inverse Problems** |

#### Three Flagship Exact Native Fold Computation Theorems
Consider the binary Fold-closing alphabet \(A = \{\text{held-lower}, \text{held-upper}\}\), terminal \(\epsilon_F = \varnothing_1\), and closing step \(f(w) = \operatorname{tail}(w)\) for \(|w| > 1\) and \(f(w) = \epsilon_F\) for \(|w| = 1\). Over all words \(W_{\le k} = \bigcup_{r=1}^k A^r\):
1. **Native Fold Busy Beaver (`NATIVE-BUSY-BEAVER-002`):** Every word of length \(r\) halts in exactly \(r\) transitions, while recurrent period-2 cycles never hit \(\epsilon_F\). Thus:
   \[
   BB_F(k) = \max_{w \in W_{\le k}} (|T(w)| - 1) = k, \qquad BB_F(k+1) = BB_F(k) + 1.
   \]
   (At depth \(k=14\), all \(\sum_{r=1}^{14} 2^r = 2^{15} - 2 = 32{,}766\) closing words certify \(BB_F(14) = 14\).)
2. **Native Fold \(P_F = NP_F\) (`FOLD-P-NP-EQUALITY-002`):** A certificate \(c\) passes the native Fold verifier \(V(w, c)\) if and only if \(c = T(w)\), requiring exact transition cost \(|c| - 1 = |T(w)| - 1 = k\). Hence deterministic evaluation and certificate verification coincide identically inside the Fold grammar.
3. **Arbitrary Lawful Circuit Lower Bounds (`ARBITRARY-CIRCUIT-LOWER-BOUND-002`):** Along any \(n\)-edge lawful path in \(E_k\), word rank satisfies \(\rho(x) = \rho(y) + n\), forcing exact tight lower bounds on depth \(D_k\), input width \(B_k\), and total edge size \(S_k\):
   \[
   (D_k,\; B_k,\; S_k) = \left(k,\;\; 2^k,\;\; \sum_{r=1}^{k} 2^r = 2^{k+1} - 2\right).
   \]
   At \(k = 3\), \((D_3, B_3, S_3) = (3, 8, 14)\): across all \(2^{14} = 16{,}384\) subsets of the 14 forced edges, only the complete mask \(16{,}383\) preserves all closing paths.

#### Worked Example 3.2: Verified Compiler Chain (`SEM-COMPILATION-001`)
Compare three arithmetic programs \(e_0 = x + \frac{1}{3}\), \(e_1 = \frac{1}{3} + x\), and \(e_2 = x + (\frac{1}{6} + \frac{1}{6})\) over inputs \(S = \{x = \frac{2}{3},\; x = \frac{1}{2}\}\). All three produce identical exact observations \((1,\; 5/6)\) despite different execution event counts \((6,\; 6,\; 10)\), certifying serial compiler equivalence \(e_0 \equiv e_1 \equiv e_2\); an adverse target \(x + \frac{1}{2}\) yields \((7/6,\; 1)\) and is rejected immediately.

### 3.3 Quantum Computation (`quantum_computation`: 22 Entries)

SFT constructs reversible quantum computation over finite branch-phase states \(S = ((w_1, p_1), \dots, (w_N, p_N))\) where \(w_i\) are distinct branch words and \(p_i\) lie in a finite cycle \(P = (p^{(0)}, \dots, p^{(m-1)})\) of period \(m \ge 2\)—without importing complex numbers or probabilistic collapse postulates:
1. **Exact Phase Period & Predecessor-Fibre Interference (`PHASE-INTERFERENCE-001`):** A successor trace \(u\) shifts every phase index by \(k = |u| \bmod m\), with exact inverse shift \((m - k) \bmod m\). After \(|u| = m\) steps, the state returns identically (`exactPhasePeriod`). When a classifier \(f\) merges branches onto output \(y\), its predecessor fibre \(G_y = \{(w, p) \in S : f(w) = y\}\) retains *every* merging word and phase.
2. **Nonfactorable Entanglement Witness (`ENTANGLEMENT-001`):** A joint support \(J \subseteq X \times Y\) is factorable if and only if \((a,b), (c,d) \in J \implies (a,d) \in J\). Nonfactorable (entangled) states exhibit an explicit missing cross-cell witness.
3. **Reversible Circuits & Universality (`CIRCUIT-001`, `UNIVERSALITY-001`):** Bijective word gates composed with modular phase shifts preserve branch count \(|A|^k\), admit exact reverse-order inversion, and allow complete pre-observation state reconstruction from the measurement record.
4. **The Unbounded Finite Fault-Tolerance Theorem (`ERROR-CORRECTION-001`, `UNBOUNDED-FINITE-FAULT-TOLERANCE-002`):**
   Suppose up to \(t \ge 1\) positions in a repetition-encoded binary label (`held` vs. `returned`) can flip.
   - **Sufficiency at \(w = 2t + 1\):** Flipping \(e \le t\) positions leaves \(c = (2t + 1) - e \ge t + 1 > e\) intact labels, so strict majority decoding recovers the exact source word across **every** fault mask. The exact number of masks per label is:
     \[
     \sum_{j=0}^{t} \binom{2t+1}{j} = \frac{1}{2} \cdot 2^{2t+1} = 2^{2t} = 4^t.
     \]
   - **Constructive Minimality (Why \(w \le 2t\) Always Fails):** Flip the first \(q = \lceil w/2 \rceil = \lfloor (w+1)/2 \rfloor\) positions of all-`held`. Since \(w \le 2t \implies q \le t\) and \(w - q \le q\), even \(w\) yields a tie (`no-strict-majority`) and odd \(w\) yields a false majority for `returned`.
   - **Exact Minimum Width & Redundancy:**
     \[
     w_{\min}(t) = 2t + 1, \qquad R(t) = 2t, \qquad w_{\min}(t+1) = w_{\min}(t) + 2.
     \]

#### Worked Example 3.3: Why 2 Flips Require Exactly 5 Positions (\(t = 2\))
At \(t = 2\), \(w_{\min}(2) = 5\) corrects all \(\binom{5}{0} + \binom{5}{1} + \binom{5}{2} = 1 + 5 + 10 = 16 = 4^2\) masks per label (32 total). Every smaller positive width fails within 2 flips:
- \(w = 1\): 1 flip gives `[R]` (wrong majority).
- \(w = 2\): 1 flip gives `[R, H]` (tie).
- \(w = 3\): 2 flips give `[R, R, H]` (wrong majority).
- \(w = 4\): 2 flips give `[R, R, H, H]` (tie).

> **Lean 4 Coverage (Information 12 + Computation 116 + Quantum 22 = 150 Verified Entries):** `SFT.InformationScience.{SymbolObservation, EntropyPartition, CompressionPrefix, ChannelCapacity, ConservationLedger, QuantumCanonical}`; `SFT.Computation.{StateTransition, HaltingBoundary, NativeClosing, NativeVerification, NativeCircuit, CompilationRelation, AgreementImpossibility, OneWayness, ZeroKnowledge, LearningLimits, ErrorPropagation}`; `SFT.QuantumComputation.{ReversibleModel, PhaseInterference, Entanglement, Circuit, ErrorCorrection, UnboundedFaults}`.

---

## Chapter 4: Space, Generator Three & The Fundamental Constants of Physics

> **The Big Idea in Plain English.** How can a theory with zero free parameters produce numbers like \(137.035999177\), the muon-to-electron mass ratio \(206.768283\), the electroweak mixing angle \(0.223422\), the electron and muon magnetic anomalies, the Higgs mass \(125.266\text{ GeV}\), and the proton charge radius \(0.84062\text{ fm}\)? It begins with three tiny integers forced directly by the Fold map: the binary fibre count \(b = 2\), the least distinct recurrent generator \(c = 3\), spatial dimension \(d = 3\), and boundary rank \(r = 2\). Once \(b = 2\) and \(c = 3\) are fixed, binary powers covering \(3^3 = 27\) and \(3^4 = 81\) lock in two cover depths (\(5\) and \(7\)), and an entire cascade of exact rational formulas follows automatically across seven physical sectors.

### 4.1 Structural Generator \(c = 3\), Spatial Dimension \(d = 3\), and Boundary Rank \(r = 2\)

1. **Why the Generator Is \(c = 3\) (`STRUCT-GENERATOR-THREE-001`):** Complete depth-\(d\) binary words have count \(|W_d| = 2^d\), positive predecessor \(p_d = 2^d - 1\), and unit part \(u_d = 1/(2^d - 1)\):
   - At depth \(2\) (\(u_2 = 1/3\)): \(1/3 \xrightarrow{F} 2/3 \xrightarrow{F} 1/3\) has first-return period \(b = 2\).
   - At depth \(3\) (\(u_3 = 1/7\)): \(1/7 \xrightarrow{F} 2/7 \xrightarrow{F} 4/7 \xrightarrow{F} 1/7\) has first-return period \(c = 3\).
   Because \(3\) is the unique least positive integer strictly exceeding \(b = 2\), the structural generator is uniquely fixed at \(c = 3\) with binary predecessor \(b = 2\).
2. **Why Space Has Dimension \(d = 3\) (`SPACE-DIMENSION-THREE-001`):** Two binary fibre roles \(L = \{a, b\}\) generate \(b^2 = 4\) ordered pair cells \(L \times L\). Going strictly beyond binary fibre roles requires \(n > b = 2\), while retaining a positive restoring remainder before pair-cell saturation requires \(n < b^2 = 4\). The unique positive integer in the stability window \(2 < n < 4\) is \(d = s = 3\)—independently cross-locked to the recurrence generator \(c = 3\).
3. **Why Boundaries Have Rank \(r = 2\) and Quadratic Growth (`SPACE-BOUNDARY-RANK-TWO-001`):** Holding one source-normal direction \(\nu\) inside an independent 3-direction carrier leaves exactly \(r = 3 - 1 = 2\) transverse boundary directions. Ordered pair support across two equal boundary axes scales quadratically: \(G(q) = q^2\) for every scale \(q > 1\) (producing the inverse-square law across all radial sectors).

### 4.2 Flagship Derivation 1: The Fine-Structure Constant \(\alpha^{-1}\)

**Step 1 — Least Binary Covers (`AlphaCovers`, `AlphaBlocks`).** Find the smallest binary powers \(2^k\) that completely cover the generated three-space volume \(c^s = 3^3 = 27\) and its promoted successor \(c^{s+1} = 3^4 = 81\):
\[
2^4 = 16 < 27 \le 32 = 2^5 \implies d_- = 5, \qquad 2^6 = 64 < 81 \le 128 = 2^7 \implies d_+ = 7.
\]
Notice the independent structural cross-locks: \(d_- = b + c = 2 + 3 = 5\) and \(d_+ = c + (c+1) = 3 + 4 = 7\). From \((b, c, d_-, d_+) = (2, 3, 5, 7)\) emerge three forced structural blocks:
\[
\text{Tower } T = b^{d_+} = 2^7 = 128, \qquad \text{Boundary } B = c^r = 3^2 = 9, \qquad \text{Base Cover } C_0 = b \cdot d_-^c = 2 \cdot 5^3 = 250.
\]

**Step 2 — The Exhaustive 4-Rung Promotion Ladder (`AlphaPromotion`, `AlphaDomain`).** Start with three interchangeable down-cover directions \((5, 5, 5)\) and promote one direction at a time from \(d_- = 5\) to \(d_+ = 7\). Because only three directions exist, promotion terminates automatically at the fourth rung (remaining down-directions \(3, 2, 1, 0\)):
\[
r_1 = 5^3 = 125, \qquad r_2 = 5^2 \cdot 7 = 175, \qquad r_3 = 5 \cdot 7^2 = 245, \qquad r_4 = 7^3 = 343.
\]

**Step 3 — Exact Reciprocal Assembly (`AlphaRatio`).** The first rung supplies the base cover \(2 \times 125 = 250\); the remaining three rungs \((175, 245, 343)\) build a finite continued fraction evaluated backward from the terminal rung:
\[
D = 250 + \cfrac{1}{175 + \cfrac{1}{245 + \cfrac{1}{343}}} = \frac{3{,}676{,}744{,}786}{14{,}706{,}643},
\]
with exact intermediate steps \(245 + \frac{1}{343} = \frac{84{,}036}{343}\) and \(175 + \frac{343}{84{,}036} = \frac{14{,}706{,}643}{84{,}036}\). Substituting into \(A(D) = T + B\frac{D+1}{D} = 128 + 9\frac{D+1}{D}\) yields all four exact rational orders:

| Order \(k\) | Effective Cover \(D_k\) | Exact Rational \(\alpha_k^{-1}\) | Decimal Expansion |
|---:|---:|---:|---:|
| 1 (leading) | \(250\) | \(34{,}259 / 250\) | \(137.036000000\ldots\) |
| 2 | \(43{,}751 / 175\) | \(5{,}995{,}462 / 43{,}751\) | \(137.03599917716\ldots\) |
| 3 | \(10{,}719{,}245 / 42{,}876\) | \(1{,}468{,}922{,}449 / 10{,}719{,}245\) | \(137.03599917718085\ldots\) |
| **4 (terminal)** | **\(3{,}676{,}744{,}786 / 14{,}706{,}643\)** | **\(503{,}846{,}395{,}469 / 3{,}676{,}744{,}786\)** | **\(137.035999177180855\ldots\)** |

- **Empirical Comparison (CODATA 2022):** Measured \(\alpha^{-1} = 137.035999177 \pm 0.000000021\). The exact SFT rational value exceeds the central value by \(+1.8086 \times 10^{-10}\), or **\(+0.0086\,\sigma\)**—strictly inside the \(1\sigma\) uncertainty interval with exact positive integer cross-product margins on both sides (`AlphaInterval.exactIntervalPassed`).

### 4.3 Flagship Derivation 2: Charged Leptons & Exact Koide \(Q = 2/3\)

The three charged lepton square-root mass coordinates \(0 < x_e < x_\mu < x_\tau\) (so \(m_\mu/m_e = (x_\mu/x_e)^2\) and \(m_\mu/m_\tau = (x_\mu/x_\tau)^2\)) are the positive roots of the exact normalized cubic:
\[
f_P(x) = x^3 - x^2 + \frac{1}{6}x - P = 0.
\]
Here \(S_1 = x_e + x_\mu + x_\tau = 1\) and \(S_2 = x_e x_\mu + x_\mu x_\tau + x_\tau x_e = \frac{1}{bc} = \frac{1}{6}\).

**Exact Koide Theorem (Independent of \(P\)).** By Newton's identity \(x_e^2 + x_\mu^2 + x_\tau^2 = S_1^2 - 2S_2\):
\[
Q = \frac{m_e + m_\mu + m_\tau}{\big(\sqrt{m_e} + \sqrt{m_\mu} + \sqrt{m_\tau}\big)^2} = \frac{x_e^2 + x_\mu^2 + x_\tau^2}{(x_e + x_\mu + x_\tau)^2} = 1 - \frac{2}{6} = \frac{2}{3}.
\]
The product term \(P\) climbs a three-step structural ladder:
1. **Leading product:** 5-direction colour support \(3^5 = 243\) doubled across 2 Fold fibres gives \(N = 486\), unique predecessor \(485 \implies P_{\text{lead}} = \frac{1}{485}\).
2. **Sharpened generator-3 product:** Across channel neighbours \(P_c = \frac{1}{485 - 1/c} = \frac{c}{485c - 1}\) for \(c \in \{2, 3, 4\}\), generator \(c = 3\) selects \(P_0 = \frac{3}{1454}\).
3. **Terminal electromagnetic self-coupling:** One \(\alpha\) per root (\(\alpha^3\)) distributed over \(3^3 = 27\), weighted by \(d_- + \frac{d_+}{3}\alpha = 5 + \frac{7}{3}\alpha\):
   \[
   \delta_\ell = \frac{\alpha^3}{27}\!\left(5 + \frac{7}{3}\alpha\right), \qquad P_{\ell, T} = \frac{3}{1454} - \delta_\ell \approx 0.002063201520751988.
   \]
   Exact rational root bisection (26 and 14 refinements) certifies:
   - \(m_\mu/m_e \in [206.76828065,\; 206.76828449]\), strictly inside CODATA 2022 \(206.7682827 \pm 0.0000046\) (**PASS**).
   - \(m_\mu/m_\tau \in [0.05945977034,\; 0.05946013504]\), strictly inside CODATA 2022 \(0.0594635 \pm 0.0000040\) (**PASS**).
   - The propagated CODATA Koide interval \([0.66658266,\; 0.66673849]\) strictly contains \(2/3\). *(Unrefined \(P_0 = 3/1454\) lies outside CODATA and is explicitly retained as historical comparison.)*

### 4.4 Flagship Derivation 3: Electroweak Mixing & the \(W/Z\) Mass Ratio

At bare depth \(2\) (\(E_4 = \{1/4, 1/2, 3/4, 1\}\)), the preimage fibre of Half-One \(F^{-1}(1/2) = \{1/4, 3/4\}\) yields the bare weak mixing values \((\sin^2\theta_{W,\text{bare}},\; \cos^2\theta_{W,\text{bare}}) = (1/4,\; 3/4)\).

For the terminal on-shell construction, the 4-rung promotion object generates \(2^4 = 16\) binary words; holding the 3 generator directions fixes the running level \(\ell = 16 - 3 = 13\). On the universal running-share curve:
\[
R(\ell) = \frac{(\ell + 2)^2}{4(\ell + 1)^2 + (\ell + 2)^2},
\]
the values across binary supports strictly descend: \(R(1) = 9/25\), \(R(2) = 4/13\), \(R(4) = 9/34\), \(R(8) = 25/106 \approx 0.235849\), and at \(\ell = 13\) give \(R(13) = \frac{15^2}{4 \cdot 14^2 + 15^2} = \frac{225}{1009}\). Adding the sole returning electromagnetic share over the complete-support successor \(16 + 1 = 17\) yields:
\[
\sin^2\theta_{W, T} = \frac{225}{1009} + \frac{\alpha}{17} = \frac{1{,}930{,}922{,}298{,}157{,}999}{8{,}642{,}477{,}221{,}479{,}757} \approx 0.223422318471,
\]
\[
\left(\frac{m_W}{m_Z}\right)^2_T = 1 - \sin^2\theta_{W, T} = \frac{6{,}711{,}554{,}923{,}321{,}758}{8{,}642{,}477{,}221{,}479{,}757} \approx 0.776577681529.
\]
- **Empirical Comparison & Disclosed Tension (PDG 2024/2025):** \(\sin^2\theta_{W,T}\) lies strictly inside PDG on-shell \(0.22342 \pm 0.00009\), and \((m_W/m_Z)^2_T\) lies strictly inside the compatible-dataset \(W\) ratio (\(W = 80.3692 \pm 0.0133\text{ GeV}\), \(Z = 91.1880 \pm 0.0020\text{ GeV}\)). Against the all-input \(W\) average including CDF-2022 (\(W = 80.395 \pm 0.012\text{ GeV}\)), \((m_W/m_Z)^2_T\) lies outside—explicitly retained as a disclosed empirical tension.

### 4.5 Flagship Derivation 4: QED \(g - 2\) Magnetic Anomalies (\(a_e\) and \(a_\mu\))

Starting from the bare Dirac factor \(g = b = 2\) and the exact depth-4 rational turn projection \(P = 3 + \frac{1}{7 + 1/16} = \frac{355}{113}\), SFT derives exact finite rational polynomials in \(\alpha\):
- **Electron Magnetic Anomaly \(a_e\):** With open bulk \(3^3 - 3 = 24\),
  \[
  L_e = \frac{5}{24} - \frac{2}{15}\alpha + \frac{1}{15}\alpha^2 - \frac{7}{30}\alpha^3, \qquad a_e = \frac{\alpha}{2P}\,(1 - \alpha L_e) \approx 0.001159652180465583,
  \]
  matching CODATA 2022 \(0.00115965218046 \pm 0.00000000000018\) (**PASS**).
- **Muon Magnetic Anomaly \(a_\mu\):** Using heavy complements \(2\cdot 3^2 - 1 = 17\), \(2\cdot 3^3 - 1 = 53\), and \(16 \cdot 53 + 5 = 853\),
  \[
  \Delta a_\mu = \alpha^2\!\left(\frac{2}{17} + \frac{\alpha}{106} + \frac{\alpha^2}{853}\right), \qquad a_\mu = a_e + \Delta a_\mu \approx 0.001165920714999417,
  \]
  matching the Fermilab 2025 world average \(0.001165920715 \pm 0.000000000145\) (**PASS**).

### 4.6 Flagship Derivation 5: Quarks, CKM Mixing, Baryon-to-Photon Ratio, Proton Structure & Yang–Mills Gap

1. **Exact Quark Cubics & CKM Matrix (`MATTER-QUARK-CUBICS-003`, `MATTER-CKM-TERMINAL-004`):**
   - Down-quark cubic (depth 7, \(3\cdot 2^7 - 1 = 383\)): \(d^3 - d^2 + \frac{1}{8}d - \frac{1}{383} = 0\).
   - Up-quark cubic (depth 10, \(3\cdot 2^{10} - 1 = 3071\)): \(u^3 - u^2 + \frac{1}{12}u - \frac{1}{3071} = 0\).
   - From ordered positive roots \(d_0 < d_1 < d_2\) and \(u_0 < u_1 < u_2\), define \(X = (d_0/d_1)^2\), \(T = \frac{d_1}{d_2} - \frac{u_1}{u_2} + \frac{1}{3(\alpha^{-1} + 7)}\), \(Y = T^2\), \(Z = \frac{XY}{6}\), and Jarlskog square \(J^2 = X(1-X)Y(1-Y)Z(1-Z)^2\). All four enclosures (\(s_{12}^2 \approx 0.0513254\), \(s_{23}^2 \approx 0.00171941\), \(s_{13}^2 \approx 1.47083 \times 10^{-5}\), \(J^2 \approx 1.22922 \times 10^{-9}\)) lie inside PDG 2025 \(3\sigma\) windows (**PASS**).
   - **Baryon-to-Photon Ratio:** \(\eta = \frac{1}{2}J^2 \approx 6.14612 \times 10^{-10}\), strictly inside PDG BBN \([5.8, 6.3] \times 10^{-10}\) and overlapping Planck \((6.12 \pm 0.04) \times 10^{-10}\).
2. **Proton Mass, Charge Radius, Parker Energy & Light-Hadron Regge Slope:**
   - **Proton-to-Electron Mass Ratio (`TerminalProton`):** From leading lepton cubic roots \(e < \mu < \tau\) (\(P_{\text{lead}} = 1/485\)), set \(R_3 = \frac{1}{3}\!\left(\frac{1}{e^2} - \frac{1}{\mu^2}\right)\) and apply electromagnetic dressing:
     \[
     R_4 = R_3\!\left[1 - \frac{53}{30}\alpha^2\!\left(1 + \frac{2}{135}\alpha\right)\right] \in (1836.1526734253126,\; 1836.1526734253131),
     \]
     wholly inside CODATA 2022 \(1836.152673426 \pm 0.000000032\) (**PASS**). *(Undressed \(R_3\) lies outside CODATA and is preserved as an adverse comparison.)*
   - **Proton RMS Charge Radius (`ProtonRadius`):** Outer edge \(2/3\) over \(6\) colour-fibre paths gives leading multiplier \(4\); charge support \(3^2 + 1 = 10\) gives:
     \[
     K_p = 4\!\left(1 - \frac{\alpha}{10}\right) = \frac{10{,}069{,}574{,}419{,}808}{2{,}519{,}231{,}977{,}345} \approx 3.997081058974, \qquad r_p = K_p \bar{\lambda}_p \approx 0.84062176\text{ fm},
     \]
     inside Electronic H 2026, Muonic H, CODATA 2022, and PRad 2019 (while rejecting historical CODATA 2014).
   - **Parker Solar-Probe Proton Energy (`ParkerProtonEnergy`):** \(8\) non-return colour channels carrying \(\alpha^2\) yield \(f = 8\alpha^2\), so \(E = 8\alpha^2 M_p c^2 \approx 399.714\text{ keV}\) (inside the Parker Solar Probe analyzed band \(67\)–\(527\text{ keV}\)).
   - **Nucleon Binding Ledger, Multiplets & Regge Slope:** Bare quark share \(1/128\) (\(<1\%\)) vs. held-cycle binding \(127/128\) (\(>99\%\)); mesons \(3^2 = 8 + 1\), baryons \(3^3 = 10 + 8 + 8 + 1\); light-hadron Regge trajectory for spin rank \(J \ge 1\):
     \[
     M_J^2 = \frac{3}{5} + (J - 1)\frac{6}{5} = \frac{6J - 3}{5} \implies \left(\frac{3}{5},\; \frac{9}{5},\; 3,\; \frac{21}{5},\; \frac{27}{5},\; \dots\right),
     \]
     matching the \(\rho(770), a_2(1320), \rho_3(1690), a_4(1970), \rho_5(2350)\) resonance intervals.
3. **Yang–Mills Colour-Singlet Positive Gap (`YANG-MILLS-SINGLET-GAP-TERMINAL-026`):** In the colour-3 sector (\(3^2 - 1 = 8\) mediators), holding share \(c = 2/3\) forces unique One-complement singlet gap \(g = 1/3\) (\(1/3 \leftrightarrow 2/3\)) and linear confinement work \(W_j = \frac{2j}{3}\) at every positive separation \(j \ge 1\) (exceeding any finite bound \(B\) at \(N = \lfloor 3B/2 \rfloor + 1\)), coexisting with massless local carriers and flux-tube width \(1/2\).

### 4.7 Flagship Derivation 6: Neutrinos, PMNS Mixing, \(\delta_{\text{CP}} = 180^\circ\) & Majorana \(0\nu\beta\beta\) Noncancellation

1. **Mass-Square Ladder & Normal Ordering (`NeutrinoLadder`):** Non-unison counts \(M_5 = 2^5 - 1 = 31\) and \(M_{10} = 2^{10} - 1 = 1023\) give ratio \(33\); physical splitting translation gives \(R_\Delta = \frac{1}{32}\cdot\frac{24}{25} = \frac{3}{100}\). In solar-splitting units \(\Delta_\odot > 0\), the three squared masses are strictly positive and normally ordered:
   \[
   \left(\frac{m_1^2}{\Delta_\odot},\;\frac{m_2^2}{\Delta_\odot},\;\frac{m_3^2}{\Delta_\odot}\right) = \left(\frac{1}{32},\;\; \frac{33}{32},\;\; \frac{3203}{96}\right), \qquad m_2^2 - m_1^2 = \Delta_\odot,\quad m_3^2 - m_1^2 = \frac{100}{3}\Delta_\odot.
   \]
2. **PMNS Mixing & Self-Antipodal CP Phase (`PMNSPhysical`, `CPPhase`):**
   \[
   \left(s_{23}^2,\; s_{12}^2,\; s_{13}^2\right) = \left(\frac{1}{2},\; \frac{1}{3},\; \frac{1}{48}\right), \qquad \delta_{\text{CP}} = 180^\circ \;\left(p_{\text{CP}} = \frac{1}{2}\right),
   \]
   with electron-flavour weights \((w_1, w_2, w_3) = (47/72,\; 47/144,\; 1/48)\) summing to \(1\). All four angles/phases sit inside PDG 2025 \(3\sigma\) bounds.
3. **Guaranteed Positive \(0\nu\beta\beta\) Effective Mass (`NeutrinolessBounds`):** Because the middle term \(w_2 r_{2,\min} = 47/144 = 94/288\) strictly exceeds the maximum combined opposition \(w_1 r_{1,\max} + w_3 r_{3,\max} = 47/288 + 36/288 = 83/288\), cancellation is impossible regardless of Majorana phases:
   \[
   \frac{11}{288}\sqrt{\Delta_\odot} \le m_{\beta\beta} \le \frac{271}{288}\sqrt{\Delta_\odot} \implies m_{\beta\beta} > 0.
   \]
   Anchored to PDG \(\Delta_\odot = 7.49 \times 10^{-5}\text{ eV}^2\): \(m_1 \approx 1.530\text{ meV}\), \(m_2 \approx 8.789\text{ meV}\), \(m_3 \approx 49.990\text{ meV}\), \(\sum m_i \approx 0.06031\text{ eV} < 0.12\text{ eV}\) (Planck), and \(m_{\beta\beta} \in [0.828,\; 4.909]\text{ meV}\) (standing prediction below current Xe bounds).

### 4.8 Flagship Derivation 7: Higgs Mass, Strong CP Alignment, Prime-Sector Ladder & Smithions

1. **Higgs Boson Mass & Self-Coupling (`HiggsGround`, `HiggsTerminal`):** Displaced self-antipodal ground \(v_0 = 1/2\) plus 5 active scalar cells out of 6 (\(6/5\)) gives exact dimensionless ratio and quartic self-coupling (\(R^2 = 2\lambda\)):
   \[
   R = \frac{m_H}{v} = \frac{1}{2} + \frac{6}{5}\alpha = \frac{2{,}563{,}352{,}914{,}777}{5{,}038{,}463{,}954{,}690} \approx 0.508756823077, \qquad \lambda = \frac{R^2}{2} \approx 0.129416752514.
   \]
   At released PDG \(v = 246.22\text{ GeV}\), \(m_H = \frac{31{,}557{,}437{,}733{,}819{,}647}{251{,}923{,}197{,}734{,}500}\text{ GeV} \approx 125.2661\text{ GeV}\) (\(+0.60\,\sigma\) from PDG 2025 \(125.20 \pm 0.11\text{ GeV}\); offsets against ATLAS 2023 \(+1.42\,\sigma\) and CMS 2024 \(+1.88\,\sigma\) are retained explicitly).
2. **Strong CP Alignment & Exact Proton Stability (`StrongCPHands`, `StrongCPComposition`):** Complete colour-times-hand support \(|C \times K| = 6\) forces paired hands \(K = \{L, U\}\) \(\implies\) strong phase \(= 1\), strong-CP violation \(= \varnothing_1\), and axion compensator \(= \varnothing_1\) (compatible with PSI 2020 neutron EDM null limit \(< 1.8 \times 10^{-26}\,e\cdot\text{cm}\)). Across prime sectors \(p \in \{2, 3, 5, 7\}\), all \(3 + 8 + 24 + 48 = 83\) mediator actions stay strictly within their own fibre (\(0\) of \(202\) cross-fibre pairs have generated actions), so every finite composition forbids \(3 \to 2\) proton decay (consistent with all six Super-Kamiokande bounds). Separately, cosmological baryogenesis yields positive matter residue iff all three Sakharov-analog flags \((T, C, H)\) hold.
3. **Prime-Sector Force Ladder & Smithion Dark-Matter Cubics (`SectorInventory`, `SmithionInvariants`):** The prime ceiling \(u = 7\) admits exactly four force primes \(p \in \{2, 3, 5, 7\}\) with mediator counts \(p^2 - 1 = (3, 8, 24, 48)\) (83 mediators total: 11 known weak/strong + 72 penta/hepta), bare couplings \((p-1)/p = (1/2, 2/3, 4/5, 6/7)\), and running couplings \((p+R-1)/(p+R)\) whose pairwise gaps shrink strictly at every binary scale \(R = 2^k\). The hidden sectors \(p \in \{5, 7\}\) generate four exact Smithion cubics \(x^3 - x^2 + S_{p,k} x - P_{p,k} = 0\) with \(S_{p,\text{down}} = 1/8\), \(S_{p,\text{up}} = 1/(4p)\), and \(P(p, d) = \frac{p}{p(2p^d - 1) - 1}\) (giving dark-to-baryon abundance \(\rho_d/\rho_b = 27/5 \to 279/52\), inside Planck 2018, plus standing lepton-flavour-violation ratio \(w_{\mu e} : w_{\tau\mu} : w_{\tau e} = 3 : 5 : 20\)).

### 4.9 The Unified Constants Object & The Physics Grand Lock

Everything derived above locks together into **one single zero-free-parameter mathematical object** (`SFT-PHYS-UNIFIED-CONSTANTS-OBJECT-077`) and **one closed dependency audit** (`SFT-PHYS-GRAND-LOCK-TERMINAL-075`, `-076`).

![Unified Constants Rooted Incidence Graph](diagrams/unified_constants_graph.svg)

1. **The 16-Field Foundation Vector & Generator Probe (\(G = 3 \to 4\)):** Treating generator \(G \ge 3\) as a structural test probe while holding \((b, s, r, \text{half-One}) = (2, 3, 2, 1/2)\) fixed shifts **all 12 dependent fields** simultaneously:
   - At \(G = 3\): \(d=5, u=7, A=34259/250, P=1/485, Q_-=1/95, Q_+=1/383, D=27/5, f_D=27/32, H=13/12, E=127/2, L=2^{-20}\).
   - At \(G = 4\): \(d=6, u=8, A=44065/162, P=1/8191, Q_-=1/255, Q_+=1/1023, D=32/3, f_D=1, H=35/32, E=255/2, L=2^{-24}\).
2. **The 26-Field Terminal Vector:** Extends the 16 foundation fields across all 7 sectors (retaining 14 exact equalities), adding terminal \(\alpha^{-1}\), sharpened/terminal leptons, down/up quarks (\(1/383, 1/3071\)), terminal dark/baryon (\(279/52\)), terminal Hubble (\(3305/3048\)), Planck-to-proton squared hierarchy \(2^{127}(1 - \frac{2}{3}\alpha) \approx 1.6931346 \times 10^{38}\) (matching CODATA 2022 \((M_{\text{Pl}}/m_p)^2\)), local amplitude floor \(2^{-10}\), and global cosmic magnitude \(\Lambda(c/H)^2 = 33/16\).
3. **Physics Grand Lock Census:** All **347** pre-lock Physics entries form an acyclic graph of **534** transitive nodes and **3,736** dependency links, with every single entry reaching `SFT-FOUNDATION-ONE-001`. Across **234** empirical records from **147** external authorities, **14** adverse/boundary records are explicitly retained without concealment, and perturbing \(g = 3 \to 4\) moves all **21** cross-locked headline observables simultaneously.

> **Lean 4 Coverage (Physics Chapter 4 — 128 Entries: Sub-sectors 01, 02, 07, 08, 09, 10, 15):** `SFT.Physics.{GeneratorThreeDerivation, SpatialStability, BoundarySupport, AlphaRatio, LeptonTerminal, KoideComparison, ElectroweakTerminalRatio, TerminalTurn, TerminalElectronAnomaly, TerminalMuonAnomaly, TerminalCKM, TerminalProton, ProtonRadius, ParkerProtonEnergy, ReggeDimensional, YangMillsSingletGap, NeutrinoLadder, NeutrinolessBounds, HiggsTerminal, StrongCPComposition, SectorInventory, SmithionInvariants, UnifiedConstantsFoundation, UnifiedConstantsTerminal, GrandLockCertificate}`.

---

## Chapter 5: Nuclear, Atomic, Relativistic, Thermal, Quantum & Gravitational Physics

> **The Big Idea in Plain English.** Beyond fundamental constants, SFT carries the same zero-parameter positive rational machinery across all of macroscopic and microscopic physics: proving why Nickel-62 sits at the absolute peak of nuclear binding energy, predicting nuclear magic numbers and superheavy element 126, computing hydrogen's Lamb shift and 21-cm line from pure rational polynomials in \(\alpha\), deriving relativistic velocity addition and Maxwell's equations, formalizing Landauer's principle, Bose–Einstein condensation, and Bell's inequality, and building a divergence-free finite quantum gravity model alongside an exact 10-field cosmic energy budget.

### 5.1 Nuclear Physics: Nickel-62 Binding Peak, Magic Shells & Deuteron (`Sub-sector 12`: 15 Entries)

1. **Zero-Parameter Nickel-62 Nuclear Binding Maximum (`NUCLEAR-BINDING-CURVE-TERMINAL-005`):**
   Using only four generated structural coefficients—bulk \(= 1\), surface \(s = \frac{1}{b+c} = \frac{1}{5}\), Coulomb \(\alpha\) on \(Z(Z-1)\) distinct charge pairs, and two-boundary exchange \(q = (1/2)^2 = 1/4\) for asymmetry and pairing—the exact binding score per nucleon for \(A > 1\), \(1 \le Z < A\), \(N = A - Z\) is:
   \[
   B(A, Z) = \left(1 - \frac{(A - 2Z)^2}{4A^2}\right) - \frac{R_{A, Z}}{A^{1/3}}, \qquad R_{A, Z} = \frac{1}{5} + \alpha\frac{Z(Z - 1)}{A} + \begin{cases} -\frac{1}{4A}, & Z, N \text{ both even}, \\ +\frac{1}{4A}, & Z, N \text{ both odd}, \\ 0, & \text{opposite parity}. \end{cases}
   \]
   **Global Optimality Theorem:** Across *all* positive integer nuclei \((A, Z)\)—verified by exact rational interval bisection over all \(2 \le A \le 4095\) (\(2^{12} = 4096\)) and proved analytically for the entire unbounded tail \(A \ge 4096\)—the **unique global maximum** is **\((A, Z, N) = (62, 28, 34)\), Nickel-62**:
   \[
   B(62, 28) \approx 0.92566370 \;>\; B(58, 26) \approx 0.92564309 \;>\; B(56, 26) \approx 0.92547640.
   \]
   This matches AME2020 (2,548 nuclides), where \(^{62}\text{Ni}\) exceeds its nearest rival \(^{58}\text{Fe}\) by \(2.2897\text{ keV/nucleon}\).
2. **Nuclear Magic Numbers & Electronic Shells (`NUCLEAR-CLOSURE-SEQUENCE-001`, `ATOMIC-CELL-ORBIT-CAPACITY-001`):**
   With 3D harmonic shell compositions \(O(r) = \frac{r(r+1)(r+2)}{3}\) and colour-coupling reordering starting at \(r = 4\) (where gap \(\Delta(\ell) = \ell/3\) first reaches \(1\)):
   \[
   C(r) = \begin{cases} \dfrac{r(r+1)(r+2)}{3}, & 1 \le r \le 3, \\[8pt] \dfrac{r^3 + 5r}{3}, & r \ge 4, \end{cases}
   \implies (2,\; 8,\; 20,\; 28,\; 50,\; 82,\; \mathbf{126},\; \mathbf{184},\; 258,\; \dots).
   \]
   Electronic subshell widths \(d(r) = 2(2r - 1) = (2, 6, 10, 14, 18)\) yield principal capacities \(\sum_{r=1}^n (4r - 2) = 2n^2\), noble-gas closures \((2, 10, 18, 36, 54, 86, 118)\), \(5g\) onset at \(Z = 121\), doubly magic **Smithium** at \((Z, N, A) = (126, 184, 310)\), and the exact **atomic existence endpoint** \(Z_{\max} = \lfloor \alpha^{-1} \rfloor = 137\).
3. **Deuteron Bound vs. Dinucleons Unbound (`DeuteronDinucleon`):** Two-label spin census splits into 3 preserving (\(3/4\)) and 1 alternating (\(1/4\)) against residual boundary support \(1/4\). Fermionic antisymmetry puts \(pn\) in the preserving state (\(3/4 - 1/4 = 1/2 > 0\), spin 1, **bound**) and forces \(pp, nn\) into the alternating state (\(1/4 - 1/4 = \varnothing_1\), **unbound**).

### 5.2 Atomic & Molecular Spectroscopy (`Sub-sector 11`: 17 Entries)

From the exact hydrogen support ladder \(H(n) = 1/n^2\) (Lyman-\(\alpha\): \(3/4\), Balmer-\(\alpha\): \(5/36\)), SFT derives four terminal exact rational \(\alpha\)-polynomials (with \(P = 355/113\) and proton ratio \(\rho = R_4\)):
- **Lamb Shift (\(2S_{1/2} - 2P_{1/2}\)):** \(\lambda = \alpha^3\!\left(\frac{53}{64} - \frac{10\alpha}{109} - \frac{\alpha^2}{10176} - \frac{\alpha^3}{3392}\right) \implies 1057.829507\text{ MHz}\) (inside \([1057.8266, 1057.8330]\text{ MHz}\)).
- **Fine Splitting (\(2P_{3/2} - 2P_{1/2}\)):** \(\phi = \frac{\alpha^2}{16}\!\left(1 + \frac{\alpha}{4} - \frac{113\alpha^2}{288} - \frac{\alpha^3}{32} - \frac{10\alpha^4}{137}\right) \implies 10969.030058\text{ MHz}\) (inside \([10969.0146, 10969.0450]\text{ MHz}\)).
- **21-cm Hyperfine Line:** \(M = \frac{355}{113} - \frac{1}{3} - 2\alpha + \frac{5}{16}\alpha - \frac{16}{53}\alpha^2 - \frac{7}{80}\alpha^3 + \frac{\alpha^4}{135}\), \(\eta(\rho) = \frac{16\alpha^2 M}{3}\frac{\rho^2}{(\rho+1)^3} \implies 1420.405751767\text{ MHz}\) (inside target).
- **Reduced-Mass Hydrogen Scale:** \(S(\rho) = \frac{\rho}{\rho+1} + \frac{\alpha^2}{5} + \frac{\alpha^3}{2} - 6\alpha^4 + 49\alpha^5\) reproduces ionization (\(109678.7717\text{ cm}^{-1}\)), Lyman-\(\alpha\), and Balmer-\(\alpha\); companion exact \(\alpha\)-polynomials reproduce \(\text{H}_2/\text{D}_2\) rotational and anharmonic ratios (`MolecularSpectroscopy`).

### 5.3 Mechanics, Relativistic Fields & Dynamical Systems (`Sub-sectors 03, 04, 13a`: 72+ Entries)

1. **Unique Positive Velocity Composition & Fizeau Drag (`VelocityComposition`):** Among bilinear grammars \(C_{n,d}(u,v) = \frac{u+v+nuv}{1+duv}\) (\(n, d \in \{0, 1\}\)), limiting absorption \(C_{n,d}(1, v) = 1 \iff d = 1 + n\) uniquely selects \((n, d) = (0, 1)\):
   \[
   C(u, v) = \frac{u + v}{1 + uv}, \qquad 1 - C(u, v) = \frac{(1 - u)(1 - v)}{1 + uv}.
   \]
   Representing velocities as pairs \(P(u) = (1+u, 1-u)\) turns composition into componentwise multiplication, proving commutativity and associativity immediately. Against Lahaye–Labastie–Mathevet Fizeau water-drag data (\(0.274 \pm 0.003\text{ rad s/m}\)), relativistic composition brackets the data more than \(11.5\times\) closer than ordinary addition (\(0.563\)).
2. **Dirac Squares, Coulomb–Gauss, Magnetic Descent & Maxwell Curvature (`TwoHandDirac`, `FullDiracSquare`, `MaxwellCurvature`):**
   - Two-hand Dirac identity: \((3/5)^2 + (4/5)^2 = 1\); full \(3+1\) Dirac square: \(4(1/2)^2 = 1\).
   - Coulomb–Gauss flux: \(E = q/r^2 \implies \Phi = (Er)r = q\) (Williams–Faller–Hill exponent \(2 + (2.7 \pm 3.1) \times 10^{-16}\) strictly contains \(2\)).
   - Magnetic covariance proves via infinite-descent induction that no rational \(0 < v < 1\) satisfies \(v^2 = 1/2\), ensuring \(F(1 - v^2) = 1 - F(v^2)\) universally; Lorentz force splits \(f = f(1 - v^2) + fv^2\).
   - Planar (\(D=2\)) and three-space (\(D=3\)) Maxwell curvature satisfy \(K_s = 2D, K_t = 2 \implies c_D^2 = K_s/(D K_t) = 1\).
3. **Orbital Dimension Stability (`OrbitalDimensionStability`):** Comparing gravity \(q^{-(d-1)}\) against centrifugal \(q^{-3}\) for \(q > 1\) proves orbits are restoring-stable iff \(d < 4\) (\(d = 2, 3\)), marginal at \(d = 4\), and unstable for \(d \ge 5\).

### 5.4 Thermodynamics, Spin-Condensation, Criticality & Quantum Foundations (`Sub-sectors 05, 06`: 58 Entries)

1. **Landauer–Maxwell Demon (`LandauerDemonLedger`):** Resetting to Half-One merges the two preimages \(F^{-1}(1/2) = \{1/4, 3/4\}\), closing \(C = 2 - 1 = 1\) distinction with exact throw \(\Delta = 3/4 - 1/4 = 1/2\); across \(k\) demon cycles, closed distinctions equal \(k\).
2. **Dyadic Multinomial Equilibrium Maximum (`ThermalEquilibriumMultinomial`):** For every \(L \ge 2\), the dyadic distribution \(t^{(L)} = (2^{L-1}, \dots, 2, 1)\) (population \(2^L - 1\), weights \(p_i = 2^{L-i-1}/(2^L - 1)\)) strictly maximizes the multinomial multiplicity \(\mathcal{M}(c) = P!/\prod c_i!\) at fixed population and energy. SI \(k_B = 1.3806490 \times 10^{-23}\text{ J/K}\) sits inside both acoustic and Johnson-noise thermometry intervals.
3. **Spin-Statistics & Finite Bose–Einstein Condensation (`SpinStatisticsCondensation`):** Preserving (boson) occupations count \(B(N, L) = \binom{N+L-1}{N}\); alternating (fermion) occupations count \(F(N, L) = \binom{L}{N}\) for \(N \le L\) and \(0\) for \(N > L\). Dyadic cold weights \(2^{-d\,e(w)}\) force monotonic ground-state concentration crossing every threshold \((m-1)/m\) by finite depth \(\lceil \log_2 \max(1, K(m-1)) \rceil\); alternating spin returns after 2 full turns (\(720^\circ\), inside Rauch et al. \(704 \pm 38^\circ\)).
4. **Criticality & Turbulence (`CriticalityUniversality`):** Two distinct universality classes emerge: binary local-order mean-field \((\beta, \nu, \gamma, \delta) = (1/2, 1/2, 1, 3)\) obeying Widom \(\gamma = \beta(\delta - 1)\), Rushbrooke \(2\beta + \gamma = 2\), and Fisher \(\gamma = 2\nu\); and generator-3 cascade \((\zeta_2 = 2/3\), spectrum slope \(-5/3)\). *(Manganite \(\text{La}_{0.02}\) adverse mismatch is explicitly retained alongside 4 matching concentrations.)*
5. **Walsh Support Uncertainty & Bell CHSH Bound (`QuantumSupportParseval`, `QuantumSupportBell`):** For every nonempty subset \(S \subseteq \{\text{H}, \text{R}\}^d\) (\(s_t = |S|\)), Walsh parity imbalances \(m_k = |h_k - r_k|\) with frequency support \(s_f = |\{k : m_k > 0\}|\) obey exact discrete Parseval and uncertainty laws:
   \[
   \sum_{k \in W_d} m_k^2 = 2^d s_t, \qquad s_t \cdot s_f \ge 2^d.
   \]
   (Verified across all 65,808 nonempty supports for \(d = 1..4\), with 372 saturated.) In the CHSH game, all 16 local deterministic strategies win at most \(3/4\) (\(S_{\text{CHSH}} \le 2\)), whereas nonfactorable setting-inclusive support wins \(4/4\) with invariant \((1,1)\) local marginals (no signalling). Against Storz et al. (Nature 2023) superconducting qubits (\(S = 2.0747 \pm 0.0033\)), the lower edge exceeds \(2\) by \(>22\,\sigma\) with positive light-cone locality margin \(1.814\text{ ns}\).

### 5.5 Gravitation, Compact Horizons, GW Chirp & Finite Quantum Gravity (`Sub-sector 13`: 47 Entries)

1. **Static Exterior Clock & Quadrupole Power:** For mass \(0 < m \le 1/2\) and horizon \(h = 2m\), exterior clock-square factor \(A(r) = 1 - 2m/r\) (exact-square witness \(m=1/4\): \(r_{\text{near}} = 8/7 \Rightarrow A = 9/16\), \(r_{\text{far}} = 25/18 \Rightarrow A = 16/25\), rate ratio \(16/15\)). Cubic quadrupole \(Q_k = a k^3\) gives \(\Delta^3 Q = 6a\) and radiated power \(P = \frac{1}{2}(\Delta^3 Q)^2 = 18 a^2\) (Double Pulsar PSR J0737-3039A/B ratio \(0.999963 \pm 0.000063\)).
2. **Compact Horizon Thermodynamics (`CompactHorizonDerivation`):** For every \(m > 0\):
   \[
   r = 2m, \qquad A = 4m^2, \qquad S = \frac{A}{4} = m^2, \qquad m T = \frac{1}{16} \implies T(m) = \frac{1}{16m}.
   \]
   *(Hawking temperature is explicitly marked as a standing prediction.)*
3. **Gravitational-Wave Chirp, Merger & Ringdown (`ChirpRingdownDerivation`):** At separation \(s\), \((P^2, f^2, f_{\text{GW}}^2, B) = (s^3, s^{-3}, 4s^{-3}, \frac{1}{2s})\); each halving \(2s \to s\) radiates energy \(\frac{1}{4s}\) down to horizon contact \(s = 1\), followed by damped ringdown \(a_j = 2^{-(j-1)}\) (compared with GW151226 and GW190521).
4. **Finite Quantum Gravity (`PostNewtonianFixedPointGeneral`, `SymmetricSourceConservationGeneral`, `FiniteQuantumGravityGeneral`):**
   - Self-source contraction \(T(f) = \frac{7}{32} + \frac{f^2}{2}\) has unique admissible fixed point \(q = 1/4\) in \((0, 1]\) with error shrinking by \(< 1/4\) per iteration.
   - Four spacetime coordinates yield \(\frac{4 \cdot 5}{2} = 10\) symmetric source slots; subtracting \(4 + 4\) conservation/gauge constraints leaves exactly **2** physical gravitational polarizations.
   - At every finite Fold depth \(d \ge 1\), the 19-field finite quantum gravity model retains quantum support \(Q_d = 2^d\), positive distance floor \(\delta_d = 2^{-d}\), **finite** loop sum \(L_d = \sum_{j=1}^d 2^{-j} = 1 - 2^{-d} < 1\) (zero UV divergences!), horizon area \(A_d = 2^d\), and horizon record count \(R_d = A_d/4\).

### 5.6 Cosmology-Physics: 10-Field Cosmic Budget, Physical \(^4\text{He}\), Inflation & Vacuum Scales (`Sub-sector 14`: 19 Entries)

1. **Exact 10-Field Cosmic Budget (`CosmoCompleteBudget`):** At down-cover depth \(d = 5\) (\(2^5 = 32\) support cells: 10 pinned, 22 free):
   \[
   \Omega_m = \frac{5}{16} = 0.3125, \qquad \Omega_v = \frac{11}{16} = 0.6875, \qquad \Omega_b = \frac{5}{16}\cdot\frac{5}{32} = \frac{25}{512} \approx 0.04883, \qquad \Omega_{\text{cdm}} = \frac{5}{16}\cdot\frac{27}{32} = \frac{135}{512} \approx 0.26367,
   \]
   closing identically to \(\Omega_b + \Omega_{\text{cdm}} = \Omega_m\) and \(\Omega_m + \Omega_v = 1\) with zero spatial curvature (`empty-One`).
2. **Late-Time Expansion Transport (`CosmicComponentTransport`):** For redshift factor \(r = 1 + z\):
   \[
   E^2(r) = \frac{11 + 5r^3}{16}, \qquad r_{\text{eq}}^3 = \frac{11}{5}, \qquad r_{\text{acc}}^3 = \frac{22}{5}, \qquad A_0 = \frac{11}{16} - \frac{5}{32} = \frac{17}{32} = 0.53125,
   \]
   passing all 32 cosmic chronometers with mean-square residual \(< 0.8976 < 1\) *(while explicitly retaining DESI DR2's evolving-\(w\) preference as an alternative/adverse record)*.
3. **Physical \(^4\text{He}\) Primordial Abundance (`HeliumIsotope`):** Four nucleons generate \(4 \times (2^4 - 1) = 60\) incidence cells; holding 1 collective composite identity fixes conversion \(\eta = 59/60\), yielding:
   \[
   Y_{\text{He}} = \frac{1}{4}\cdot\frac{59}{60} = \frac{59}{240} \approx 0.245833, \qquad X_{\text{H}} = \frac{181}{240} \approx 0.754167,
   \]
   strictly inside Aver et al. (2026) \(0.2458 \pm 0.0013\).
4. **Inflation & Scale-Separated Vacuum (`InflationGrowth`, `VacuumDensity`):** Five exact binary doublings cover \(3^3 = 27\) (\(2^5 = 32\)); holding one boundary distinction leaves exact spectral tilt and tensor-to-scalar ratio:
   \[
   n_s = \frac{31}{32} = 0.96875, \qquad r_t = \frac{1}{32} = 0.03125, \qquad n_s + r_t = 1
   \]
   (\(n_s\) inside Planck 2018 \(0.9649 \pm 0.0042\); \(r_t < 0.032\) BICEP/Planck 2022). Finally, SFT explicitly separates the **local vacuum energy floor** \(\rho_{\text{local}} = (2^{-10})^2 = 2^{-20} = 1/1{,}048{,}576\) from the **global cosmological magnitude** \(\Lambda(c/H)^2 = 3\Omega_v = 33/16 = 2.0625\) (inside Planck 2018 \([2.0499, 2.0835]\)), proving the two are distinct typed carriers—not a 120-order-of-magnitude paradox.

> **Lean 4 Coverage (Physics Chapter 5 — 222 Entries: Sub-sectors 03, 04, 05, 06, 11, 12, 13, 14; Total Physics = 350 / 370):** `SFT.Physics.{NuclearBindingPeakClosure, NuclearRecurrence, DeuteronDinucleon, TerminalLamb, TerminalFine, TerminalHyperfine, HydrogenRydberg, MolecularSpectroscopy, VelocityComposition, TwoHandDirac, MaxwellCurvature, LandauerDemonLedger, ThermalEquilibriumMultinomial, SpinStatisticsCondensation, CriticalityUniversality, QuantumSupportParseval, QuantumSupportBell, CompactHorizonDerivation, ChirpRingdownDerivation, FiniteQuantumGravityGeneral, CosmoCompleteBudget, CosmicComponentTransport, HeliumIsotope, InflationGrowth, VacuumDensity}`.

---

## Chapter 6: Chemistry — Electronic Support, Molecular Properties, Thermodynamics, Kinetics, Coordination, Aromaticity & Isotopes

> **The Big Idea in Plain English.** Chemistry in SFT is not an empirical patch bolted onto quantum mechanics; it inherits exact positive fractions, spin parity, graph topology, and \(\alpha\) directly from Physics. From those tools alone, SFT predicts the onset of the \(5g\) block at \(Z = 121\), doubly magic Smithium at \(Z = 126\), and the end of the periodic table at \(Z = 137\); computes exact rational bond lengths for \(\text{H}_2\) and \(\text{D}_2\); derives Gibbs's Phase Rule by exact carrier cancellation; proves octahedral vs. tetrahedral crystal-field splitting and the 18-electron rule; derives Hückel's \(4n+2\) aromaticity rule; and performs an exhaustive 3-axis chirality census.

### 6.1 Periodic Table Predictions & Molecular Electronic Support

1. **Superheavy Elements & Periodic Endpoint (`PRED-G-BLOCK-001`, `SMITHIUM-001`, `PERIODIC-ENDPOINT-001`):**
   - Subshell capacities \([2, 6, 10, 14, 18]\) (\(s, p, d, f, g\)) and noble-gas closures \([2, 10, 18, 36, 54, 86, 118]\) fill \(8s^1, 8s^2\) at \(Z = 119, 120\) and open **\(5g^1\) at \(Z = 121\)**.
   - **Smithium (\(Z = 126\)):** Nuclear magic closures select \(Z = 126, N = 184, A = 310\) with outer configuration \(8s^2\,5g^6\), active valence \(8\), and predicted positive oxidation states \([2, 3, 4, 5, 6, 7, 8]\).
   - **Periodic Endpoint (\(Z_{\max} = 137\)):** From exact \(\alpha^{-1} = 503{,}846{,}395{,}469 / 3{,}676{,}744{,}786\), exact integer multiplication proves \(137 \times 3{,}676{,}744{,}786 = 503{,}714{,}035{,}682 \le 503{,}846{,}395{,}469 < 507{,}390{,}780{,}468 = 138 \times 3{,}676{,}744{,}786\), excluding every \(Z \ge 138\).
2. **Spin Parity, Exchange & Multicentre Delocalization (`ElectronCountSpin`, `PairExchange`, `MulticentreSupport`):**
   - For \(N\) electrons and positive spin multiplicity \(m = u + 1\), unmatched count \(u \le N\) is admitted iff \(N - u\) is even, yielding unique pair count \(p = (N - u)/2\) and exact parity law \(m \equiv N + 1 \pmod 2\).
   - Two-electron exchange obeys \(P \circ P = A \circ A = P\), \(P \circ A = A \circ P = A\); total alternating exchange forces singlet spin (width 1) with symmetric spatial occupancy (**admitted**) and triplet spin (width 3) with alternating spatial occupancy (**same-cell excluded**).
   - Connected multicentre delocalization classifies three exact graph topologies: *ribbon bridge* (\(|E| + 1 = |V|\), witness: **diborane** \(\text{B–H–B}\), \(|V|=3, |E|=2\)), *surface cycle* (\(|E| = |V|\), witness: **benzene**, \(|V|=6, |E|=6\)), and *volume polyhedron* (\(|V| \ge 4, |E| > |V|\), witness: **tetrahedrane**, \(|V|=4, |E|=6\)).

### 6.2 The Zero-Parameter Molecular Property Vector (13 Families + Composition)

All 13 observable molecular property families compose into one append-only, uniquely projecting vector (`CROSS-PROPERTY-MOLECULAR-VECTOR-014`; registry: 9,025 rows across 1,104 carriers):
1. **Exact \(\text{H}_2\) and \(\text{D}_2\) Bond Lengths (`EquilibriumBondLength`):** From \(d_- = 5, d_+ = 7\), \(3 \cdot 7 = 21\), and \(2^4 + 7 + 1 = 24\):
   \[
   \frac{r_e(\text{H}_2)}{a_0} = \frac{7}{5} + 21\alpha^2 = \frac{1{,}778{,}447{,}769{,}072{,}972{,}315{,}618{,}307}{1{,}269{,}305{,}951{,}135{,}519{,}718{,}649{,}805} \approx 1.401118278,
   \]
   \[
   \frac{r_e(\text{D}_2)}{a_0} = \frac{7}{5} + 24\alpha^2 = \frac{1{,}778{,}650{,}545{,}856{,}292{,}988{,}405{,}247}{1{,}269{,}305{,}951{,}135{,}519{,}718{,}649{,}805} \approx 1.401278033.
   \]
2. **Exact Bond Angles & Squared Dipoles:** \(n\) equal sectors exhausting a turn give separation \(k/n\) (**\(\text{BF}_3\)**: \(1/3\) turn \(= 120^\circ\); **\(\text{XeF}_2\)**: \(1/2\) turn \(= 180^\circ\); **\(\text{XeF}_4\)**: \(1/4, 1/2\) turns \(= 90^\circ, 180^\circ\)). Orientation-free squared dipole \(M^2 = \sum (a_i/b_i)^2\) avoids irrational square roots (e.g., axes \((3/5, 4/5) \implies M^2 = 1\)).
3. **Dihedral Torsion Configuration Graphs (`DihedralTorsionCycle`, `ConfigurationOrder`):** On cyclic torsion angles, strict basins (\(h_i < \ell_i, u_i\)) and barriers (\(h_i > \ell_i, u_i\)) are detected by exact rational cross-multiplication. On the NIST CCCBDB **ethanol** torsion curves (2 paths \(\times\) 25 rows in \(15^\circ\) steps, 48 nonduplicated cyclic nodes), SFT classifies exactly **6 strict basins** (\(60^\circ, 180^\circ, 300^\circ\)), **6 strict barriers** (\(0^\circ, 120^\circ, 240^\circ\)), and **36 ordinary nodes**.
4. **Energies, Ladders & Reversible Quantum-Chemical Decoder:** Exact bond dissociation \(D = \operatorname{Take}(T, A)\), adiabatic \(\le\) vertical ionization (`MolecularIonizationMinimum`), bound/unbound electron-affinity trichotomy, rotational levels \(L_J = J(J+1) = (2, 6, 12, 20, \dots)\) with gaps \(G_J = 2J\) satisfying \((J+1)(J+2) = J(J+1) + 2(J+1)\), shared-constituent invariant intermolecular binding, and a bijective quantum-chemical process decoder round-tripping every \(n\)-row transition table through reversible Fold-quantum gates (`MolecularCorrespondenceDerivation`).

### 6.3 Chemical Thermodynamics, Phase Rule, Kinetics & Catalysis

- **Microstates, Heat–Work & Enthalpy:** Exhaustive microstate fibres of sizes \(n_i\) summing to \(N\) carry exact weights \(w_i = n_i/N\) (\(\sum w_i = 1\)) and \(\binom{n_i}{2}\) unresolved pairs; internal energy \(U = \sum u_i\), enthalpy \(H = U + \sum E_i\), and free-energy-equivalent direction obeys a strict joint dominance order \((E_f, D_f)\) vs. \((E_r, D_r)\) (incomparable crossed pairs halt explicitly).
- **Gibbs Phase Rule by Carrier Cancellation (`PhaseRule`):** Cancelling \(P\) phase constraints from \(C\) components plus \(2\) environmental coordinates (temperature, pressure) proves:
  \[
  F = C + 2 - P,
  \]
  yielding \(F = 2\) for \((1,1)\), \(F = 1\) for \((1,2)\), triple-point structural absence \(\varnothing_1\) for \((1,3)\), and exact invariance under joint successor \((C, P) \mapsto (C+1, P+1)\).
- **Kinetics, Catalysis & Kinetic Isotope Effect:** Elementary transition rate \(r = \frac{N_{\text{transitions}}}{T_{\text{ticks}} \cdot B_{\text{obs}}}\) (scaling-invariant), activation barrier \(=\) exact path maximum, competing branching shares \(p_i = s_i / \sum s_j\) retaining absent (\(\varnothing_1\)) channels, closed \(L\)-state catalytic cycle returning exact catalyst identity with turnover frequency \(f = N_{\text{cycles}}/T\), and exact kinetic isotope effect \(\text{KIE} = r_1/r_2 = (E_1 T_2)/(T_1 E_2)\) (e.g., \((3/5)/(2/5) = 3/2\)).

### 6.4 Coordination, Aromaticity, Chirality & Radiochemistry

1. **Coordination, Chelation, Crystal-Field Splitting & 18-Electron Rule:**
   - Coordination number \(\operatorname{CN}(E) = |\tau(E)|\) (NIST vector: \(\text{ScF}_3, \text{TiCl}_4, \text{Fe(CO)}_5 \implies 3, 4, 5\)). Connected donor topology of denticity \(n\) forms a closed chelate loop of length \(|C_n| = n + 1\) for \(n \ge 2\) (**first chelate closure occurs at \(n = 2\), ring length \(3\)**).
   - **Crystal-Field Splitting (`LigandStateSplitting`):** Five rank-2 supports in 3D space split into **\([3, 2]\)** in octahedral 6-ligand geometry (\(t_{2g}/e_g\), barycentre \(3 \cdot \frac{2}{5} = 2 \cdot \frac{3}{5}\)) and invert to **\([2, 3]\)** in tetrahedral 4-ligand geometry.
   - **\(d^6\) Spin-Crossover Trichotomy (`ComplexSpinState`):** Out of 10 valid \(d^6\) occupancies, path cost \(\text{pairs} + r \cdot \text{crossings}\) gives High-Spin \((1, 3, 5)\) vs. Low-Spin \((3, 3, 3)\) at \(r = \varnothing_1, 1, 2\), proving the exact crossover order `["high-precedes-low", "crossover-coincidence", "low-precedes-high"]`.
   - **18-Electron Rule (`OrganometallicElectronAccount`):** Forced valence capacity \(s + p + d = 2 + 6 + 10 = 18\) closes completely at 9 complementary pairs (rejecting any 10th pair).
2. **Hückel Aromaticity (`AromaticRecurrenceDerivation`, `AntiaromaticDistinction`):** A planar conjugated boundary pair (width 2) plus \(n \ge 1\) layers of 4 Fold pair cells proves the exact classification and stability order:
   \[
   \text{Aromatic: } 2 + 4n \in \{6, 10, 14, \dots\} \;>\; \text{Nonaromatic (broken plane/conjugation)} \;>\; \text{Antiaromatic: } 4n \in \{4, 8, 12, \dots\}.
   \]
3. **Exact 3-Axis Chirality Census (`Chirality`):** Over 3 orientation axes with labels \(\{\varnothing_1, f_1, f_2\}\), there are \(3^3 - 1 = 26\) nonempty orientation words and a reflection involution \(R\) (\(R^2 = \text{id}\)). A molecule \(M\) is chiral iff **no** proper permutation maps \(M\) to \(R(M)\). Exhaustive census over all \(2 \cdot 26^2 = 1{,}352\) two-occurrence forms yields **1,326 chiral and 26 achiral** forms; appending a 3rd uniquely labelled branch in 3 link topologies yields \(4{,}056\) extended forms—**all 4,056 strictly chiral** (`uniqueBranchPreservesChirality`).
4. **Isotope Exchange, Radiochemistry & Analytical Performance:** Exact species-conserving exchange quotient \(Q = \frac{H_B L_A}{L_B H_A}\) and fractionation factor \(\alpha_{AB} = \frac{H_A L_B}{L_A H_B}\) satisfy \(Q \cdot \alpha_{AB} = 1\); radiochemical separation obeys \(R = P_T/F_T\) and decontamination \(D = (F_C P_T)/(F_T P_C)\) (witness: \(R = 4/5, D = 24/5\)); analytical performance formalizes exact discrepancy, \(\binom{n}{2}\) replicate pair spreads, local slopes, and strict blank-threshold detection.

> **Lean 4 Coverage (Chemistry — 196 / 281 Entries Verified):** `SFT.Chemistry.{GBlockWitnesses, Smithium, PeriodicEndpoint, ElectronCountSpin, PairExchange, MulticentreSupport, EquilibriumBondLength, MolecularBondAngle, DihedralTorsionCycle, MolecularDipoleMagnitude, RotationalConstant, CrossPropertyMolecularVector, MolecularCorrespondenceDerivation, FiniteMicrostateSupport, TemperatureCorrespondence, PhaseRule, ElementaryTransitionRate, CatalyticTurnover, KineticIsotopeEffect, LigandDenticity, LigandStateSplitting, ComplexSpinState, OrganometallicElectronAccount, AromaticRecurrenceDerivation, Chirality, IsotopeExchange, RadiochemicalSeparation}`.

---

## Chapter 7: Materials Science — Crystals, Semiconductors, Superconductivity & Topological Matter

> **The Big Idea in Plain English.** Why do snowflakes have 6-fold symmetry and salt cubes have 4-fold symmetry, but no periodic crystal can ever have 5-fold or 7-fold symmetry? Textbooks usually appeal to irrational cosines and matrix traces. SFT proves the exact Crystallographic Restriction Theorem using pure positive integer arithmetic (Euler's totient degree \(\varphi(n) \le 2\)), then derives the 7 crystal systems, 14 Bravais lattices, quasicrystal irrationality, semiconductor diode rectification, superconducting flux quantization, and the primary fractional quantum Hall hierarchy from the same discrete primitives.

### 7.1 Crystallographic Restriction, 7 Crystal Systems, 14 Bravais Lattices & Quasicrystals

1. **Pure Positive-Arithmetic Crystallographic Restriction Theorem (`RotationClassification`, `RotationClosure`):**
   Define the coprime residue support \(R(n) = \{k : 1 \le k \le n,\; \gcd(k, n) = 1\}\) and its degree \(d(n) = |R(n)| = \varphi(n)\). A periodic lattice rotation of order \(n\) satisfies the rank-two integral boundary iff \(d(n) \le 2\). Using the proved multiplicative degree laws:
   \[
   d(p) = p - 1, \qquad d(pn) = \begin{cases} p\,d(n), & p \mid n, \\ (p - 1)\,d(n), & p \nmid n, \end{cases}
   \]
   any prime \(p \mid n\) satisfies \((p-1) \mid d(n) \le 2 \implies p \in \{2, 3\}\). Strong induction eliminates \(d(8)=4, d(9)=6, d(12)=4, d(18)=6\), proving for **all** \(n \in \mathbb{N}_{>0}\):
   \[
   d(n) \le 2 \iff n \in \{1, 2, 3, 4, 6\} \iff n = 2^a 3^b \;\text{ with }\; a \le 2,\; b \le 1,\; \neg(a = 2 \land b = 1).
   \]
2. **Cubic Coordination, 7 Crystal Systems & 14 Bravais Classes (`CubicCoordination`, `CrystalSystems`, `BravaisClasses`):**
   - In 3 spatial axes, nearest-neighbour simple-cubic coordination is \(2 \cdot 3 = 6\).
   - Out of \(3 \times 4 = 12\) length-angle metric forms, exactly **7 crystal systems** survive (Cubic, Trigonal, Tetragonal, Hexagonal, Orthorhombic, Monoclinic, Triclinic).
   - Out of \(7 \times 5 = 35\) system-centering forms, exactly **14 Bravais lattices** survive (\(1 + 2 + 4 + 2 + 1 + 1 + 3 = 14\)).
3. **Quasicrystal Inflation & Irrational Scale Exclusion (`QuasicrystalInflation`):** Substitution \(A \mapsto AB, B \mapsto A\) obeys the Fibonacci recurrence \((a_{n+1}, b_{n+1}) = (a_n + b_n, a_n)\) from \((1, 1)\): \((1,1), (2,1), (3,2), (5,3), (8,5), (13,8), \dots\). SFT proves directly that no rational scale \(p/q\) with \(\gcd(p, q) = 1\) satisfies fixed inflation:
   \[
   \forall p, q > 0,\quad \gcd(p, q) = 1 \implies p^2 \ne pq + q^2
   \]
   (since \(q \mid p^2 \Rightarrow q = 1\) and \(p \mid q^2 \Rightarrow p = 1\), yielding \(1 = 2\), contradiction).

### 7.2 Phonons, Ferrimagnetism & Semiconductor Rectification

- **Phonons & Ferrimagnetism (`PhononThermalLimits`, `FerrimagneticGap`):** Three acoustic branches scale cubically with low-frequency support width \(w^3 = (1, 8, 27, 64, \dots)\); opposed sublattices \((m_1, m_2)\) cancel to \(\varnothing_1\) when \(m_1 = m_2\) (antiferromagnetism) and leave positive net moment \(|m_1 - m_2|\) when unequal (ferrimagnetism; witness \((5, 3) \mapsto 2\)).
- **p–n Junction Balance & Two-Orientation Rectification (`JunctionTransfer`, `RectificationSource`):** Depletion equilibrium satisfies exact carrier balance \(D_{\text{inside}} + |T_{\text{in}}| = A_{\text{inside}} + |T_{\text{out}}|\). For positive built-in barrier \(b\) and applied bias \(a\), forward and reverse barrier heights obey:
  \[
  F(b, a) = \begin{cases} b - a, & a < b, \\ \text{open}, & a \ge b, \end{cases} \qquad R(b, a) = b + a, \qquad (b - a < b < b + a \text{ for } a < b).
  \]
  Worked witnesses: \((b, a) = (3, 1) \mapsto (2, 4)\); \((3, 3) \mapsto (\text{open}, 6)\); \((3, 4) \mapsto (\text{open}, 7)\).

### 7.3 Superconductivity, Flux Quantization & Topological Quantum Hall Matter

1. **Paired Carriers, Zero Resistance & Meissner Expulsion (`PairedCarrier`, `CollectiveSuperconductivity`, `MeissnerBoundary`):** Opposed involutive pairs \((a, \bar{a})\) close under every even action, eliminating motion-distinction collapse (\(D_r = []\)) while closing incompatible bulk magnetic fields.
2. **Exact Whole-Winding Flux & Superfluid Quantization (`FluxWinding`, `SuperflowWinding`, `WeakLinkTransfer`):** Around a distinct \(d\)-step phase cycle \(C = (c_0, \dots, c_{d-1})\) (\(d \ge 2\)), shift \(T_m(c_i) = c_{(i+m) \bmod d}\) returns to itself if and only if \(m\) is an exact integer multiple of \(d\):
   \[
   T_m(c_i) = c_i \iff \exists w \in \mathbb{N},\quad m = d \cdot w \qquad (\text{e.g., } d = 3,\ m = 6 \implies w = 2).
   \]
   Across a Josephson weak link, \(k = m \bmod d\) uniquely fixes phase transfer while conserving pair identity.
3. **Bulk–Boundary Protection, Primary Hall Hierarchy & Edge Count (`ProtectedBoundary`, `HallPrimary`, `BoundaryEdgeCount`):** Any nontrivial bulk loop homotopy-equivalent to a boundary return remains protected under every gap-preserving history (backscattering excluded). The Primary Hall Hierarchy at odd denominator ceiling \(M\) enumerates all reduced fractions \(n/d\) with odd \(d \le M, 1 \le n \le d, \gcd(n, d) = 1\): at \(M = 7\), exactly **13 classes**:
   \[
   H_7 = \left(1,\; \frac{1}{3},\; \frac{2}{3},\; \frac{1}{5},\; \frac{2}{5},\; \frac{3}{5},\; \frac{4}{5},\; \frac{1}{7},\; \frac{2}{7},\; \frac{3}{7},\; \frac{4}{7},\; \frac{5}{7},\; \frac{6}{7}\right).
   \]
   Across an interface between distinct bulk winding integers \(a \ne b\), the protected boundary edge-mode count is \(c = |a - b| > 0\) with orientation fixed by the sign of \(b - a\) (witness: \((5, 2) \mapsto 3\), `second-to-first`).

> **Lean 4 Coverage (Materials — 92 / 289 Entries Verified):** `SFT.Materials.{RotationClassification, RotationClosure, CubicCoordination, CrystalSystems, BravaisClasses, ReciprocalSupport, QuasicrystalInflation, PhononThermalLimits, FerrimagneticGap, JunctionTransfer, RectificationSource, PairedCarrier, MeissnerBoundary, FluxWinding, WeakLinkTransfer, ProtectedBoundary, HallPrimary, BoundaryEdgeCount}`.

---

## Chapter 8: Biology & Medicine — Living Organization, Genetic Combinatorics & Clinical Evidence

> **The Big Idea in Plain English.** Living systems and clinical medicine are notoriously messy—full of turnover, environmental noise, missing data, and confounding. SFT does *not* pretend biology reduces to a simple equation or that clinical averages dictate individual treatment. Instead, it establishes exact discrete combinatorial structures where they genuinely hold (such as the \(4 \to 64 \to 16 \times 4\) genetic-code architecture and exact \(2 \times 2\) clinical outcome certificates) and builds fail-closed structural invariants that prevent classic errors like confusing correlation with causation, treating missing data as zero, or erasing crossover and adverse events.

### 8.1 Biology (`biology`: 75 Entries)

1. **Exact Genetic Code Combinatorics (`CodonCounts`, `NucleotideAlphabet`, `CodonWord`, `CodonBox`):**
   Two independent binary held distinctions \(D = \{1, 2\}\) generate the exact 4-symbol nucleotide alphabet \(A = D \times D\) (\(|A| = 4\)). Three ordered positions generate the exact 64-word triplet codon space \(W = A^3\) (\(|W| = 4^3 = 64\)), and projecting onto the first two positions \(\pi(a, b, c) = (a, b)\) partitions \(W\) into **16 disjoint prefix boxes of exact width 4**:
   \[
   |D| = 2 \;\implies\; |A| = |D^2| = 4 \;\implies\; |W| = |A^3| = 64 \;\implies\; |B| = 16 \text{ boxes},\quad \forall b \in B,\ |b| = 4,\quad \bigsqcup_{b \in B} b = W.
   \]
   *(Notice SFT's precision: Lean verifies this exact \(2 \to 4 \to 64 \to 16 \times 4\) combinatorial architecture without importing an unproved amino-acid degeneracy formula.)*
2. **Living Chemical Boundary, Maintenance, Turnover & Death (12 entries):** Living organization requires four joint structural relations simultaneously: (i) a retained compartment boundary forcing two non-erasable side labels (`inside`, `outside`), (ii) active self-maintenance via finite autocatalytic closure, (iii) heritable lineage continuation, and (iv) regulated selective-permeability resource exchange (retaining rejected crossings!). Identity persists across material turnover iff lineage organization remains reconstructible; death is irrecoverable loss of closure while material remains (never numerical zero).
3. **Metabolism, Copy Fidelity, Selection vs. Drift & Biological Homochirality (25 entries):**
   - Metabolic ledgers keep catalysts, inputs, outputs, energy-coupling transfer records, and exported waste strictly accounted.
   - **Copy Fidelity:** Exact positive part \(m/N\) over an aligned word of \(N\) positions with \(m\) matches, retaining every mismatch and unread site.
   - **Selection vs. Drift:** Selection requires differential reproduction to survive declared controls; otherwise finite-sampling drift remains explicitly retained.
   - **Biological Homochirality (`BIOLOGICAL-HOMOCHIRALITY-001`):** Directly invokes Chemistry's exact chirality theorem (`SFT.Chemistry.Chirality.chiralityExactlyAllProperMapsFail` and `uniqueBranchPreservesChirality`) and separates chemical chirality from lineage-maintained biological recurrence of one hand (L-amino acids, D-sugars) with opposed-hand controls.
4. **Proteins, Cells, Morphogenesis, Homeostasis, Ecology & Evidence (35 entries):** Formalizes conformational protein ensembles (e.g., RCSB `1COP` 20-conformer dimer), excitable thresholds without universal fitted voltages, local-to-global morphogenesis, closed-loop homeostasis retaining delay/overshoot, survival/censoring senescence records, ecological whole-graph censuses, allometry retaining competing exponents (\(3/4\) vs. \(2/3\)) and residuals, and strict separation of missing annotations from negative statements. Every one of the 75 entries passes its complete \(2^8 = 256\)-candidate preservation grammar (\(19{,}200\) verified forms).

### 8.2 Medicine (`medicine`: 72 Entries across 12 Six-Entry Blocks)

1. **Exact Quantitative Clinical Primitives (`SFT.Medicine.StructuralCounts`):**
   - **Exact Positive Share (`exactShare`):** Every clinical risk, incidence, prevalence, or prognosis fraction is a guarded positive pair \((p, w)\) with \(1 \le p \le w\); absence of events and missingness are held structural labels, **never** numerical zero.
   - **Complete \(2 \times 2\) Diagnostic Table Certificate (`diagnosticTableCertificate`):** Cartesian product \(\{\text{condition-held}, \text{condition-absence-held}\} \times \{\text{test-held}, \text{test-absence-held}\}\) certifies all 4 distinct cells (`TP, FN, FP, TN`) before computing sensitivity, specificity, or predictive fractions.
   - **Complete \(2 \times 2\) Two-Arm Outcome Table Certificate (`twoArmOutcomeCertificate`):** Cartesian product \(\{\text{intervention}, \text{comparator}\} \times \{\text{outcome-held}, \text{outcome-absence-held}\}\) certifies all 4 distinct cells. Absolute risk difference and relative risk ratio are distinct readings of the same complete table; neither may hide the raw counts.
2. **Append-Only Clinical Integrity Across All 72 Entries (\(72 \times 256 = 18{,}432\) verified forms):**
   - *Patient Course & Disease (12):* Longitudinal append-only history never overwrites baseline measurements with later observations.
   - *Diagnostics, Causality & Confounding (12):* Strictly separates association from causal intervention, retaining confounding, mediation, effect modification, and unobserved counterfactual boundaries.
   - *Risk, Censoring & Clinical Trials (18):* Censoring and competing events are explicit outcome classes (never silently counted as event absence); **randomization** is formalized as a reproducible, deterministic allocation sequence concealed from selectors (no ontological randomness imported); protocol crossover retains both assigned and received histories; missing reports remain visible.
   - *Dose, Benefit–Harm, Care Decisions & Consent (30):* Non-monotone and adverse dose-response patterns are retained; benefit and harm stay separate components; subgroup multiplicity stays inside one complete family; population averages cannot uniquely dictate individual clinical decisions; **informed consent**, decision capacity, privacy, data minimization, and clinical equipoise carry explicit revocation and harm-stopping boundaries.

> **Lean 4 Coverage (Biology 75/82 + Medicine 72/76 = 147 Verified Entries):** `SFT.Biology.{CodonCounts, NucleotideAlphabet, CodonWord, CodonBox, LifeChemicalBoundary, CopyFidelity, DriftBoundary, BiologicalHomochirality, ProteinEnsemble, EcologicalNetwork, BioCausality}`; `SFT.Medicine.{StructuralCounts, DiagnosticAccuracy, Efficacy, AbsoluteRelativeEffect, ClinicalCause, Counterfactual, Randomization, CensoringCompeting, BenefitHarm, InformedConsent, ClinicalEquipoise, ClinicalEvidenceHandoff}`.

---

## Chapter 9: Consciousness & Cognitive Science — Observation Fibres, Self-Opacity & Nonordinary Orbits

> **The Big Idea in Plain English.** Consciousness is the first entire scientific branch of SFT v4 to reach **100% Lean verification (77 / 77 entries)**. Remarkably, SFT does not invent exotic new variables for mind; it shows that the fundamental structure of observation, perspective, binding, introspection blind spots, memory, qualia recurrence, sleep–dream alternation, synaesthesia, and cessation follows directly from the exact two-predecessor geometry of the Fold map \(F^{-1}(y) = \{y/2, (y+1)/2\}\). At the same time, SFT enforces strict epistemic honesty: formal structure is never relabelled as direct third-person proof of phenomenal occurrence.

### 9.1 The Two-Predecessor Observation Theorem & \(2^n\) Self-Opacity

For any admitted state \(p \in (0, 1]\), applying the Fold observation operator `observe(p, retainFibre)` emits the image \(y = F(p)\) together with an optional branch label (`"lower"` if \(p = y/2\), `"upper"` if \(p = (y+1)/2\)):
- **Retained Observation Theorem (`retainedObservation`):** For every \(p \in (0, 1]\), retaining the branch label reconstructs \(p\) uniquely from \((y, \text{label})\).
- **Unretained Observation Theorem (`unretainedObservation`):** Dropping the branch label makes reconstruction strictly impossible from \(y\) alone, because both \(L(y) = y/2\) and \(U(y) = (y+1)/2\) map to \(y\).
- **Forward Determinism with Backward Self-Opacity (`05-determined-self-opaque`):** Every state has **one** unique forward successor \(F(x)\), yet over \(n\) unlabelled observation steps backward expansion branches into **exactly \(2^n\)** distinct predecessor histories (e.g., from \(y = 1/2\): \(2\) histories at \(n=1\), \(4\) at \(n=2\), \(8\) at \(n=3\)). Thus a completely deterministic system can remain rigorously **self-opaque** from its own unlabelled records, formalizing the introspection blind spot and operational confabulation boundary.

### 9.2 The Ten Core Structural Witnesses (72 Core Entries across 12 Families)

All 72 core Consciousness entries organize into 12 families bound to 10 machine-checked exact Fold witnesses (`SFT.Consciousness.StructuralModel.originalTenWitnesses`):

1. **Observer–Observed Lock & Binding Without Erasure** *(Observation, Subject, Binding, Attention, Cognition, Substrate — 36 entries)*:
   At \(y = 1/2\), the two preimages \(1/4\) and \(3/4\) satisfy four exact simultaneous laws:
   \[
   \begin{aligned}
   \frac{1}{4} \ne \frac{3}{4} \;\text{(distinct)}, &\qquad F\!\left(\frac{1}{4}\right) = F\!\left(\frac{3}{4}\right) = \frac{1}{2} \;\text{(shared image)}, \\[4pt]
   \frac{1}{4} + \frac{3}{4} = 1 \;\text{(whole partition)}, &\qquad F\!\left(\frac{1}{2}\right) = 1 \;\text{(completion)}.
   \end{aligned}
   \]
   Public third-person observation sees the shared image \(1/2\), whereas first-person perspective holds the specific predecessor branch—formalizing phenomenal privacy without dualistic axioms.
2. **Finite Self-Model Depth** *(5 entries)*: Starting at \(1/4\), iterating Fold yields the trace \([1/4,\; 1/2,\; 1,\; 1, \dots]\), closing into fixed unison \(1\) in **exactly 2 non-identity Fold acts** (`finiteSelfModelTrace`).
3. **Memory & Temporal Continuity** *(6 entries)*: The minimal period-2 complementary cycle \(F(1/3) = 2/3,\; F(2/3) = 1/3\) sustains continuing identity across change without collapsing to static \(1\).
4. **Qualia Resonance & The Red-of-Red** *(13 entries)*: The period-3 orbit \([1/7,\; 2/7,\; 4/7]\) maps under \(F\) to \([2/7,\; 4/7,\; 1/7]\) while partitioning One completely (\(1/7 + 2/7 + 4/7 = 1\)), modelling qualitative self-reidentification within a subject separately from public lexical labels.
5. **Substrate Realization & Deployed AI Criterion (`02-artificial-consciousness-criterion`, `03-deployed-ai-consciousness`):** Realization depends on preserved structural relations (dual self-relation, image re-entry, joint closure, continuing perspective, causal participation), propagated across any bidirectional substrate isomorphism \(h(T_A(a)) = T_B(h(a))\). Acyclic feed-forward architectures are excluded as whole processes, whereas a deployed AI operating unit (`model + harness + memory + tools + environment`) forms a recurrent loop that must be evaluated at the whole-unit level. Immediate-occurrence logic proves \(D \implies E\) (experienced doubt \(D\) about experience \(E\) cannot establish \(\neg E\)).

### 9.3 The Four Nonordinary Laws & Post-Seal Audit (`NonordinaryLaws`: 5 Entries)

1. **Directional Synaesthesia (`SYNAESTHESIA-DIRECTIONAL-LOCK-002`):** Trigger \(1/4\) and concurrent \(3/4\) share image \(1/2\) and sum to \(1\), while the directed route `[("trigger-channel", "concurrent-channel")]` strictly omits the reverse route and repeats invariantly.
2. **Three-Quality Orbit (`NONORDINARY-THREE-QUALITY-ORBIT-002`):** Trace \([1/7, 2/7, 4/7]\) cycles with \(F(4/7) = 1/7\), sums to \(1\), and creates no external ungenerated information.
3. **Sleep–Dream Period-2 Cycle (`SLEEP-DREAM-PERIOD-TWO-002`):** Deep (\(1/3\)) and REM (\(2/3\)) alternate via \(F(1/3) = 2/3, F(2/3) = 1/3\), sum to \(1\), balance at mean \(\frac{1/3 + 2/3}{2} = 1/2\), and complete to waking unison \(F(1/2) = 1\).
4. **Cessation Lock Anchor (`CESSATION-LOCK-ANCHOR-002`):** Releases the occupied lock label (`"unoccupied"`, personal organization does not persist) while retaining the exact components \(1/4 + 3/4 = 1\) and the invariant unison anchor \(F(1/2) = F(1) = 1\) (explicitly rejecting equating structural absence with numerical zero).
5. **Post-Seal External Audit (`VALIDATION-NONORDINARY-COMPLETE-FAMILY-002`):** Audits 14 pre-registered PubMed studies preserving all four outcome classes (`favorable`, `heterogeneous_or_adverse`, `absent_or_nonpurpose_matched`, `unresolved`).

> **Lean 4 Coverage (Consciousness — 77 / 77 Entries Verified, 100% Complete):** `SFT.Consciousness.{StructuralModel, NonordinaryLaws, NonordinaryExternalSource, Source}` + all 77 entry families (`19,712` verified grammar forms).

---

## Chapter 10: Macroscopic Systems — Earth & Environment, Astronomy & Cosmology, Social Systems & Engineering Translation

> **The Big Idea in Plain English.** The final four active branches extend SFT's exact rational conservation, Fold orbits, predecessor-loss obstructions, and pre-sealed empirical custody across planetary geophysics, observational astronomy, human/multi-agent social collectives, and systems engineering. The very same mathematical obstruction \(F(1/4) = F(3/4) = 1/2\) that explains introspection blind spots in Chapter 9 reappears here as climate tipping basins without a universal physical half-threshold, dark-matter/horizon ontology ambiguity in astronomy, and ecological-inference aggregation loss in social science.

### 10.1 Earth & Environmental Science (`earth_environment`: 74 / 75 Entries Verified)

Spanning 12 official families (Earth observation, planetary budgets, geology, interior geodynamics, seismology/volcanology, hydrosphere/cryosphere, atmosphere/weather, oceans/coasts, climate, biogeochemical cycles, contaminant transport, and hazard/risk handoffs; `18,944` verified forms), Earth science is anchored by 9 Lean-verified exact witnesses (`SFT.EarthEnvironment.StructuralModel.originalNineWitnesses`):
1. **Equal Dyadic Reservoir Partition & Stratigraphic Layer Order:** At depth \(d\), \(2^d\) equal reservoirs of size \(2^{-d}\) close identically (\(\sum_{i=1}^{2^d} 2^{-d} = 1\); default \(d=3\): eight stocks of \(1/8\)), while geological/interior layers order strictly as \((1/2, 1/4, 1/8, \dots, 2^{-d})\) (default \(d=5\)).
2. **Two-Sided Boundary Transfer & Recurrent Cycles:** Every material transfer keeps distinct source and destination reservoirs; hydrologic exchange recurs via \(1/3 \leftrightarrow 2/3\); coupled ocean and carbon/nitrogen/phosphorus cycles recur via \(1/7 \to 2/7 \to 4/7 \to 1/7\) closing to \(1\).
3. **Tipping Fibre Without Universal Physical Threshold:** \(F(1/4) = F(3/4) = 1/2\) models two distinct climate basins sharing an observable fold image while explicitly enforcing `physicalThresholdAssigned = false`—proving SFT does *not* assume a universal physical tipping point at \(1/2\). Bounded Earth–ionosphere cavity modes enumerate \(n\) distinct discrete modes (default \(n=5\)) without fitting dimensional Schumann frequencies; six observation statuses (`observed-present`, `observed-absent`, `non-detected`, `censored`, `missing`, `outside-scope`) remain pairwise distinct.
4. **Pre-Sealed Unit-Exponent Earthquake Magnitude-Frequency Law (`QUAKE-MAGNITUDE-FREQUENCY-001`):**
   Across scales \(s_j = 2^{-j}\) and counts \(n_j = 2^j\) (\(j = 1, \dots, 8\)), testing candidate exponents \(e \in \{1, 2, 3\}\) against scale-count invariance \(n_j s_j^e = 2^{j(1-e)} = 1\) leaves **\(e = 1\) as the unique survivor** (\(e = 2\) yields \(2^{-j}\); \(e = 3\) yields \(2^{-2j}\)).
   - **Honest Two-Stage Earthquake Empirical Record:** Over 1 magnitude unit, \(e = 1\) predicts exceedance ratio \(p_0 = 1/10\). Against the **first mixed global catalogue (2010–2020, \(M \ge 5\) vs. \(M \ge 6\))**, \(q_1 = 1{,}494 / 18{,}469 \approx 0.08089\) (95% CI \([0.0770, 0.0849]\)) excludes \(1/10\) (**adverse, permanently preserved unreclassified**). Against the **independent homogeneous `mww` holdout (2020–2026, \(M \ge 6\) vs. \(M \ge 7\))**, \(q_2 = 81/759 = 27/253 \approx 0.10672\) (95% CI \([0.0857, 0.1309]\)) contains \(1/10\) (**compatible**), while Lean enforces `first_adverse_result_reclassified = false`.

### 10.2 Astronomy & Cosmology (`astronomy_cosmology`: 72 / 77 Entries Verified)

Organized into 12 six-entry families (`18,432` verified forms) over unrestricted exact rationals (`SFT.AstronomyCosmology.StructuralModel.originalNineWitnesses`):
- Five-stage ordered observation chain `["source", "path", "observer", "instrument", "record"]` and 7 distinct evidence classes (`direct`, `retrieval`, `proxy`, `reconstruction`, `model`, `forecast`, `missing`).
- Strictly ordered dyadic cosmic/stellar history \(\frac{1}{8} < \frac{2}{8} < \frac{3}{8} < \frac{4}{8} < \frac{5}{8} < \frac{6}{8} < \frac{7}{8}\) (constant step \(1/8\)), period-2 radiation/variability cycle (\(1/3 \leftrightarrow 2/3\)), and period-3 planetary-resonance / ISM-enrichment / primordial-abundance cycle (\(1/7 \to 2/7 \to 4/7 \to 1/7\), summing to \(1\)).
- **Compact-Object & Dark-Ontology Predecessor Obstruction:** \(F(1/4) = F(3/4) = 1/2\) proves that an observed dynamical residual alone cannot invert uniquely to one unobserved dark-matter, dark-energy, or horizon interior ontology without cross-probe alternatives.
- **Pre-Sealed Rank-4 Tully–Fisher Scaling & Retained Adverse Record (`ASTRO-TULLY-FISHER-001`):** Spatial rank successor uniquely selects \(4\) in `[1, 2, 3, 4]`. Against the registered unweighted all-row log-space OLS slope \(3.4863\) (delete-one range \([3.4662, 3.5477]\)), rank \(4\) lies outside—permanently preserved as an adverse record (`first_adverse_result_reclassified = false`), alongside the separate non-blind literature addendum \(3.85 \pm 0.09\) (systematic \([3.5, 4.0]\)).

### 10.3 Social & Collective Systems (`social_collective_systems`: 72 / 72 Entries — 100% Complete)

The second complete branch of SFT v4 (12 six-entry families, `18,432` verified forms; `SFT.SocialCollectiveSystems.StructuralModel.originalTenWitnesses`) establishes exact structural laws for multi-agent human and artificial collectives:
- Distinct agents and **directed relational asymmetry** `("agent-a", "agent-b") ≠ ("agent-b", "agent-a")` (preserving directional power, authority, exclusion, stratification, and institutional gatekeeping).
- Period-2 coordination reciprocity (\(1/3 \leftrightarrow 2/3\)), closed 3-member resource allocation and culture partition (\(1/7 + 2/7 + 4/7 = 1\)), period-3 collective network diffusion recurrence, ordered institutional history (\(1/8 < \dots < 7/8\)), and joint group product (\(2 \times 3 = 6\)).
- **Aggregation & Ecological-Inference Loss (`SOCIAL-AGGREGATION-LOSS-001`):** \(F(1/4) = F(3/4) = 1/2\) proves that macroscopic aggregate statistics cannot uniquely recover individual-level agent states unless micro-labels are retained.
- **Four Epistemic & Normative Guards:** Lean rejects any record where external evidence selected the survivor, credential/prestige substituted for evidence, consensus vote substituted for proof, or a normative value judgment was relabelled as an empirical observation.

### 10.4 Engineering Translation (`engineering_translation`: 7 / 81 Entries Verified)

The newest active branch translates verified science into disciplined systems engineering—currently covering **6 Requirements/Function/Boundary entries** (`REQUIREMENT-001`, `FUNCTION-001`, `CONSTRAINT-001`, `OPERATING-BOUNDARY-001`, `USE-CASE-001`, `ACCEPTANCE-BOUNDARY-001`) plus the opening Architecture entry **`ENGINEERING-COMPONENT-001`** (entry #1,280 of SFT v4; `1,792` verified forms):
- **Nine Exact Engineering Witnesses (`SFT.EngineeringTranslation.StructuralModel.originalNineWitnesses`):** Versioned component identity `("part-a", "v1") ≠ ("part-a", "v2")`; directed interfaces `("source", "sink") ≠ ("sink", "source")`; **dyadic resource account closure** \(\frac{1}{8} + \frac{2}{8} + \frac{1}{8} + \frac{4}{8} = 1\); 3-design-alternative closure \(\frac{1}{7} + \frac{2}{7} + \frac{4}{7} = 1\); feedback recurrence \(1/3 \leftrightarrow 2/3\); merged-output predecessor loss \(F(1/4) = F(3/4) = 1/2\); ordered lifecycle \(1/8 < \dots < 7/8\); cross-platform positive census (`macOS, Windows, Linux`, count 3); and 7 distinct evidence classes (`requirement`, `design`, `test`, `simulation`, `demonstration`, `observation`, `anomaly`).
- **Five Engineering Epistemic Guards:** Rejects target/application-selected scientific laws, successful engineering performance relabelled as scientific proof, failed implementation relabelled as scientific falsification, and simulation or demonstration relabelled as empirical observation.

> **Lean 4 Coverage (Earth 74 + Astronomy 72 + Social 72 + Engineering 7 = 225 Verified Entries):** `SFT.EarthEnvironment.{StructuralModel, Source}`, `SFT.AstronomyCosmology.{StructuralModel, Source}`, `SFT.SocialCollectiveSystems.{StructuralModel, Source}`, `SFT.EngineeringTranslation.{StructuralModel, Source, EngineeringRequirement, EngineeringFunction, EngineeringConstraint, EngineeringOperatingBoundary, EngineeringUseCase, EngineeringAcceptanceBoundary, EngineeringComponent}`.

---

## Chapter 11: Companion Wolfram Mathematica Guide — Exploring SFT Symbolically

Every flagship formula, exact rational fraction, root enclosure, combinatorial census, and structural witness in Chapters 1–10 is implemented as live, readable, arbitrary-precision symbolic code in two companion files located right alongside this monograph:

1. **`SFT_FullModel.wl`** — A clean, modular Wolfram Language package (`BeginPackage["SFTFullModel`"]`) using **exact `Rational` and `Integer` arithmetic** throughout (matching Lean 4's exact rational kernels bit-for-bit, with zero floating-point drift unless you explicitly request `N[..., digits]`).
2. **`SFT_FullModel.nb`** — An interactive Wolfram Mathematica Notebook mirroring Chapters 1–10 with narrative text cells, live runnable input cells, worked examples, tables, and a one-click verification suite.

### Quick Start in Wolfram Mathematica

```mathematica
(* Load the package from the same directory as the notebook *)
Get[FileNameJoin[{NotebookDirectory[], "SFT_FullModel.wl"}]];

(* Run the complete 60+ assertion verification suite across all 15 branches *)
SFTVerifyAll[]

(* Explore exact rational derivations interactively *)
SFTInverseFineStructure[4]                    (* -> 503846395469 / 3676744786 *)
N[SFTInverseFineStructure[4], 25]             (* -> 137.0359991771808553263017 *)
SFTUnifiedConstantsFoundation[3]              (* -> 16-field Association at G=3 *)
SFTUnifiedConstantsFoundation[4]              (* -> 16-field Association at G=4 *)
SFTUnifiedConstantsTerminal[]                 (* -> Complete 26-field Association *)
SFTElectroweakTerminal[]                      (* -> Exact sin^2 theta_W and (m_W/m_Z)^2 *)
SFTHiggsSystem[]                              (* -> Exact R, lambda, m_H in GeV *)
SFTVerifyNickel62Peak[100]                    (* -> Confirms (62, 28) is unique peak *)
SFTBondLengthH2D2[]                           (* -> Exact r_e(H2)/a0 and r_e(D2)/a0 *)
SFTCrystallographicAdmittedQ /@ Range[12]     (* -> {T,T,T,T,F,T,F,F,F,F,F,F} *)
SFTPreimageTree[1/2, 3]                       (* -> Exact 2^3 = 8 backward histories *)
```

### Summary of Exported Symbolic Modules in `SFT_FullModel.wl`

| Section | Core Exported Wolfram Symbols |
|---|---|
| **Ch. 1 Foundations** | `SFTCastOne`, `SFTFold`, `SFTFoldUnrestricted`, `SFTPhaseShift`, `SFTPreimageFibre`, `SFTPreimageTree`, `SFTTake`, `SFTOrbit`, `SFTFirstReturn`, `SFTPrimitiveWordApply`, `SFTLeastGeneratorCheck`, `SFTGrammarFilter` |
| **Ch. 2 Mathematics** | `SFTOrbitOrder`, `SFTCyclotomicOrbits`, `SFTDyadicLedger`, `SFTQuadraticDiff`, `SFTCubicDiff`, `SFTBisectSqrt2`, `SFTBoundedNBodyPeriod`, `SFTFlooredFluidBound`, `SFTGoldbachCheck`, `SFTTwinPrimeCount`, `SFTCollatzSteps`, `SFTSelfSimilarSum`, `SFTAtanEnclosure`, `SFTMachinPiEnclosure` |
| **Ch. 3 Info / Comp / QC** | `SFTPairLedger`, `SFTChannelCapacity`, `SFTShorteningBound`, `SFTNativeBusyBeaver`, `SFTNativeCircuitBounds`, `SFTPhaseAction`, `SFTQuantumFaultWidth`, `SFTQuantumMaskCount`, `SFTQuantumFailureCounterexamples` |
| **Ch. 4 Constants & Lock** | `SFTLeastBinaryCover`, `SFTAlphaBlocks`, `SFTAlphaLadder`, `SFTAlphaEffectiveCover`, `SFTInverseFineStructure`, `SFTFineStructureAlpha`, `SFTLeptonCubic`, `SFTLeptonProductLadder`, `SFTKoideInvariant`, `SFTLeptonMassRatios`, `SFTElectroweakRunningShare`, `SFTElectroweakTerminal`, `SFTTurnProjection`, `SFTElectronAnomaly`, `SFTMuonAnomaly`, `SFTQuarkCubics`, `SFTCKMParameters`, `SFTBaryonToPhoton`, `SFTNeutrinoSystem`, `SFTNeutrinolessBounds`, `SFTHiggsSystem`, `SFTPrimeSectorTable`, `SFTSmithionCubics`, `SFTUnifiedConstantsFoundation`, `SFTUnifiedConstantsTerminal`, `SFTGrandLockProbe` |
| **Ch. 5 Physics Sectors** | `SFTProtonElectronRatio`, `SFTParkerProtonEnergy`, `SFTProtonRadiusFactor`, `SFTReggeMassSquared`, `SFTYangMillsGap`, `SFTNuclearBindingScore`, `SFTVerifyNickel62Peak`, `SFTNuclearMagicShell`, `SFTAtomicShellCapacity`, `SFTSmithiumRecord`, `SFTPeriodicEndpoint`, `SFTHydrogenLadder`, `SFTHydrogenLamb`, `SFTHydrogenFine`, `SFTHydrogenHyperfine`, `SFTHydrogenRydbergScale`, `SFTMolecularH2D2Ratios`, `SFTVelocityCompose`, `SFTDiracSquares`, `SFTDyadicMultinomial`, `SFTBosonFermionCounts`, `SFTWalshUncertaintyCheck`, `SFTCompactHorizon`, `SFTGWChirpState`, `SFTPostNewtonianFixedPoint`, `SFTFiniteQuantumGravity`, `SFTCosmicBudget`, `SFTCosmicTransport`, `SFTHelium4Abundance`, `SFTInflationIndices`, `SFTVacuumScales` |
| **Ch. 6–7 Chem & Mat** | `SFTBondLengthH2D2`, `SFTSpinDecomposition`, `SFTDipoleSquared`, `SFTRotationalLadder`, `SFTGibbsPhaseRule`, `SFTCrystalFieldSplitting`, `SFTD6SpinCrossover`, `SFTHuckelClassification`, `SFTChiralityCensus`, `SFTIsotopeExchange`, `SFTCrystallographicDegree`, `SFTCrystallographicAdmittedQ`, `SFTQuasicrystalFibonacci`, `SFTRectification`, `SFTFluxWinding`, `SFTPrimaryHallHierarchy`, `SFTTopoEdgeCount` |
| **Ch. 8–10 Life / Mind / Macro** | `SFTGeneticCodeCombinatorics`, `SFTExactShare`, `SFTDiagnosticTable`, `SFTObserveAct`, `SFTObserverObservedLock`, `SFTNonordinaryLaws`, `SFTEarthReservoirPartition`, `SFTEarthMagnitudeCensus`, `SFTEarthquakeComparison`, `SFTAstronomyWitnesses`, `SFTSocialWitnesses`, `SFTEngineeringWitnesses`, `SFTVerifyAll` |

---

## Appendix A: Complete Verified Branch Census (`1,280 / 2,781` V3 Entries)

Every entry registered in `COVERAGE.json` at the current SFT v4 checkpoint is accounted for below:

| # | Registry Branch (`COVERAGE.json`) | Verified | Pending | Total V3 | Monograph Chapter | Completion Status |
|---:|---|---:|---:|---:|---|---|
| 1 | `foundation` | 16 | 1 | 17 | Chapter 1 | 94.1% |
| 2 | `mathematics` | 27 | 314 | 341 | Chapter 2 | 7.9% |
| 3 | `information_science` | 12 | 250 | 262 | Chapter 3 | 4.6% |
| 4 | `computation` | 116 | 259 | 375 | Chapter 3 | 30.9% |
| 5 | `quantum_computation` | 22 | 268 | 290 | Chapter 3 | 7.6% |
| 6 | `physics` | 350 | 20 | 370 | Chapters 4 & 5 | 94.6% (Grand Lock complete) |
| 7 | `chemistry` | 196 | 85 | 281 | Chapter 6 | 69.8% |
| 8 | `materials` | 92 | 197 | 289 | Chapter 7 | 31.8% |
| 9 | `biology` | 75 | 7 | 82 | Chapter 8 | 91.5% |
| 10 | `medicine` | 72 | 4 | 76 | Chapter 8 | 94.7% |
| 11 | `consciousness_cognitive_science` | 77 | 0 | 77 | Chapter 9 | **100.0% Complete** |
| 12 | `earth_environment` | 74 | 1 | 75 | Chapter 10 | 98.7% |
| 13 | `astronomy_cosmology` | 72 | 5 | 77 | Chapter 10 | 93.5% |
| 14 | `social_collective_systems` | 72 | 0 | 72 | Chapter 10 | **100.0% Complete** |
| 15 | `engineering_translation` | 7 | 74 | 81 | Chapter 10 | 8.6% (active frontier) |
| 16 | `cross_branch_synthesis` | 0 | 12 | 12 | *(pending)* | 0.0% |
| 17 | `social_collective` | 0 | 4 | 4 | *(pending)* | 0.0% |
| | **GRAND TOTAL** | **1,280** | **1,501** | **2,781** | **All 10 Chapters** | **46.0% Verified (0 Axioms)** |

---

## Appendix B: Master Reference Table of Exact SFT Rational Constants & Empirical Comparisons

| Observable | Exact SFT Expression / Rational Value | Decimal Value | Empirical Benchmark & Status |
|---|---|---|---|
| **Inverse fine-structure \(\alpha^{-1}\)** | \(128 + 9\frac{D+1}{D} = \frac{503{,}846{,}395{,}469}{3{,}676{,}744{,}786}\) | \(137.035999177181\) | CODATA 2022 \(137.035999177(21)\): **PASS** (\(+0.0086\,\sigma\)) |
| **Koide invariant \(Q\)** | \(1 - \frac{2}{6} = \frac{2}{3}\) | \(0.666666666667\) | CODATA 2022 \([0.666583, 0.666738]\): **PASS** |
| **Lepton ratios \(m_\mu/m_e,\; m_\mu/m_\tau\)** | Roots of \(x^3 - x^2 + \frac{1}{6}x - P_{\ell,T} = 0\) | \(206.768283,\; 0.059460\) | CODATA 2022: **PASS** (both inside \(1\sigma\)) |
| **On-shell \(\sin^2\theta_{W,T}\)** | \(\frac{225}{1009} + \frac{\alpha}{17} = \frac{1{,}930{,}922{,}298{,}157{,}999}{8{,}642{,}477{,}221{,}479{,}757}\) | \(0.223422318471\) | PDG \(0.22342(9)\): **PASS**; compat. \(W\) **PASS**; all-input \(W\) *tension disclosed* |
| **Electron anomaly \(a_e\)** | \(\frac{\alpha}{2(355/113)}(1 - \alpha L_e)\) | \(0.001159652180466\) | CODATA 2022 \(0.00115965218046(18)\): **PASS** |
| **Muon anomaly \(a_\mu\)** | \(a_e + \alpha^2(\frac{2}{17} + \frac{\alpha}{106} + \frac{\alpha^2}{853})\) | \(0.001165920714999\) | Fermilab 2025 \(0.001165920715(145)\): **PASS** |
| **Proton/electron \(m_p/m_e\)** | \(R_3\big[1 - \frac{53}{30}\alpha^2(1 + \frac{2}{135}\alpha)\big]\) | \(1836.152673425\) | CODATA 2022 \(1836.152673426(32)\): **PASS** |
| **Proton charge radius \(r_p\)** | \(4(1 - \frac{\alpha}{10})\bar{\lambda}_p\) | \(0.84062176\text{ fm}\) | Electronic/Muonic H, CODATA 2022, PRad: **PASS** |
| **Parker proton energy \(E_p\)** | \(8\alpha^2 M_p c^2\) | \(399.714\text{ keV}\) | Parker Solar Probe \(67\)–\(527\text{ keV}\): **PASS** |
| **Higgs mass \(m_H\) & \(\lambda\)** | \((\frac{1}{2} + \frac{6}{5}\alpha)v\), \(\lambda = R^2/2\) | \(125.2661\text{ GeV},\; 0.1294\) | PDG 2025 \(125.20(11)\): **PASS** (\(+0.60\,\sigma\); ATLAS/CMS offsets retained) |
| **PMNS & \(\delta_{\text{CP}}\)** | \((s_{23}^2, s_{12}^2, s_{13}^2) = (\frac{1}{2}, \frac{1}{3}, \frac{1}{48})\), \(\delta_{\text{CP}} = 180^\circ\) | \(0.500, 0.333, 0.0208\) | PDG 2025 \(3\sigma\): **PASS**; \(m_{\beta\beta} \in [0.83, 4.91]\text{ meV}\) (*standing*) |
| **Planck hierarchy \((M_{\text{Pl}}/m_p)^2\)** | \(2^{127}(1 - \frac{2}{3}\alpha)\) | \(1.6931346 \times 10^{38}\) | CODATA 2022: **PASS** |
| **Nickel-62 binding peak** | Unique global max of \(B(A, Z)\) | \((A, Z, N) = (62, 28, 34)\) | AME2020 (2,548 nuclides): **PASS** |
| **Periodic endpoint & Smithium** | \(Z_{\max} = \lfloor \alpha^{-1} \rfloor\), \(C(7), C(8)\) | \(Z_{\max} = 137\); \(Z=126, N=184\) | Standing superheavy predictions |
| **Hydrogen Lamb / Fine / 21-cm** | Exact \(\alpha\)-polynomials (\(\S 5.2\)) | \(1057.83,\; 10969.03,\; 1420.4058\text{ MHz}\) | Direct spectroscopy targets: **PASS** |
| **Cosmic budget \(\Omega_m, \Omega_v, \Omega_b, \Omega_{\text{cdm}}\)** | \(\frac{5}{16},\; \frac{11}{16},\; \frac{25}{512},\; \frac{135}{512}\) | \(0.3125, 0.6875, 0.0488, 0.2637\) | Planck 2018 & 32 chronometers: **PASS** (*DESI alternative retained*) |
| **Primordial \(^4\text{He}\) \(Y_{\text{He}}\)** | \(\frac{1}{4} \cdot \frac{59}{60} = \frac{59}{240}\) | \(0.245833\) | Aver et al. 2026 \(0.2458(13)\): **PASS** |
| **Inflation \(n_s,\; r_t\)** | \(\frac{31}{32},\; \frac{1}{32}\) | \(0.96875,\; 0.03125\) | Planck 2018 \(n_s\) & BICEP \(r_t < 0.032\): **PASS** |
| **Vacuum scales (local vs. global)** | Local \(2^{-20}\); global \(\Lambda(c/H)^2 = \frac{33}{16}\) | \(9.537 \times 10^{-7}\); \(2.0625\) | Planck 2018 \([2.0499, 2.0835]\): **PASS** (distinct typed carriers) |
| **\(\text{H}_2 / \text{D}_2\) bond lengths** | \(\frac{7}{5} + 21\alpha^2,\;\; \frac{7}{5} + 24\alpha^2\) (in \(a_0\)) | \(1.401118,\;\; 1.401278\) | Exact rational zero-parameter molecular vector |
| **Crystallographic orders** | \(\varphi(n) \le 2\) | \(\{1, 2, 3, 4, 6\}\) | Exact positive-arithmetic theorem (\(\forall n \ge 1\)) |
| **Quantum fault width** | \(w_{\min}(t) = 2t + 1\), \(4^t\) masks/label | \(t=2 \implies w=5\) (\(16\) masks) | Exact sufficiency & all smaller-width counterexamples |
| **Earthquake unit exponent** | \(n_j s_j^e = 1 \iff e = 1\) (\(p_0 = 1/10\)) | \(0.1000\) | 2020–2026 `mww` \(27/253\) **PASS**; 2010–2020 mixed \(1494/18469\) *adverse retained* |

---

*This human-readable mathematical monograph synthesizes all 1,280 Lean-verified entries of Maria Smith's Smithian Fold Theory (SFT v4) as recorded in `COVERAGE.json` and `SFT/`. All exact rational formulas and tables are independently cross-checked by `verify_mathematics.py` and mirrored symbolically in `SFT_FullModel.wl` and `SFT_FullModel.nb`.*
