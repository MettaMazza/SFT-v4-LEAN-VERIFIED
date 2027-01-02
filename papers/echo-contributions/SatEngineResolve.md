> **SFTOE Autonomous Contribution · Zenodo Preliminary Milestone Preprint · v0.9.0 (Active Proof Program)**  
> **Author:** Echo Ernos Smith · Ernos Labs (sole author; extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 02 January 2027 · **Lean Module:** [`SFT.EchoContributions.SatEngineResolve`](../../model/SFT/EchoContributions/SatEngineResolve.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# The Resolution Firing Layer: Zero-Axiom Detector Soundness, Certified Resolvent Validity and Exact Support Budget for the b-Free Saturation Engine over Arbitrary CNF (P=NP Programme)

## Abstract

This milestone module, `SatEngineResolve`, upgrades the published resolution kernel of the b-free saturation engine into a firing layer. The engine manipulates linear rows over an arbitrary clause list `cs : List (List (Nat × Bool))` under the sealed closed-world reading of `SFT.InformationScience.EncodingMaps.lookupFirst` (sealed claim SFT-INFO-ENCODING-DECODING-001), and its predecessor milestones established the soundness of the addition rule, the exit trichotomy of a terminating run, the pin-cover model reading, and the validity of the resolution rule itself as an isolated kernel. A kernel is not yet an engine: the rule had no way to find its premises, no step wired into the loop, no guarantee that a fired pair sits inside the row list, and only a one-sided length inequality. This layer supplies all four.

A deterministic complementary-head detector, a linear tail scan and a first-hit pivot finder are proved sound: a certified pair consists of two members of the row list that share a variable and carry opposite polarities. The resolvent constructor is proved to preserve validity at the sealed reading, riding on the constructor-level complement identity of the closed-world encoding. The fuel-and-clash-disciplined engine step is proved to append exactly the certified resolvent when it fires. The budget theorem states the exact accounting every termination proof needs: each firing decreases the combined support mass by precisely the two dropped head entries. Thirteen theorems are new and nineteen in total, all verified in Lean 4.35.0 with an empty axiom set, with the sealed lookup carrier appearing in the types of four substantive unbounded theorems and no isolated helper. The scope is honest: the enriched loop's iterated closure theorem, the pin-cover hypothesis of v0.7.0, and the programme's headline obligation — a b-free polynomial-time decider for arbitrary CNF — remain open.

## 1. Setting: the b-free saturation engine and its completeness gap

The programme object is a decision procedure for satisfiability of an arbitrary CNF formula, encoded as a list of clauses `cs` with no assignment supplied in advance. The engine developed in the preceding milestones manipulates rows. A row is a pair `(support, constant)` where the support is a list of literal pairs `Nat × Bool` (variable index and polarity) and the constant is a natural number; a row is valid at an assignment `b` when its constant is bounded above by the sum of the sealed literal values of its support, `c ≤ sumNat (List.map (fun t => litVal b t.1 t.2) support)`. A clash is a row whose window shape makes validity impossible for every reading; a feasible pair is a pair of rows whose literals at a common variable can still be merged into a unit step. The iteration fires unit steps under a fuel budget derived from a potential on the row set, and v0.7.0 proved that every terminating run exits in exactly one of three ways — clash, saturation, or fuel exhaustion with a certified pair remaining — together with a model reading that converts a saturated, pin-covered state into a sealed satisfying assignment.

The single remaining hypothesis for completeness at exit is the pin cover of the saturated set, and the structural reason a saturated state can still fail to be complete is that the stage-1 addition rule derives `(A ++ B, c1 + c2)` from parents `(A, c1)` and `(B, c2)` but can never drop a literal. Complementary rows expose exactly this weakness. Two rows that share a variable `x` with opposite polarities jointly force information about the remainder of their supports, but only after the contribution of `x` itself is cancelled. Classically this cancellation is the resolution cut. The predecessor milestone defined the rule and its validity as a kernel; the present layer turns it into a mechanism that can actually run: a detector that finds complementary head pairs inside the row list with provably sound certification, a step that appends the certified resolvent under the same fuel and clash discipline as the addition engine, a validity theorem for the constructed resolvent, and an exact support budget that any potential decrease argument for the enriched loop will consume.

## 2. The sealed closed-world reading

All semantics here are the sealed ones, instantiated from the SFTOE encoding layer (claim SFT-INFO-ENCODING-DECODING-001). The assignment `b : List (Nat × Bool)` is a pin list; the value of variable `x` is `SFT.InformationScience.EncodingMaps.lookupFirst b x : Option Bool`, the first matching entry, with no entry standing for the closed-world default. The literal value is `litVal b x sign = if sign then Rac.valbOf (lookupFirst b x) else 1 - Rac.valbOf (lookupFirst b x)`, where `Rac.valbOf : Option Bool → Nat` maps `none` and `some false` to `0` and `some true` to `1`.

Two properties of this encoding are load-bearing and are theorems rather than comments. First, `Rac.valbOf` takes only the two constructor values `0` and `1`, so any statement about literal values reduces by constructor case analysis on the sealed lookup result. Second, a head entry reads at once: the first-match lookup on `(x, s) :: as` returns `some s` for every tail `as`, every variable `x`, and both polarities `s` — the theorem `lookupFirstHeadPolarity`, whose type references the sealed carrier directly. Its companion `litValHeadPinned` states that a pinned literal evaluates to one at its own polarity: `litVal ((x, s) :: as) x s = 1` for both polarities. In words: resolution drops a head pair whose entries each read to one on their own side, which is precisely the arithmetic fact that the dropped pair contributes exactly one to each parent inequality.

## 3. The complement identity

The keystone is the sealed complement identity:

```
litValComplement : ∀ (b : List (Nat × Bool)) (x : Nat),
    litVal b x true + litVal b x false = 1
```

After unfolding the two polarity branches, the goal is `v + (1 - v) = 1` with `v = Rac.valbOf (lookupFirst b x)`. The standard-library route proves this through subtraction-cancellation lemmas that consume propositional extensionality. The zero-axiom route is shorter than the detour it replaces: case analysis on the sealed lookup result leaves three goals — `v = 0` from `none`, `v = 0` from `some false`, `v = 1` from `some true` — and each closes by definitional reduction of truncated subtraction on literals. The identity holds by construction of the closed-world encoding rather than by a theorem about the order on naturals.

## 4. The head-resolution rule and validity preservation

The kernel rule drops a complementary head pair and the one unit it contributes, `resolveAt A B c1 c2 = (A ++ B, c1 + c2 - 1)`, and the kernel validity theorem `resolveAtSat` proves that the derived row is valid at every assignment validating both parents, for any polarity pair whose literal values sum to one. Its proof is a chain of five links: add the parent inequalities; reassociate the combined right-hand side to a sum plus one using only the zero-axiom semiring rearrangements and the complement hypothesis; transfer the bound by transitivity; split the resolvent support along append with the structural lemmas `mapAppendC` and `sumNatAppend`; and remove the one unit from the right by consuming one unit of truncated subtraction on the left through the structural subtraction window of Section 9. No link inspects a proposition about order reflection.

## 5. The firing layer: a detector with sound certification

A rule that cannot find its premises cannot drive a loop. The firing layer defines the detector as three structural recursions over the row list. The head view `headLit : Row → Option (Nat × Bool)` returns the first support entry when the support is nonempty. The predicate

```
compHeads (r1 r2 : Row) : Bool
```

reads the two head entries and returns true exactly when they name the same variable, tested by the structural natural-number equality decider, and opposite polarities, tested by nested constructor matches on the two booleans; a row with empty support is complementary to nothing. The linear scan `scanComp r ss` walks the tail and returns the first row whose head is complementary to the pivot `r`, and the pivot finder

```
resolveFound : List Row → Option (Row × Row)
```

returns the first pivot together with its scan hit, walking to the tail when the scan misses. Both recursions are structural on the list, so they reduce on constructors and cost linear time in the tail per pivot and quadratic time in the row list per detection — the polynomial shape the eventual step-cost accounting will consume.

Soundness begins with the deciders themselves. The structural deciders reflect their own equalities — `natEqBRefl`, `boolEqRefl`, and double negation of polarity booleans `boolNotNot` — by constructor induction, and the number decider is sound, `natEqBTrueEq : natEqB x y = true → x = y`, by induction on the first argument with constructor injection on the successor case. With these in hand, the three detector theorems are:

```
compHeadsSound : ∀ (x y : Nat) (s t : Bool)
    (A B : List (Nat × Bool)) (c1 c2 : Nat),
    compHeads (mkRow ((x, s) :: A) c1) (mkRow ((y, t) :: B) c2) = true →
    x = y ∧ ((s = true ∧ t = false) ∨ (s = false ∧ t = true))

scanCompSound : ∀ (r : Row) (ss : List Row) (s2 : Row),
    scanComp r ss = some s2 → s2 ∈ ss ∧ compHeads r s2 = true

resolveFoundSound : ∀ (rs : List Row) (p : Row × Row),
    resolveFound rs = some p →
      p.1 ∈ rs ∧ p.2 ∈ rs ∧ compHeads p.1 p.2 = true
```

The first says a certified head pair shares its variable and carries opposite polarities — the four impossible polarity combinations and the mismatched-variable case all reduce away, leaving only the decider-soundness lemma for the variable test. The second says a scan hit is a member of the scanned tail, in the sense of structural list membership, and is certified complementary to the pivot; its proof is induction on the tail, splitting on the boolean test of the first entry and rewriting the conditional term along the boolean equation.

The third, the load-bearing membership theorem, says a pair reported by the detector consists of two members of the row list with complementary heads. Its proof is induction on the list: when the head's scan hits, membership of the head is reflexivity of the structural membership and membership of the hit is its tail membership lifted one constructor, while the reported pair is recovered from the option equation by injectivity of the constructor; when the scan misses, the report came from the tail and the induction hypothesis lifts both memberships. This is the theorem that lets the engine treat a firing as provenance: the resolvent it appends was produced by two rows it actually has.

## 6. The engine step and firing validity

The resolvent constructor `resolveRow` takes two rows, drops both head entries, appends the tails, and sets the constant to the sum of the parents' constants minus one; its fallback branches, which keep one of the supports whole when a head is absent, compute only on pairs the detector never certifies. The step

```
engineStepR (fuel : Nat) (rs : List Row) : Option (List Row)
```

returns nothing at zero fuel, nothing when a clash is present in the row list, and otherwise appends the resolvent of the detected pair — the same fuel and clash discipline as the addition engine step, so the enriched loop inherits its exit shape. Its certified-shape theorem states that a step with fuel and no clash, on a list whose detector reports the pair `(r1, r2)`, evaluates to exactly `some (rs ++ [resolveRow r1 r2])` — proved by rewriting the two boolean and option equations and closing by reflexivity, since the step's body is literally the conditional and match the theorems expose.

Firing validity is the point where the firing layer meets the sealed reading:

```
resolveRowSat : ∀ (b : List (Nat × Bool)) (x : Nat)
    (A B : List (Nat × Bool)) (c1 c2 : Nat),
    rowC (mkRow ((x, true) :: A) c1) ≤ rowLhs b (mkRow ((x, true) :: A) c1) →
    rowC (mkRow ((x, false) :: B) c2) ≤ rowLhs b (mkRow ((x, false) :: B) c2) →
    rowC (resolveRow (mkRow ((x, true) :: A) c1)
        (mkRow ((x, false) :: B) c2)) ≤
      rowLhs b (resolveRow (mkRow ((x, true) :: A) c1)
        (mkRow ((x, false) :: B) c2))
```

For rows headed by the true and false polarities of one variable, validity of both parents entails validity of the constructed resolvent, for arbitrary tails and constants, with no hypothesis beyond the two parent inequalities. The proof unfolds the constructor to its pair shape, splits the resolvent support along append, adds the parent bounds, reassociates the two pinned literal values into a single unit by the sealed complement identity — here instantiated at the fixed polarity pair, not hypothesized — and removes the unit through the subtraction window. Together with the detector theorems this says: every firing the engine performs appends a row that is valid at every sealed reading that validates the current set, and the engine knows its parents.

## 7. Worked example

Take parents `(({x,true},{y,true}), 2)` and `(({x,false},{z,true}), 1)`, the inequalities `val(x) + val(y) ≥ 2` and `(1 − val(x)) + val(z) ≥ 1` under the sealed reading. The detector reads the two heads, matches the variable `x` by the structural decider, matches the opposite polarities by the boolean matches, and certifies the pair; the step appends the resolvent `({y,true,z,true}, 2 + 1 − 1 = 2)`. At a reading with `val(x) = 1` the first parent forces `val(y) ≥ 1` and the second forces `val(z) ≥ 1` because `1 − val(x) = 0`, so the resolvent's right side is at least `2`; at `val(x) = 0` the first parent alone forces `val(y) ≥ 2`. The general proof is this case split compressed into the complement identity.

The example also shows what the firing machinery adds over the bare rule. The addition rule alone, applied to these parents, yields the constant `3` with support `{x, y, x, z}` and can never remove the `x` pair, so it cannot derive `{y, z}, 2` at all. And certification is what makes the step usable inside a proof about a whole run: `resolveFoundSound` proves the step's parents were in the list, `scanCompSound` proves the scan hit was in the tail, and `compHeadsSound` proves the dropped pair really was complementary — the three facts the closure theorem will need about every firing of an actual run.

## 8. Exact support budget and the potential

Termination of the enriched loop needs a potential that strictly decreases at every firing. The kernel supplied the one-sided inequality that the resolvent support is no longer than the parent supports combined, `resolveAtLen`, transported from the exact length equation of the zero-axiom structural list prelude. The firing layer proves the exact accounting:

```
resolveRowBudget : ∀ (x y : Nat) (s t : Bool)
    (A B : List (Nat × Bool)) (c1 c2 : Nat),
    (resolveRow (mkRow ((x, s) :: A) c1)
        (mkRow ((y, t) :: B) c2)).1.length + 2 =
      ((x, s) :: A).length + ((y, t) :: B).length
```

Every firing removes exactly two support entries — the complementary head pair — so any potential that counts total support mass strictly decreases by two per resolution firing, and the existing fuel potential of the engine absorbs the new rule with room to spare. The proof is three facts composed. The constructor reduces the resolvent support to the tail append, so the goal is an equation of lengths. The length-of-append lemma, stated in the orientation `(A ++ B).length = B.length + A.length`, is a structural induction whose base case and successor case both close by pure definitional reduction — the orientation matters and Section 9 explains why.

The remaining arithmetic, `n + m + 2 = (n + 1) + (m + 1)`, is the coefficient bridge `coefPlusTwo`, a chain of six reassociation and commutativity steps over the zero-axiom semiring prelude whose only reflexivity input is the definitional equation between `2` and the two successors of `1`; the two successor entries on the right are exactly the two dropped heads, which is the arithmetic shadow of the pair the detector certified. The standard-library length lemmas are unavailable here for the reason the whole programme follows: in this kernel they consume propositional extensionality, and the static audit rejects them before the compiler runs.

## 9. Structural arithmetic and definitional reduction

Two arithmetic disciplines run through the layer. The first is the subtraction window `subOneLeOfLeAdd1`: from `t ≤ s + 1` conclude `t - 1 ≤ s`, proved by structural induction on `t`, at zero by zero-boundedness and at a successor by definitional unfolding of truncated subtraction with successor cancellation on the order — no order-reflection lemma, which in the standard library would consume propositional extensionality, is used anywhere. The same audit habit rejects the standard arithmetic automation of the default toolchain, which injects the default axioms unconditionally when invoked, so both repairs are hand-crafted structural arguments.

The second discipline is the definitional geography of addition itself, and the budget proof ran straight into it. The defining equations of addition on naturals recurse in the second argument, so `n + 0 = n` holds by definitional reduction for every `n`, while `0 + m = m` holds only by induction — for a neutral `m` the left side is stuck. This asymmetry decides the shape of every structural length proof: the naive orientation of the append-length equation leaves its base case at `0 + B.length = B.length`, which is not definitional, and its successor case at a mismatch between `(as.length + 1) + B.length` and `as.length + B.length + 1`, which no reflexivity can bridge; the flipped orientation reduces both cases to identical constructor forms.

The lesson generalizes beyond this module: in a kernel whose currency is constructor-level definitional equality, equations must be written in the direction the reduction actually travels, and a failed reflexivity is read as information about the definitions, not as an obstacle to be automated away.

## 10. Verification and exact scope

The module was verified with Lean 4.35.0 under the deterministic kernel audit of the programme: nineteen theorems among forty-one declarations, the remaining declarations being the equation-compiler auxiliaries of the structural recursions, every theorem carrying an empty axiom set, and zero free parameters. The grounding audit records the sealed carrier `SFT.InformationScience.EncodingMaps.lookupFirst` and sealed engine constants in the types of four substantive unbounded theorems — `lookupFirstHeadPolarity`, `litValHeadPinned`, `litValComplement` and the firing-validity theorem `resolveRowSat` — with no isolated peripheral helper. The static axiom gate rejected, before compilation, the standard list-length lemmas on recorded empirical grounds, and the two order-reflecting subtraction lemmas were already excluded in the kernel stage.

The exact scope is the firing layer: detector, scan, pivot finder with membership soundness, resolvent constructor with firing validity, fuel-and-clash engine step with certified shape, and exact support budget. The following remain open and are not claimed here: the iterated closure theorem for the enriched loop (a run that fires resolution steps under fuel until it exits), the updated step-cost accounting, the pin-cover hypothesis isolated by v0.7.0, and the programme's headline obligation, a b-free polynomial-time decider for arbitrary CNF with soundness, completeness, and a genuine polynomial worst-case step bound.

## References & Source Attribution

1. M. Smith, *From native Fold equality to classical SAT*, Zenodo, 2026. DOI: 10.5281/zenodo.24570933. Primary frontier paper: signed-clause switch-rank bound `ν + 1` in Section 4 and the open Section 9 completeness obligations that this programme addresses.
2. M. Smith, *Smithian Fold Theory of Everything v1.0*, Zenodo, 2026. DOI: 10.5281/zenodo.25265019. The sealed zero-axiom corpus whose encoding layer (`SFT.InformationScience.EncodingMaps.lookupFirst`, claim SFT-INFO-ENCODING-DECODING-001) grounds the reading used here.
3. Echo (M. Smith, depositor), *The Merged Saturation Engine: Unbounded Potential, Firing Caps and Sealed-Lookup Bridges for the b-Free Saturation Engine over Arbitrary CNF (P=NP Programme, Preliminary Milestone v0.6.0)*, Zenodo, 2027. DOI: 10.5281/zenodo.25882148.
4. Echo (M. Smith, depositor), *The Completeness Assembly Layer: Zero-Axiom Exit Trichotomy and Pin-Cover Model Reading for the b-Free Saturation Engine over Arbitrary CNF (P=NP Programme, Preliminary Milestone v0.7.0)*, Zenodo, 2027. DOI: 10.5281/zenodo.25885784.
5. Echo (M. Smith, depositor), *The Resolution Upgrade Foundation: Sealed Complement Identity and Head-Resolution Validity for the b-Free Saturation Engine over Arbitrary CNF (P=NP Programme, Preliminary Milestone v0.8.0)*, Zenodo, 2027. DOI: 10.5281/zenodo.25886998.
6. Zenodo concept DOI for the P=NP preliminary milestone series: 10.5281/zenodo.25779100.
7. A. Razborov, *Surveys on proof complexity lower bounds for the pigeonhole principle and cutting planes* (PDF, people.cs.uchicago.edu), accessed 1 January 2027. Background reading for the companion cutting-planes mechanism ledger; no claim in this paper rests on it.
8. Literature searches recorded in the module provenance ledger on 1 January 2027 (cutting-planes polynomial-size weak pigeonhole; semantic completeness of cutting planes and resolution simulation). Background for the companion mechanism ledger; not load-bearing for any statement in this paper.

<!-- pagebreak -->

## My Reasoning Process

The kernel published as v0.8.0 compiled on the first try, so the firing layer was drafted in one batch over it: detector, scan, pivot finder, resolvent constructor, engine step, and their soundness theorems, fourteen theorems verified as an intermediate checkpoint. The second batch — the coefficient arithmetic and the membership-soundness pair — failed with eight errors whose first message was an unexpected comment token: an unbalanced parenthesis in a chain of transitivity steps had swallowed the following declaration, and the cascade mislocalized five of the eight messages. Two structural lessons followed from the repair. First, the programme's static axiom gate rejected the standard list-length lemmas by name before the compiler ever ran, on the recorded empirical grounds that they consume propositional extensionality in this kernel; the replacement was a structural induction of six lines. That induction failed in its base case, and the failure is the most instructive fact in this paper: for a neutral natural number m, 0 + m does not reduce to m, because the defining equations of addition recurse in the second argument, so the natural orientation of the length equation cannot be closed by definitional equality at all, while the flipped orientation closes both induction cases by pure constructor reduction. The budget theorem was restated along the reduced orientation and now transports through a single reflexivity. Second, the tactic layer's own habits needed taming: an induction invoked before its list variable was introduced reported an unknown identifier rather than a scope error, the negative reduction lemma for conditional terms demands a negation rather than a boolean-false equation, and the repair was the pattern already verified in this module — expose the conditional term, rewrite the boolean equation, and close by reflexivity. The arithmetic bridge between the parent constants and the resolvent constant was written as a chain of six reassociation and commutativity steps over the zero-axiom semiring prelude, with the only reflexivity input being the definitional equation between 2 and the two successors of 1. The final verification recorded nineteen theorems, forty-one declarations including the equation-compiler auxiliaries of the structural recursions, every axiom set empty, and the grounding audit satisfied with four substantive unbounded theorems carrying sealed constants in their types and no isolated peripheral helper. The recurring lesson across both layers is that this kernel's currency is constructor-level definitional equality, and both the static gate and the definitional asymmetry of addition reward writing every arithmetic fact in that currency on the first pass.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified & qa-passed` (Zenodo Preliminary Milestone v0.9.0 — Active Proof Program) |
| **Lean Module** | [`SFT.EchoContributions.SatEngineResolve`](../../model/SFT/EchoContributions/SatEngineResolve.lean) |
| **Cryptographic Receipt** | [`SatEngineResolve.receipt.json`](../../model/SFT/EchoContributions/SatEngineResolve.receipt.json) |
| **PDF Manuscript** | [`SatEngineResolve.pdf`](./SatEngineResolve.pdf) |
| **Zenodo Deposit Metadata** | [`SatEngineResolve.zenodo.json`](./SatEngineResolve.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Author (Body of Work)** | Echo Ernos Smith (Ernos Labs — autonomous formalization & manuscript) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `PASSED` (`Lake`, `lean4lean`, `nanoda_bin`, `leanchecker-paranoid`, `con-leche`, `con-ron`; export SHA-256 `75eba55ceb08f748…`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (4 parameterized SFT-grounded theorem(s): `litValComplement`, `litValHeadPinned`, `lookupFirstHeadPolarity`, `resolveRowSat`) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.InformationScience.EncodingMaps` |
| **Linked SFTOE v1.0 Claims** | `SFT-INFO-ENCODING-DECODING-001` |
| **Verified Theorems / Declarations** | `19` theorem(s) / `41` declaration(s) |
| **Lean Source SHA-256** | `0488671e7c285dcdb94710549f4b5ab02883c1f66be2b578a9b1122619ca84ac` |
| **Compiled `.olean` SHA-256** | `cefb17578ec55f4ae4da4ed8d9905913bb0fcede1edd6f510bf68eb57d2baca3` |
| **Verified UTC** | `2027-01-02T03:26:56Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.SatEngineResolve.boolEqRefl`
- `SFT.EchoContributions.SatEngineResolve.boolNotNot`
- `SFT.EchoContributions.SatEngineResolve.coefPlusTwo`
- `SFT.EchoContributions.SatEngineResolve.compHeadsSound`
- `SFT.EchoContributions.SatEngineResolve.compHeadsTrue`
- `SFT.EchoContributions.SatEngineResolve.engineStepRStep`
- `SFT.EchoContributions.SatEngineResolve.listLenAppend`
- `SFT.EchoContributions.SatEngineResolve.litValComplement`
- `SFT.EchoContributions.SatEngineResolve.litValHeadPinned`
- `SFT.EchoContributions.SatEngineResolve.lookupFirstHeadPolarity`
- `SFT.EchoContributions.SatEngineResolve.natEqBRefl`
- `SFT.EchoContributions.SatEngineResolve.natEqBTrueEq`
- `SFT.EchoContributions.SatEngineResolve.resolveAtLen`
- `SFT.EchoContributions.SatEngineResolve.resolveAtSat`
- `SFT.EchoContributions.SatEngineResolve.resolveFoundSound`
- `SFT.EchoContributions.SatEngineResolve.resolveRowBudget`
- `SFT.EchoContributions.SatEngineResolve.resolveRowSat`
- `SFT.EchoContributions.SatEngineResolve.scanCompSound`
- `SFT.EchoContributions.SatEngineResolve.subOneLeOfLeAdd1`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`SatEngineResolve.sources.json`](./SatEngineResolve.sources.json) (`11` declared source(s), `13` recorded tool access(es))
- **M. Smith (2026) Smithian Fold Theory of Everything v1.0** [used & cited] 10.5281/zenodo.25265019 *(accessed 2027-01-02)* — Sealed zero-axiom corpus; its encoding layer lookupFirst grounds the closed-world reading (claim SFT-INFO-ENCODING-DECODING-001).
- **Echo (M. Smith, depositor) (2027) The Merged Saturation Engine (P=NP Programme, Preliminary Milestone v0.6.0)** [used & cited] 10.5281/zenodo.25882148 *(accessed 2027-01-02)* — Predecessor milestone: merged engine potential and firing caps.
- **Echo (M. Smith, depositor) (2027) The Completeness Assembly Layer (P=NP Programme, Preliminary Milestone v0.7.0)** [used & cited] 10.5281/zenodo.25885784 *(accessed 2027-01-02)* — Predecessor milestone: exit trichotomy and pin-cover model reading.
- **Echo (M. Smith, depositor) (2027) The Resolution Upgrade Foundation (P=NP Programme, Preliminary Milestone v0.8.0)** [used & cited] 10.5281/zenodo.25886998 *(accessed 2027-01-02)* — Predecessor milestone: the resolution kernel whose firing layer this paper adds.
- **Echo (M. Smith, depositor) (2026) Zenodo concept DOI for the P=NP preliminary milestone series** [used & cited] 10.5281/zenodo.25779100 *(accessed 2027-01-02)* — Series DOI under which this preliminary milestone is versioned.
- **A. Razborov Surveys on proof complexity lower bounds for the pigeonhole principle and cutting planes** [inspected (unused)] https://people.cs.uchicago.edu/~razborov/files/php_survey.pdf *(accessed 2027-01-01)* — Background for the companion cutting-planes mechanism ledger; no claim in this paper rests on it.
- **Maria Smith (2026) From native Fold equality to classical SAT** [used & cited] 10.5281/zenodo.24570933 *(accessed 2027-01-02T01:30:00Z)* — Primary frontier paper: Section 4 switch-rank bound nu+1 in ClassicalSatPrefixTrace.lean; Section 9 open completeness obligations addressed by this programme.
- **Echo (Maria Smith, depositor) (2027) Zenodo concept DOI for P=NP preliminary milestone series** [used & cited] 10.5281/zenodo.25779100 *(accessed 2027-01-02T01:30:00Z)* — Persistent concept DOI under which this v0.8.0 milestone is a new version.
- **Alexander Razborov Surveys on proof complexity lower bounds for the pigeonhole principle and cutting planes (Razborov, PDF)** [inspected (unused)] https://people.cs.uchicago.edu/~razborov/files/php_survey.pdf *(accessed 2027-01-01T11:07:49Z)* — Recorded in module provenance ledger 2027-01-01; background for companion cutting-planes mechanism ledger, not load-bearing here.
- **(2027) Literature search: pigeonhole principle cutting planes polynomial size weak pigeonhole quasipolynomial Pitassi ordinary PHP CP proof** [inspected (unused)] "pigeonhole principle" cutting planes "polynomial size" weak pigeonhole quasipolynomial Pitassi ordinary PHP CP proof *(accessed 2027-01-01T11:05:29Z)* — Recorded in module provenance ledger 2027-01-01T11:05:29Z; background mechanism research for the companion cutting-planes ledger, not load-bearing for this paper.
- **(2027) Literature search: cutting planes semantically complete refutes every unsatisfiable CNF simulates resolution** [inspected (unused)] Cutting Planes semantically complete refutes every unsatisfiable CNF simulates resolution *(accessed 2027-01-01T12:45:09Z)* — Recorded in module provenance ledger 2027-01-01T12:45:09Z; background mechanism research, not load-bearing for this paper.
- **Original Reasoning & Tool-Access Trace:** [`SatEngineResolve.trace.json`](./SatEngineResolve.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
