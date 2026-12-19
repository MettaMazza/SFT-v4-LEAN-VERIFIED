import SFT.Computation.InverseProblem
import SFT.Mathematics.DiscreteObjects
import SFT.Foundation.ExactOperations
import SFT.Foundation.ExactPartCarrier
import SFT.EchoContributions.SortPolymorphicPullback

/-!
# No Dangling Axioms, v1.3.0: relational identification refutations, the
# genuine choice site, and all three axiom sites at the fold-pair model

Support module for Maria Smith's paper "Refutations and Disproofs of the Three
Standard Axioms in Smithian Fold Theory (SFT)" (DOI 10.5281/zenodo.25274677).

Version 1.1.0 erratum (transparent, per the independent kernel audit of
18 December 2026).  v1.0.0 refuted the choice cluster through proof
irrelevance stated as a local proposition over the `Nonempty` presentations of
the common fold fibre, and stated the propositional-extensionality site over
the two membership propositions `memLower`, `memUpper`.  The audit found both
sites vacuous, and the audit is right:

* Lean 4.35.0 builds proof irrelevance for `Prop` directly into definitional
  equality with zero axioms.  `witnessLower = witnessUpper` was therefore
  `rfl` in bare Lean 4, the v1.0.0 `PI` obligation was a zero-axiom tautology,
  and the choice refutation never engaged a choice functional at all.
  v1.0.0 prose claiming the kernel derives proof irrelevance from `Quot.sound`
  is corrected here: kernel-level proof irrelevance in Lean 4 is definitional.
* The fold projections `foldPart quarter` and `foldPart threeQuarter` both
  compute to the sealed `half` in the kernel, so the v1.0.0 `PE` columns were
  definitionally equal.
* v1.0.0 stopped at the abstract equality specialization without wiring the
  exclusion obligation to a running inverse-problem reconstruction.  v1.1.0
  adds that wire: a concrete sealed fold-pair model, the exact reconstruction
  law over every exclusion record (`pairExact`), the site chain identifying
  the relational obligation with reconstruction failure (`siteChain`), and a
  rebuilt choice disproof at the model in the shape of Smith's own
  `choicesAt`/`choiceDisproof` stack (`choiceCharacterization`,
  `choiceDisproofExists`).

v1.1.0 repairs both sites so each refutation genuinely requires its axiom:

* `PE` moves to two provably equivalent but NOT definitionally equal sealed
  projection identities (`memNum`, `memDen`): each is true, they are
  interderivable, but they are equations between different numerals, so bare
  Lean 4 identifies neither; propositional extensionality is exactly what
  fuses them (`peIdent`), and the pullback dies exactly on that fusion.
* The choice cluster is refuted through GENUINE choice: an explicit
  choice functional `CH := ∀ {α : Type}, Nonempty α → α` (a `Type`-sorted
  obligation, as it must be in Lean 4's Sort hierarchy — which is also why its
  refutation is the `Type`-valued statement `CH → False`, following Smith's
  own `lowerAlone : ... → CH → False` form) acting on the Type-level fold
  fibre `sourceFiber`.  The module rebuilds, zero-axiom and self-contained
  inside the sealed cluster, the choice-driven identity test
  (`index`/`compare`/`compareTrue`, after Smith's `ChoiceClassTest`, sha256
  fea70e87), the universe-polymorphic type test and prescription `test`,
  `correct`, `prescribe` with `here` and `elsewhere` (after Smith's
  `SelectorAtType`, sha256 8063ec62), and the fibre redirection `redirect`
  with its pick law `redirectPick` (after her `realize`).  The refutation is
  bidirectional and each half is relative: the inverse problem's fibre section
  expectation `agree` refutes classical choice (`agreeRefutesChoice`, the
  shape of Smith's `lowerAlone`/`upperAlone`), classical choice refutes the
  section expectation (`choiceRefutesAgree`, the shape of her `bothFailures`),
  choice realizes the relational pullback across the two fibre columns
  (`choiceRealizesPullback`), and the section expectation refutes that same
  pullback (`refutationCHu`) at every separating record.  Bare Lean 4 refutes
  neither side of each pair: the two sources are distinct in bare logic
  (`sourcesDistinct`), no counterexample selector is constructible without a
  choice functional, and no refutation of `CH` is derivable without the
  section expectation.

v1.2.0 (per the independent audit of 19 December 2026) repairs three
remaining defects the hardened kernel gates now enforce:

* `choiceRow` applied `pick c` only to the row and to the fixed `quarter`,
  never to the column — a passenger choice.  v1.2.0 states the section
  relation as `pick c v = i`: the functional is applied AT the column, in
  the shape of Smith's `choicesAt` (`FullColumnTests.lean`, sha256 1638d25d…).
* `refutationCHu`/`refutationCH` carried a dead outer `agree` hypothesis;
  dropped, stating strictly stronger theorems.
* The `PE` columns were constant facts about `quarter` alone.  v1.2.0 grounds
  them in `foldPart` across BOTH fold sources via the wrapper `FoldOf`:
  `peLower := FoldOf quarter half` and `peUpper := FoldOf threeQuarter half`
  genuinely contrast the sources.  v1.2.0 shipped that wrapper as an
  `@[irreducible] def`; the follow-up C++ kernel audit of 19 December showed
  the annotation is elaborator-only opacity, and v1.3.0 restates `FoldOf` as
  an inductive family indexed by the two `Part` values — kernel-distinct
  indices, no definitional equality without `PE`, and `PE` is exactly what
  fuses the columns (`peIdent`).
* `agree` is characterized honestly by `agreeNotCH : agree ↔ (CH → False)`:
  the section expectation IS the failure of choice — not an independent
  compatibility law.  The content is WHERE the failure comes from:
  `redirectPick` plus `fibreDistinct`, both bare logic.
* New Part 8 unifies all three axiom sites (`PE`, `QS`, `CH`) at the single
  fold-pair model: `threeSiteUnification` chains each site's pullback through
  `siteChain` (generalized to `Sort` carriers) to
  `reconstructRemaining foldPairModel obsHalf`, and `allThreeSitesAtModel`
  lands all three disproofs at the deciding record `uDecide` — the shape of
  Smith's full `FoldDisproofs` stack (sha256 f2f7d082…), rebuilt and
  record-parameterized in the sealed cluster.

v1.3.0 (per the follow-up kernel audit of 19 December 2026): the lab's
non-vacuity engine now interrogates the C++ kernel directly
(`Lean.Kernel.whnf` / `Lean.Kernel.isDefEq`).  `@[irreducible]` is an
elaborator hint the kernel does not honour, so the v1.2.0 `FoldOf` unfolded
both columns to `half = half` and the seven PE theorems were vacuous after
all.  `FoldOf` is restated as an inductive family indexed by the two `Part`
values: distinct indices are kernel-distinct, the columns are not
definitionally equal without `PE`, and `FoldOf.mk` keeps the wrapper grounded
in `foldPart`.  All QS and CH repairs are untouched.

The `QS` site, the equality-pullback characterization `eqPullbackIffNe`, the
master schema `identificationRefutation`, the relational machine `PullsBack`
(DOI 10.5281/zenodo.25382156) and the functional-recovery route
`taggerPullback` are preserved from v1.0.0 unchanged in substance.

Part 1: the Eq-pullback characterizes disequality; master refutation.
Part 2: the sealed arithmetic — the fold collapses and distinctness.
Part 3: the repaired `PE` site and the preserved `QS` site.
Part 4: genuine choice on the Type-level fibre.
Part 5: functional readings recovered as specializations.
Part 6: the sealed fold-pair model — the exact reconstruction law over every
exclusion record and the site chain (obligation = residual ambiguity).
Part 7: genuine choice at the model: no section of the Fold implements the
deciding exclusion; the characterization holds at every record.
-/

namespace SFT.EchoContributions.RelativeAxiomRefutations

open SFT.Mathematics.DiscreteObjects SFT.Computation.InverseProblem
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open SFT.EchoContributions.SortPolymorphicPullback
set_option autoImplicit false
set_option maxRecDepth 16000
universe u

/-! ## Part 1 — the Eq-pullback characterizes disequality -/

/-- Splitting helper: under `p ≠ q`, if `p` is `false` then `q` is not `false`. -/
private theorem boolSplitFalse {p q : Bool} (sep : p ≠ q) (hp : p = false) : ¬ (q = false) :=
  fun h => sep (hp.trans h.symm)

/-- Splitting helper: under `p ≠ q`, if `p` is `true` then `q` is `false`. -/
private theorem boolSplitTrue {p q : Bool} (sep : p ≠ q) (hp : p = true) : q = false := by
  cases q with
  | false => rfl
  | true => exact False.elim (sep hp)

/-- Splitting helper: `true` is not `false`, transported along `p = true`. -/
private theorem notFalseOfTrue {p : Bool} (hp : p = true) : ¬ (p = false) :=
  fun h => absurd (hp.symm.trans h) (by decide)

/-- **An identification kills the pullback.**  If `a = b`, no predicate pulls
any exclusion record separating `x` from `y` back across the equality columns. -/
theorem eqPullbackNotOfIdent.{v} {α : Sort v} {a b : α} (ident : a = b) (x y : Form)
    (u : Exclusions) (sep : has u.applied x ≠ has u.applied y) :
    ¬ PullsBack (Eq : α → α → Prop) a b x y u :=
  fun k => sep (pullsBackOnlyIf (Eq : α → α → Prop) a b x y
    (fun _i => ⟨fun h => h.trans ident, fun h => h.trans ident.symm⟩) u k)

/-- **Disequality realizes the pullback.**  Where `a ≠ b`, the inequality
predicate itself pulls any separating record back across the equality
columns. -/
theorem eqPullbackOfNe.{v} {α : Sort v} {a b : α} (x y : Form) (u : Exclusions)
    (sep : has u.applied x ≠ has u.applied y) (ne : a ≠ b) :
    PullsBack (Eq : α → α → Prop) a b x y u := by
  cases hx : has u.applied x with
  | false =>
    have nr : ¬ (has u.applied y = false) := boolSplitFalse sep hx
    exact ⟨fun z => z ≠ b,
      ⟨⟨fun _ => hx, fun _ => ⟨a, rfl, ne⟩⟩,
       ⟨fun ⟨_, hi, k⟩ => by cases hi; exact absurd rfl k, fun h => absurd h nr⟩⟩⟩
  | true =>
    have nl : ¬ (has u.applied x = false) := notFalseOfTrue hx
    have ry : has u.applied y = false := boolSplitTrue sep hx
    exact ⟨fun z => z ≠ a,
      ⟨⟨fun ⟨_, hi, k⟩ => by cases hi; exact absurd rfl k, fun h => absurd h nl⟩,
       ⟨fun _ => ry, fun _ => ⟨b, rfl, fun heq => ne (heq.symm)⟩⟩⟩⟩

/-- **The exact characterization.**  Across the equality columns of any
carriers, any identifier pair, and every separating exclusion record, the
relational pullback obligation holds exactly when the two columns are
distinct. -/
theorem eqPullbackIffNe.{v} {α : Sort v} {a b : α} (x y : Form) (u : Exclusions)
    (sep : has u.applied x ≠ has u.applied y) :
    PullsBack (Eq : α → α → Prop) a b x y u ↔ a ≠ b :=
  ⟨fun k hab => eqPullbackNotOfIdent hab x y u sep k, fun ne => eqPullbackOfNe x y u sep ne⟩

/-- **Master relational refutation.**  Any proposition `Ident` that identifies
two columns contradicts, conjoined with the relational pullback of any
separating record across those columns. -/
theorem identificationRefutation.{v} {α : Sort v} {a b : α} (x y : Form) (u : Exclusions)
    (sep : has u.applied x ≠ has u.applied y) (Ident : Prop)
    (identOf : Ident → a = b) :
    ¬ (Ident ∧ PullsBack (Eq : α → α → Prop) a b x y u) :=
  fun ⟨h, k⟩ => eqPullbackNotOfIdent (identOf h) x y u sep k

/-! ## Part 2 — the sealed two-source fold pair -/

/-- The common fold value `half`, an exact part of the sealed One. -/
def half : Part := normalizePart 1 2 (by decide) (by decide)

/-- The Fold collapses the lower source: `foldPart quarter = half`. -/
theorem foldCollapseQuarter : foldPart quarter = half := by
  apply partEquality <;> rfl

/-- The Fold collapses the upper source: `foldPart threeQuarter = half`. -/
theorem foldCollapseThreeQuarter : foldPart threeQuarter = half := by
  apply partEquality <;> rfl

/-- The Fold identifies the two sources through their common image. -/
theorem foldPairCollapse : foldPart quarter = foldPart threeQuarter :=
  foldCollapseQuarter.trans foldCollapseThreeQuarter.symm

/-- The two sources are distinct exact parts (bare logic, zero axioms). -/
theorem sourcesDistinct : quarter ≠ threeQuarter :=
  fun h => absurd (congrArg Part.numerator h) (by decide)

/-! ## Part 3 — the repaired `PE` site and the preserved `QS` site -/

/-- Propositional extensionality as an explicit obligation: the identification
of equivalent propositions. -/
def PE : Prop := ∀ {p q : Prop}, (p ↔ q) → p = q

set_option genInjectivity false

/-- Kernel-indexed wrapper of the Fold's image (v1.3.0): `FoldOf x y` packs
the fold statement `foldPart x = y` into a proposition INDEXED by the two
`Part` values.  The C++ kernel treats applications of an inductive family at
distinct indices as distinct — `FoldOf quarter half` and
`FoldOf threeQuarter half` are not definitionally equal, because
`quarter ≠ threeQuarter` is kernel fact — while `FoldOf.mk` still demands
`foldPart x = y`, keeping the wrapper grounded in the sealed fold.
(`@[irreducible] def`, shipped in v1.2.0, was only an elaborator hint: the
kernel unfolds definitions regardless, collapsing both columns to
`half = half`.)  `genInjectivity false` keeps unused injectivity helpers out
of the environment; none is referenced. -/
inductive FoldOf (x y : Part) : Prop
  | mk (h : foldPart x = y) : FoldOf x y

/-- The lower `PE` column: the fold statement at the LOWER sealed source. -/
def peLower : Prop := FoldOf quarter half

/-- The upper `PE` column: the fold statement at the UPPER sealed source.
Both columns genuinely involve `foldPart` and contrast `quarter` against
`threeQuarter`; the index distinctness of the `FoldOf` family keeps the two
propositions from being definitionally equal in the C++ kernel. -/
def peUpper : Prop := FoldOf threeQuarter half

theorem peLowerTrue : peLower := FoldOf.mk foldCollapseQuarter
theorem peUpperTrue : peUpper := FoldOf.mk foldCollapseThreeQuarter

/-- **`PE` does the identification the logic refuses.**  The two fold-value
statements are interderivable (both hold), so propositional extensionality
fuses them; bare Lean 4 proves no such equation. -/
theorem peIdent (hpe : PE) : peLower = peUpper :=
  hpe (Iff.intro (fun _ => peUpperTrue) (fun _ => peLowerTrue))

/-- **Propositional-extensionality refutation, record-parameterized.**  At
every separating record, `PE` contradicts the relational pullback of the
exclusion across the two projection identities. -/
theorem refutationPEu {u : Exclusions}
    (sep : has u.applied formA ≠ has u.applied formB) :
    ¬ (PE ∧ PullsBack (Eq : Prop → Prop → Prop) peLower peUpper formA formB u) :=
  identificationRefutation formA formB u sep PE peIdent

/-- The closed instance at the concrete separating record. -/
theorem refutationPE :
    ¬ (PE ∧ PullsBack (Eq : Prop → Prop → Prop) peLower peUpper
      formA formB separatingExclusions) :=
  refutationPEu separatingNe

/-- At the `PE` site the relational obligation is exactly propositional
disequality of the two fold-value statements. -/
theorem sitePEiiff :
    PullsBack (Eq : Prop → Prop → Prop) peLower peUpper formA formB separatingExclusions ↔
      peLower ≠ peUpper :=
  eqPullbackIffNe formA formB separatingExclusions separatingNe

/-- Quotient soundness as an explicit obligation at every `Sort` level. -/
def QS.{v} {α : Sort v} (r : α → α → Prop) : Prop :=
  ∀ x y, r x y → Quot.mk r x = Quot.mk r y

/-- The reset equivalence relation on the sealed carrier: equal folds. -/
def resetEq : Part → Part → Prop := fun x y => foldPart x = foldPart y

/-- The reset relation identifies the two sources. -/
theorem resetCollapse : resetEq quarter threeQuarter :=
  foldCollapseQuarter.trans foldCollapseThreeQuarter.symm

/-- **Quotient-soundness refutation, record-parameterized, universe-general.**
Preserved from v1.0.0: the genuinely non-vacuous site the kernel audit
confirmed. -/
theorem refutationQSu {u : Exclusions}
    (sep : has u.applied formA ≠ has u.applied formB) :
    ¬ (QS resetEq ∧
      PullsBack (Eq : Quot resetEq → Quot resetEq → Prop)
        (Quot.mk resetEq quarter) (Quot.mk resetEq threeQuarter) formA formB u) :=
  identificationRefutation formA formB u sep (QS resetEq)
    (fun hq => hq quarter threeQuarter resetCollapse)

/-- The closed instance at the concrete separating record. -/
theorem refutationQS :
    ¬ (QS resetEq ∧
      PullsBack (Eq : Quot resetEq → Quot resetEq → Prop)
        (Quot.mk resetEq quarter) (Quot.mk resetEq threeQuarter)
        formA formB separatingExclusions) :=
  refutationQSu separatingNe

/-- At the `QS` site the relational obligation is exactly the disequality of
the two reset classes. -/
theorem siteQSiiff :
    PullsBack (Eq : Quot resetEq → Quot resetEq → Prop)
      (Quot.mk resetEq quarter) (Quot.mk resetEq threeQuarter)
      formA formB separatingExclusions ↔
      Quot.mk resetEq quarter ≠ Quot.mk resetEq threeQuarter :=
  eqPullbackIffNe formA formB separatingExclusions separatingNe

/-- The relational obligation is realized at the distinct sealed sources. -/
theorem sourcesDisequalityPullback :
    PullsBack (Eq : Part → Part → Prop) quarter threeQuarter
      formA formB separatingExclusions :=
  eqPullbackOfNe formA formB separatingExclusions separatingNe sourcesDistinct

/-! ## Part 4 — genuine choice on the Type-level fibre -/

/-- Classical choice as an explicit obligation: a functional selecting an
element from every merely-inhabited `Type`.  The statement is `Type`-sorted
(`Type 1`, precisely), as Lean 4's Sort hierarchy requires — which is also
why its refutation below is the `Type`-valued `CH → False`, in Smith's own
`lowerAlone` form.  The conjunct v1.0.0 wrongly replaced by definitional
proof irrelevance now acts on the Type-level fibre, where bare logic
separates the two sources. -/
def CH := ∀ {α : Type}, Nonempty α → α

/-- The common fold fibre over `half` as a Type-level carrier. -/
def sourceFiber : Type := { x : Part // foldPart x = half }

/-- The lower source as a fibre element. -/
def fibreLower : sourceFiber := ⟨quarter, foldCollapseQuarter⟩

/-- The upper source as a fibre element. -/
def fibreUpper : sourceFiber := ⟨threeQuarter, foldCollapseThreeQuarter⟩

/-- The two fibre elements are distinct: bare logic separates the columns. -/
theorem fibreDistinct : fibreLower ≠ fibreUpper :=
  fun h => sourcesDistinct (congrArg Subtype.val h)

/-- **The choice-driven identity test** (after Smith's `ChoiceClassTest`):
choice applied to the two description subtypes of a two-point family. -/
def index (c : CH) {X : Type} (f : Bool → X) (z : X)
    (h : Nonempty { b // f b = z }) : Bool := (c h).val

/-- Choice decides equality at any `Type`: compare the indices chosen for the
two singleton descriptions of `x` and `y` along `fun b => if b then y else x`. -/
def compare (c : CH) {X : Type} (x y : X) : Bool :=
  let f := fun b : Bool => if b then y else x
  index c f x ⟨⟨false, rfl⟩⟩ == index c f y ⟨⟨true, rfl⟩⟩

/-- **`compare` is exact.**  `compare c x y = true` holds exactly when
`x = y` — zero axioms, no `propext`: the forward direction composes the two
chosen elements' description proofs through the common index, and the
backward direction is kernel proof irrelevance at the description type. -/
theorem compareTrue (c : CH) {X : Type} (x y : X) : compare c x y = true ↔ x = y := by
  have bits : ∀ b d : Bool, (b == d) = true ↔ b = d := by
    intro b d
    cases b <;> cases d
    · exact ⟨fun _ => rfl, fun _ => rfl⟩
    · exact ⟨fun h => Bool.noConfusion h, fun h => Bool.noConfusion h⟩
    · exact ⟨fun h => Bool.noConfusion h, fun h => Bool.noConfusion h⟩
    · exact ⟨fun _ => rfl, fun _ => rfl⟩
  constructor
  · let f := fun b : Bool => if b then y else x
    let l : Nonempty { b // f b = x } := ⟨⟨false, rfl⟩⟩
    let r : Nonempty { b // f b = y } := ⟨⟨true, rfl⟩⟩
    intro e
    have k : index c f x l = index c f y r := (bits _ _).mp e
    exact (c l).property.symm.trans ((congrArg f k).trans (c r).property)
  · intro h
    subst h
    unfold compare
    exact (bits _ _).mpr rfl

/-- Type test at any universe: `test c x y = true` exactly when `x = y` —
applied to the propositions `x = x` and `x = y`, so the `Prop`-sorted
`compare` reaches equalities at every `Type u` (Smith's `test`, sha256
8063ec62). -/
def test (c : CH) {X : Type u} (x y : X) := compare c (x = x) (x = y)
theorem correct (c : CH) {X : Type u} (x y : X) : test c x y = true ↔ x = y := by
  constructor
  · intro e
    exact Eq.mp ((compareTrue c (x = x) (x = y)).mp e) rfl
  · intro h
    exact (compareTrue c _ _).mpr (congrArg (fun z => x = z) h)

/-- **Type-targeted prescription** (after Smith's `prescribe`): redirect the
choice functional to the value `a` at the type `A`, leaving it untouched at
every type the exact test separates from `A`. -/
def prescribe (c : CH) {A : Type} (a : A) : CH :=
  fun {B} h => if e : test c A B = true then
    Eq.mp ((correct c A B).mp e) a else c h

/-- The prescription hits its target: at `A` itself the test passes and the
transported value is `a`. -/
theorem here (c : CH) {A : Type} (a : A) (h : Nonempty A) :
    prescribe c a h = a := by
  show (if e : test c A A = true then Eq.mp ((correct c A A).mp e) a else c h) = a
  rw [dif_pos ((correct c A A).mpr rfl)]
  rfl

/-- The prescription is conservative: at any type apart from `A` the original
functional survives unchanged. -/
theorem elsewhere (c : CH) {A B : Type} (a : A) (h : Nonempty B) (ne : A ≠ B) :
    prescribe c a h = c h := by
  show (if e : test c A B = true then Eq.mp ((correct c A B).mp e) a else c h) = c h
  exact dif_neg (fun he => ne ((correct c A B).mp he))

/-- The fibre selection of a choice functional: the element `c` chooses from
the Type-level fold fibre. -/
def chosen (c : CH) : sourceFiber := c ⟨fibreLower⟩

/-- Fibre redirection (after Smith's `atSource`/`realize`): a functional that
chooses the prescribed fibre element. -/
def redirect (c : CH) (z : sourceFiber) : CH := prescribe c z

/-- The redirection genuinely picks: any element of the fibre can be forced
as the selection of a redirected functional.  This is the property no
choice-free construction can supply for both elements at once. -/
theorem redirectPick (c : CH) (z : sourceFiber) : chosen (redirect c z) = z :=
  here c z ⟨fibreLower⟩

/-- **The fibre section expectation.**  A functional selecting one source at
the fibre must select the source its fold value names; both halves say
selection cannot straddle the two sources.  v1.2.0 states its status
honestly: by `agreeNotCH` this expectation is exactly the failure of choice,
so it is not an independent compatibility law — the content is WHERE the
failure comes from: `redirectPick` plus `fibreDistinct`, both bare logic. -/
def agreeLower : Prop := ∀ d : CH, chosen d = fibreLower → chosen d = fibreUpper
def agreeUpper : Prop := ∀ d : CH, chosen d = fibreUpper → chosen d = fibreLower
def agree : Prop := agreeLower ∧ agreeUpper

/-- **Classical choice refutes the section expectation** (the shape of
Smith's `bothFailures`): redirect a functional to the lower source; its
selection then hits `fibreLower` and misses `fibreUpper`, violating the
expectation.  Without a choice functional no such counterexample is
constructible — the refutation is relative. -/
theorem choiceRefutesAgree (c : CH) : ¬ agree := by
  intro ⟨agreeL, _⟩
  have hd : chosen (redirect c fibreLower) = fibreLower := redirectPick c fibreLower
  exact fibreDistinct (hd.symm.trans (agreeL (redirect c fibreLower) hd))

/-- **The section expectation refutes classical choice** (the shape of
Smith's `lowerAlone : ... → CH → False` — `Type`-valued, as `CH` itself is
`Type`-sorted): under the expectation, any functional redirected to the
lower source must also select the upper one, fusing two elements the bare
logic separates.  The expectation, not the logic, is what contradicts
choice. -/
theorem agreeRefutesChoice (hagree : agreeLower) : CH → False := by
  intro c
  have hd : chosen (redirect c fibreLower) = fibreLower := redirectPick c fibreLower
  exact fibreDistinct (hd.symm.trans (hagree (redirect c fibreLower) hd))

/-- **`agree` is exactly the failure of choice** (v1.2.0, stated honestly).
The forward direction is the redirect argument above — the contentful half,
running on `redirectPick` and `fibreDistinct`, both bare logic; the converse
is ex falso from any functional. -/
theorem agreeNotCH : agree ↔ (CH → False) :=
  ⟨fun ⟨l, _⟩ => agreeRefutesChoice l,
   fun h => ⟨fun d _ => (h d).elim, fun d _ => (h d).elim⟩⟩

/-- Bool glue: two Booleans that agree on being `false` are equal. -/
private theorem boolEqOfFalseIff {a b : Bool} (key : (a = false) ↔ (b = false)) : a = b := by
  cases a with
  | false =>
    cases b with
    | false => rfl
    | true => exact absurd (key.mp rfl) (by decide)
  | true =>
    cases b with
    | true => rfl
    | false => exact absurd (key.mpr rfl) (by decide)

/-- **Choice realizes the fibre pullback.**  Under a choice functional the
relational exclusion across the two fibre columns holds at the concrete
separating record: the record answer at a column is `false` exactly when some
functional selects that column — witnessed by redirection at the upper column
and refuted at the lower column by single-valuedness and `fibreDistinct`. -/
theorem choiceRealizesPullback (c : CH) :
    PullsBack (fun d q => chosen d = q) fibreLower fibreUpper
      formA formB separatingExclusions :=
  ⟨fun d => chosen d = fibreUpper,
   ⟨⟨fun ⟨_, h1, h2⟩ => False.elim (fibreDistinct (h1.symm.trans h2)),
      fun h => absurd h (by decide : ¬ (has separatingExclusions.applied formA = false))⟩,
    ⟨fun _ => by decide,
      fun _ => ⟨redirect c fibreUpper, redirectPick c fibreUpper,
        redirectPick c fibreUpper⟩⟩⟩⟩

/-- **The section expectation refutes the fibre pullback**, at every
separating record: under `agree` the two columns are tagged by the same
selections, so the record cannot separate them — contradicting `sep`.
Bare logic proves neither `agree` nor its negation and neither refutes the
pullback alone: the conflict is relative, exactly as at the `QS` site. -/
theorem refutationCHu {u : Exclusions}
    (sep : has u.applied formA ≠ has u.applied formB) :
    ¬ (agree ∧ PullsBack (fun d q => chosen d = q) fibreLower fibreUpper formA formB u) := by
  intro ⟨⟨agreeL, agreeU⟩, keep, ⟨⟨lTo, lFrom⟩, ⟨rTo, rFrom⟩⟩⟩
  have key : (has u.applied formA = false) ↔ (has u.applied formB = false) := by
    constructor
    · intro h
      obtain ⟨d, hd, hk⟩ := lFrom h
      exact rTo ⟨d, agreeL d hd, hk⟩
    · intro h
      obtain ⟨d, hd, hk⟩ := rFrom h
      exact lTo ⟨d, agreeU d hd, hk⟩
  exact sep (boolEqOfFalseIff key)

/-- The closed instance at the concrete separating record. -/
theorem refutationCH :
    ¬ (agree ∧ PullsBack (fun d q => chosen d = q) fibreLower fibreUpper
      formA formB separatingExclusions) :=
  refutationCHu separatingNe

/-! ## Part 5 — the functional readings recovered as specializations -/

/-- Every `Bool`-valued tagger induces a relational pullback across the
equality columns at the concrete separating record. -/
theorem taggerPullback.{v} {α : Sort v} {a b : α} (e : α → Bool)
    (ha : e a = false) (hb : e b = true) :
    PullsBack (Eq : α → α → Prop) a b formA formB separatingExclusions := by
  refine ⟨fun z => e z = true, ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩⟩
  · intro ⟨i, hi, k⟩
    cases hi
    have k' : e a = true := k
    exact absurd (ha.symm.trans k') (by decide)
  · intro h
    exact absurd h (by decide)
  · intro _
    exact (by decide : has separatingExclusions.applied formB = false)
  · intro _
    exact ⟨b, rfl, hb⟩

/-- **Functional `PE` reading recovered** at the repaired site. -/
theorem functionalPEDisproof :
    ¬ (PE ∧ ∃ e : Prop → Bool, e peLower = false ∧ e peUpper = true) :=
  fun ⟨hpe, e, h1, h2⟩ =>
    eqPullbackNotOfIdent (peIdent hpe)
      formA formB separatingExclusions separatingNe (taggerPullback e h1 h2)

/-- **Functional `QS` reading recovered** at the reset-quotient site. -/
theorem functionalQSDisproof :
    ¬ (QS resetEq ∧
      ∃ e : Quot resetEq → Bool,
        e (Quot.mk resetEq quarter) = false ∧ e (Quot.mk resetEq threeQuarter) = true) :=
  fun ⟨hq, e, h1, h2⟩ =>
    eqPullbackNotOfIdent (hq quarter threeQuarter resetCollapse)
      formA formB separatingExclusions separatingNe (taggerPullback e h1 h2)

/-! ## Part 6 — the sealed fold-pair model: exclusion, reconstruction, site chain -/

/-- The lower source as a sealed model identifier. -/
def srcQ : Form := ["source-quarter"]

/-- The upper source as a sealed model identifier. -/
def srcT : Form := ["source-three-quarters"]

/-- The folded observation identifier. -/
def obsHalf : Form := ["fold-image-half"]

/-- Both sources map to the one folded observation: an inverse problem with a
genuine two-preimage ambiguity. -/
def foldPairForward : Relation := [(srcQ, obsHalf), (srcT, obsHalf)]
theorem foldPairSourceAdmission : generatedCollection [srcQ, srcT] = .ok [srcQ, srcT] := rfl
theorem foldPairObservationAdmission : generatedCollection [obsHalf] = .ok [obsHalf] := rfl
theorem foldPairRelationAdmission :
    generatedRelation [srcQ, srcT] [obsHalf] foldPairForward = .ok foldPairForward := rfl

/-- **The fold-pair model.**  A sealed inverse-problem `Model` whose single
observation has exactly the two fold sources as preimages. -/
def foldPairModel : Model where
  sources := [srcQ, srcT]
  observations := [obsHalf]
  forward := foldPairForward
  sourceAdmission := foldPairSourceAdmission
  observationAdmission := foldPairObservationAdmission
  relationAdmission := foldPairRelationAdmission

/-- The folded observation has both fold sources as predecessors. -/
theorem pairPredecessors : predecessors foldPairModel obsHalf = [srcQ, srcT] := rfl

/-- **The Fold is not bare-invertible**: the single observation has two
predecessors, so reconstruction without exclusions is ambiguous. -/
theorem foldAmbiguous : reconstruct foldPairModel obsHalf = none := rfl
theorem decideRegistered : ∀ source, source ∈ [srcT] → source ∈ [srcQ, srcT] := by
  intro s m
  cases m with
  | head => exact List.Mem.tail _ (List.Mem.head _)
  | tail _ h => cases h

/-- The deciding exclusion record: it applies `srcT`, breaking the ambiguity. -/
def uDecide : Exclusions where
  declared := [srcQ, srcT]
  applied := [srcT]
  registered := decideRegistered
theorem decideAnswers : has uDecide.applied srcQ = false ∧ has uDecide.applied srcT = true :=
  ⟨rfl, rfl⟩
theorem decideSeparating : has uDecide.applied srcQ ≠ has uDecide.applied srcT := by
  decide

/-- At the deciding record, reconstruction SUCCEEDS: the residual predecessor
list is the singleton `[srcQ]`. -/
theorem decideReconstructs : reconstructRemaining foldPairModel obsHalf uDecide = some srcQ := rfl
theorem decideNotNone : reconstructRemaining foldPairModel obsHalf uDecide ≠ none :=
  fun h => by cases (decideReconstructs.symm.trans h)

/-- **Exact residual accounting** for the fold pair at every exclusion record:
the residual list is determined case by case by the record's two answers,
by rewriting the goal on the KEEPING side and deciding the closed
complement on the dropping side (no hypothesis rewriting under `decide`:
zero axioms). -/
theorem remainingCases (u : Exclusions) :
    remainingPredecessors foldPairModel obsHalf u =
      if has u.applied srcQ then
        (if has u.applied srcT then [] else [srcT])
      else (if has u.applied srcT then [srcQ] else [srcQ, srcT]) := by
  unfold remainingPredecessors
  rw [pairPredecessors]
  cases hq : has u.applied srcQ with
  | false =>
    cases ht : has u.applied srcT with
    | false =>
      rw [List.filter_cons_of_pos (p := fun s => !has u.applied s)
          (by show !has u.applied srcQ = true; rw [hq]; rfl),
        List.filter_cons_of_pos (p := fun s => !has u.applied s)
          (by show !has u.applied srcT = true; rw [ht]; rfl)]
      rfl
    | true =>
      rw [List.filter_cons_of_pos (p := fun s => !has u.applied s)
          (by show !has u.applied srcQ = true; rw [hq]; rfl),
        List.filter_cons_of_neg (p := fun s => !has u.applied s)
          (by show ¬ (!has u.applied srcT = true); rw [ht]; decide)]
      rfl
  | true =>
    cases ht : has u.applied srcT with
    | false =>
      rw [List.filter_cons_of_neg (p := fun s => !has u.applied s)
          (by show ¬ (!has u.applied srcQ = true); rw [hq]; decide),
        List.filter_cons_of_pos (p := fun s => !has u.applied s)
          (by show !has u.applied srcT = true; rw [ht]; rfl)]
      rfl
    | true =>
      rw [List.filter_cons_of_neg (p := fun s => !has u.applied s)
          (by show ¬ (!has u.applied srcQ = true); rw [hq]; decide),
        List.filter_cons_of_neg (p := fun s => !has u.applied s)
          (by show ¬ (!has u.applied srcT = true); rw [ht]; decide)]
      rfl

/-- The reconstructor's exact answer at every record. -/
theorem reconstructRemainingCases (u : Exclusions) :
    reconstructRemaining foldPairModel obsHalf u =
      if has u.applied srcQ then
        (if has u.applied srcT then none else some srcT)
      else (if has u.applied srcT then some srcQ else none) := by
  unfold reconstructRemaining
  rw [remainingCases]
  cases has u.applied srcQ <;> cases has u.applied srcT <;> rfl

/-- **The reconstruction law (unbounded over every exclusion record).**  The
residual reconstruction of the fold-pair model fails EXACTLY when the record
fails to decide the source pair: agreeing answers leave either the full
ambiguous pair or the empty residual. -/
theorem pairExact (u : Exclusions) :
    reconstructRemaining foldPairModel obsHalf u = none ↔
      has u.applied srcQ = has u.applied srcT := by
  rw [reconstructRemainingCases]
  cases has u.applied srcQ with
  | false =>
    cases has u.applied srcT with
    | false => exact ⟨fun _ => rfl, fun _ => rfl⟩
    | true =>
      exact ⟨fun h => absurd (show some srcQ = none from h) (by decide),
        fun h => absurd h (by decide)⟩
  | true =>
    cases has u.applied srcT with
    | false =>
      exact ⟨fun h => absurd (show some srcT = none from h) (by decide),
        fun h => absurd h (by decide)⟩
    | true => exact ⟨fun _ => rfl, fun _ => rfl⟩

/-- **The site chain.**  For matched columns with a hit, the relational
pullback obligation across the fold-pair identifiers `srcQ`, `srcT` holds at a
record exactly when the fold-pair model's residual reconstruction fails there:
the exclusion obligation IS residual ambiguity (chaining `pullsBackLaw`, DOI
10.5281/zenodo.25382156, through `pairExact`). -/
theorem siteChain.{v, w} {I : Sort v} {O : Sort w} (G : I → O → Prop) (l r : O)
    (matchAt : ∀ i, G i l ↔ G i r) (hit : ∃ i, G i l) (u : Exclusions) :
    PullsBack G l r srcQ srcT u ↔ reconstructRemaining foldPairModel obsHalf u = none :=
  (pullsBackLaw G l r srcQ srcT matchAt hit u).trans (pairExact u).symm

/-- **No-go at the deciding record.**  At a record that decides the fold pair,
NO relation with matched columns can pull the exclusion back: the ambiguity is
genuinely resolved, so the obligation fails everywhere. -/
theorem noPullbackOfDecidingRecord.{v, w} {I : Sort v} {O : Sort w} (G : I → O → Prop) (l r : O)
    (matchAt : ∀ i, G i l ↔ G i r) (hit : ∃ i, G i l) :
    ¬ PullsBack G l r srcQ srcT uDecide :=
  fun k => decideNotNone ((siteChain G l r matchAt hit uDecide).mp k)

/-! ## Part 7 — genuine choice at the model: no section restores the Fold's inverse -/

/-- The fold fibre over `y` as a Type-level carrier. -/
def Fibre (y : Part) : Type := {x : Part // foldPart x = y}

/-- A choice functional selects a member of the fold fibre of any source: the
classical section of the Fold. -/
def pick (c : CH) (v : Part) : Part :=
  (c (α := Fibre (foldPart v)) ⟨⟨v, rfl⟩⟩).val

/-- Every pick lies in the right fibre: the section property, carried by the
subtype of the selection itself. -/
theorem pickFold (c : CH) (v : Part) : foldPart (pick c v) = foldPart v :=
  (c (α := Fibre (foldPart v)) ⟨⟨v, rfl⟩⟩).property

/-- The relation of the induced section (v1.2.0): row `i` relates to column
`v` when `i` lies over the same fold value AND the section's choice AT THE
COLUMN `v` is exactly `i`.  The functional is applied at the column variable
itself — the coupling the v1.1.0 audit found missing, in the shape of Smith's
`choicesAt` (`FullColumnTests.lean`, sha256 1638d25d…) rebuilt in the sealed
cluster. -/
def choiceRow (c : CH) (i : Part) (v : Part) : Prop :=
  foldPart i = foldPart v ∧ pick c v = i

/-- The section relation matches the fold pair columns: the sealed fold
equality matches the fibres, and the section read at the column is the same
read on both sides precisely BECAUSE a section of the Fold cannot see which
preimage named the fibre — `pick c quarter` and `pick c threeQuarter` are
the same kernel term over the one fibre `Fiber half`.  The matching runs
through `pick c` applied at the columns; an arbitrary `Part → Part` function
breaks it. -/
theorem choiceMatched (c : CH) :
    ∀ i, choiceRow c i quarter ↔ choiceRow c i threeQuarter :=
  fun i => ⟨fun ⟨h, p⟩ => ⟨h.trans foldPairCollapse, p⟩,
    fun ⟨h, p⟩ => ⟨h.trans foldPairCollapse.symm, p⟩⟩

/-- The lower column is hit by the section's own choice: the chosen element
lies over the column's fold value by `pickFold` and satisfies the section
clause by reflexivity. -/
theorem choiceHit (c : CH) : ∃ i, choiceRow c i quarter :=
  ⟨pick c quarter, pickFold c quarter, rfl⟩

/-- **The choice characterization (unbounded: every section, every record).**
A classical section of the Fold implements the fold-pair exclusion at a record
exactly when the residual reconstruction fails there. -/
theorem choiceCharacterization (c : CH) (u : Exclusions) :
    PullsBack (choiceRow c) quarter threeQuarter srcQ srcT u ↔
      reconstructRemaining foldPairModel obsHalf u = none :=
  siteChain (choiceRow c) quarter threeQuarter (choiceMatched c) (choiceHit c) u

/-- **The choice disproof.**  No choice functional implements the fold-pair
exclusion at the deciding record: choice cannot restore invertibility of the
Fold — the sealed-cluster rebuild of the shape of Smith's
`choicesAt`/`choiceDisproof` (`FoldDisproofs.lean`, sha256 f2f7d082…). -/
theorem choiceDisproof (c : CH) :
    ¬ PullsBack (choiceRow c) quarter threeQuarter srcQ srcT uDecide :=
  fun k => decideNotNone ((choiceCharacterization c uDecide).mp k)

/-- The existential form, mirroring Smith's `choiceDisproof`: there EXISTS no
section whose relation implements the deciding exclusion. -/
theorem choiceDisproofExists :
    ¬ ∃ c : CH, PullsBack (choiceRow c) quarter threeQuarter srcQ srcT uDecide :=
  fun ⟨c, k⟩ => choiceDisproof c k

/-! ## Part 8 — all three axiom sites at the one model (v1.2.0) -/

/-- Under `PE` the fold-value propositions are identified, so equality across
them is a matched relation with a hit. -/
theorem peMatched (hpe : PE) :
    ∀ p : Prop, p = peLower ↔ p = peUpper :=
  fun p => ⟨fun e => e.trans (peIdent hpe), fun e => e.trans (peIdent hpe).symm⟩

theorem peHit : ∃ p : Prop, p = peLower := ⟨peLower, rfl⟩

/-- Under `QS` the reset quotient classes are identified, so equality across
them is a matched relation with a hit. -/
theorem qsMatched (hq : QS resetEq) :
    ∀ q : Quot resetEq, q = Quot.mk resetEq quarter ↔ q = Quot.mk resetEq threeQuarter :=
  fun q => ⟨fun e => e.trans (hq quarter threeQuarter resetCollapse),
    fun e => e.trans (hq quarter threeQuarter resetCollapse).symm⟩

theorem qsHit : ∃ q : Quot resetEq, q = Quot.mk resetEq quarter :=
  ⟨Quot.mk resetEq quarter, rfl⟩

/-- **The three-site unification.**  Under `PE` (at the fold-value columns),
under `QS` (at the reset quotient columns), and at every classical section
`choiceRow c` (at the sealed sources), the exclusion pullback across `srcQ`,
`srcT` holds at a record exactly when the fold-pair model's residual
reconstruction fails there.  All three axiom sites run through the SAME
`reconstructRemaining foldPairModel obsHalf` — the shape of Smith's full
`FoldDisproofs` stack, record-parameterized in the sealed cluster. -/
theorem threeSiteUnification :
    (PE → ∀ u : Exclusions, PullsBack (Eq : Prop → Prop → Prop) peLower peUpper srcQ srcT u ↔
      reconstructRemaining foldPairModel obsHalf u = none) ∧
    (QS resetEq → ∀ u : Exclusions,
      PullsBack (Eq : Quot resetEq → Quot resetEq → Prop)
        (Quot.mk resetEq quarter) (Quot.mk resetEq threeQuarter) srcQ srcT u ↔
      reconstructRemaining foldPairModel obsHalf u = none) ∧
    (∀ c : CH, ∀ u : Exclusions,
      PullsBack (choiceRow c) quarter threeQuarter srcQ srcT u ↔
      reconstructRemaining foldPairModel obsHalf u = none) :=
  ⟨fun hpe u => siteChain (Eq : Prop → Prop → Prop) peLower peUpper (peMatched hpe) peHit u,
   fun hq u => siteChain (Eq : Quot resetEq → Quot resetEq → Prop)
     (Quot.mk resetEq quarter) (Quot.mk resetEq threeQuarter) (qsMatched hq) qsHit u,
   fun c u => choiceCharacterization c u⟩

/-- **The propositional disproof at the model.**  Under `PE` the pullback of
the deciding record fails: `PE` matches the columns, and the running
reconstructor has already resolved the ambiguity. -/
theorem propDisproof :
    ¬ (PE ∧ PullsBack (Eq : Prop → Prop → Prop) peLower peUpper srcQ srcT uDecide) :=
  fun ⟨hpe, k⟩ => decideNotNone ((threeSiteUnification.1 hpe uDecide).mp k)

/-- **The quotient disproof at the model.**  Under `QS` the pullback of the
deciding record fails at the reset quotient columns. -/
theorem quotientDisproof :
    ¬ (QS resetEq ∧ PullsBack (Eq : Quot resetEq → Quot resetEq → Prop)
      (Quot.mk resetEq quarter) (Quot.mk resetEq threeQuarter) srcQ srcT uDecide) :=
  fun ⟨hq, k⟩ => decideNotNone ((threeSiteUnification.2.1 hq uDecide).mp k)

/-- **All three sites, one record, one reconstructor.**  At the deciding
record of the fold-pair model, `PE`, `QS` and `CH` each contradict the
relational exclusion obligation — every disproof ends at
`reconstructRemaining foldPairModel obsHalf uDecide ≠ none`. -/
theorem allThreeSitesAtModel :
    ¬ (PE ∧ PullsBack (Eq : Prop → Prop → Prop) peLower peUpper srcQ srcT uDecide) ∧
    ¬ (QS resetEq ∧ PullsBack (Eq : Quot resetEq → Quot resetEq → Prop)
      (Quot.mk resetEq quarter) (Quot.mk resetEq threeQuarter) srcQ srcT uDecide) ∧
    ¬ ∃ c : CH, PullsBack (choiceRow c) quarter threeQuarter srcQ srcT uDecide :=
  ⟨propDisproof, quotientDisproof, choiceDisproofExists⟩

end SFT.EchoContributions.RelativeAxiomRefutations
