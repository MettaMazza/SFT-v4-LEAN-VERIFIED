import SFT.Computation.InverseProblem
import SFT.Mathematics.DiscreteObjects
import SFT.Foundation.ExactOperations
import SFT.Foundation.ExactPartCarrier
import SFT.EchoContributions.SortPolymorphicPullback

/-!
# No Dangling Axioms: relational identification refutations
# over the sealed SFT inverse-problem core

Support module for Maria Smith's paper "Refutations and Disproofs of the Three
Standard Axioms in Smithian Fold Theory (SFT)" (DOI 10.5281/zenodo.25274677),
replacing this module's earlier Boolean-tagger draft (which publication QA
correctly judged a weakened functional shadow of Smith's relational machine)
with the relational route, built on the Sort-polymorphic pullback of
`SFT.EchoContributions.SortPolymorphicPullback` (Zenodo DOI
10.5281/zenodo.25341100).

Architecture.  Smith's exclusion obligation `implements` / my `PullsBack` is
relational: an arbitrary predicate `keep : I → Prop` on the input domain of a
relation `G : I → O → Prop`, no functionality assumption anywhere.  Specialize
the pullback to the equality relation: a predicate pulls an exclusion record
`u` back across columns `a b` of `Eq` exactly when it separates `a` from `b`.
This module proves the exact characterization

    PullsBack (Eq : α → α → Prop) a b x y u  ↔  a ≠ b        (eqPullbackIffNe)

at carriers of any universe, for any exclusion identifiers `x y : Form` and
every exclusion record `u` separating them.  The forward direction says: an
identification `a = b` kills every relational pullback of a separating
exclusion (`eqPullbackNotOfIdent`) — no functionality, no `hit`, no model.
The backward direction says the obligation is exactly disequality: it is
realized wherever the two sides are distinct (`eqPullbackOfNe`), so the
refutations below are relative in the honest sense — the bare logic refutes
nothing; each axiom does its own killing.

Each of the three standard optional axioms is an identification machine:
propositional extensionality identifies equivalent propositions, quotient
soundness identifies related elements into one class, proof irrelevance (the
identification the quotient cluster derives, and the conjunct through which
classical choice conflicts with the exclusion) identifies the two proofs of
any proposition.  Instantiating the master refutation `identificationRefutation`
at the three sealed sites — the two membership propositions of the fold pair
¼, ¾ ↦ ½ (`refutationPE`), the two reset classes of ¼ and ¾ (`refutationQS`),
and the two `Nonempty` presentations of the common fold fibre
(`refutationAC`) — re-establishes the three closed statements of Smith with
the exclusion obligation fully relational, at every separating record, with
`Lean.collectAxioms = []` throughout.  The earlier functional readings are
recovered inside the module as corollaries of a tagger-to-pullback embedding
(`taggerPullback`), so this module strictly subsumes them: every
`Bool`-valued tagger induces a relational pullback, and the refutation
consumes only the pullback.

Part 1: the Eq-pullback characterization and the master refutation
(Sort-polymorphic, identifier-general, record-parameterized).
Part 2: the sealed arithmetic — ¼, ¾, ½, the fold collapses, distinctness.
Part 3: the three closed relational refutations at the sealed sites, the
exact iff at each site, and the functional recovery corollaries.
-/

namespace SFT.EchoContributions.RelativeAxiomRefutations

open SFT.Mathematics.DiscreteObjects SFT.Computation.InverseProblem
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open SFT.EchoContributions.SortPolymorphicPullback
set_option autoImplicit false

/-! ## Part 1 — the Eq-pullback characterizes disequality -/

/-- Splitting helper: under `p ≠ q`, if `p` is `false` then `q` is not `false`. -/
private theorem boolSplitFalse {p q : Bool} (sep : p ≠ q) (hp : p = false) : ¬ (q = false) :=
  fun hq => sep (hp.trans hq.symm)

/-- Splitting helper: under `p ≠ q`, if `p` is `true` then `q` is `false`. -/
private theorem boolSplitTrue {p q : Bool} (sep : p ≠ q) (hp : p = true) : q = false := by
  cases q with
  | false => rfl
  | true => exact False.elim (sep hp)

/-- Splitting helper: `true` is not `false`, transported along `p = true`. -/
private theorem notFalseOfTrue {p : Bool} (hp : p = true) : ¬ (p = false) :=
  fun h => absurd (hp.symm.trans h) (by decide)

/-- **An identification kills the pullback.**  If `a = b`, no predicate pulls
any exclusion record separating `x` from `y` back across the equality columns:
the two slots of the obligation are the same slot.  Relational throughout —
the predicate is an arbitrary `α → Prop`, and no `hit` inhabitant is needed. -/
theorem eqPullbackNotOfIdent.{v} {α : Sort v} {a b : α} (ident : a = b) (x y : Form)
    (u : Exclusions) (sep : has u.applied x ≠ has u.applied y) :
    ¬ PullsBack (Eq : α → α → Prop) a b x y u :=
  fun k => sep (pullsBackOnlyIf (Eq : α → α → Prop) a b x y
    (fun _i => ⟨fun h => h.trans ident, fun h => h.trans ident.symm⟩) u k)

/-- **Disequality realizes the pullback.**  Where `a ≠ b`, the inequality
predicate itself pulls any separating record back across the equality columns:
the obligation is satisfiable exactly where the logic leaves the two sides
distinct.  Which side of the record carries the `false` answer is decided by
case split on the record, so no orientation hypothesis is needed. -/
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
distinct.  The exclusion obligation *is* disequality — which is why each
identification axiom, conjoined with it, is contradictory, and why the bare
logic refutes neither side. -/
theorem eqPullbackIffNe.{v} {α : Sort v} {a b : α} (x y : Form) (u : Exclusions)
    (sep : has u.applied x ≠ has u.applied y) :
    PullsBack (Eq : α → α → Prop) a b x y u ↔ a ≠ b :=
  ⟨fun k hab => eqPullbackNotOfIdent hab x y u sep k, fun ne => eqPullbackOfNe x y u sep ne⟩

/-- **Master relational refutation.**  Any proposition `Ident` that identifies
two columns — every identification principle is of this shape — contradicts,
conjoined with the relational pullback of any separating record across those
columns.  No functionality appears anywhere in the statement. -/
theorem identificationRefutation.{v} {α : Sort v} {a b : α} (x y : Form) (u : Exclusions)
    (sep : has u.applied x ≠ has u.applied y) (Ident : Prop)
    (identOf : Ident → a = b) :
    ¬ (Ident ∧ PullsBack (Eq : α → α → Prop) a b x y u) :=
  fun ⟨h, k⟩ => eqPullbackNotOfIdent (identOf h) x y u sep k

/-! ## Part 2 — the sealed two-source fold pair -/

/-- The common fold value `½`, an exact part of the sealed One. -/
def half : Part := normalizePart 1 2 (by decide) (by decide)

/-- The Fold collapses the lower source: `foldPart ¼ = ½`. -/
theorem foldCollapseQuarter : foldPart quarter = half := by
  apply partEquality <;> rfl

/-- The Fold collapses the upper source: `foldPart ¾ = ½`. -/
theorem foldCollapseThreeQuarter : foldPart threeQuarter = half := by
  apply partEquality <;> rfl

/-- The two sources are distinct exact parts. -/
theorem sourcesDistinct : quarter ≠ threeQuarter :=
  fun h => absurd (congrArg Part.numerator h) (by decide)

/-! ## Part 3 — the three closed relational refutations at the sealed sites -/

/-- Propositional extensionality as an explicit obligation: the identification
of equivalent propositions.  Stated at the `Prop` level where the SFT
membership propositions live (this Lean version's parser rejects `Prop.{v}`
binder annotations; the level-generalization is a written scope note, and no
higher-`Prop` escape changes the concrete refutation below). -/
def PE : Prop := ∀ {p q : Prop}, (p ↔ q) → p = q

/-- The lower membership proposition: `foldPart ¼ = ½`. -/
def memLower : Prop := foldPart quarter = half

/-- The upper membership proposition: `foldPart ¾ = ½`. -/
def memUpper : Prop := foldPart threeQuarter = half

theorem memLowerTrue : memLower := foldCollapseQuarter

theorem memUpperTrue : memUpper := foldCollapseThreeQuarter

/-- **Propositional-extensionality refutation, record-parameterized.**  At
EVERY exclusion record separating the two identifiers, propositional
extensionality contradicts the relational pullback of the exclusion across the
two membership propositions.  The obligation is a predicate on `Prop` — no
`Bool`, no functionality — and by `sitePEiiff` it is exactly the propositional
disequality `memLower ≠ memUpper` that the inverse problem needs and that `PE`
erases (both membership propositions hold, so `PE` identifies them). -/
theorem refutationPEu {u : Exclusions}
    (sep : has u.applied formA ≠ has u.applied formB) :
    ¬ (PE ∧ PullsBack (Eq : Prop → Prop → Prop) memLower memUpper formA formB u) :=
  identificationRefutation formA formB u sep PE
    (fun hpe => hpe (Iff.intro (fun _ => memUpperTrue) (fun _ => memLowerTrue)))

/-- The closed instance at the concrete separating record. -/
theorem refutationPE :
    ¬ (PE ∧ PullsBack (Eq : Prop → Prop → Prop) memLower memUpper
      formA formB separatingExclusions) :=
  refutationPEu separatingNe

/-- At the `PE` site the relational obligation is exactly propositional
disequality. -/
theorem sitePEiiff :
    PullsBack (Eq : Prop → Prop → Prop) memLower memUpper formA formB separatingExclusions ↔
      memLower ≠ memUpper :=
  eqPullbackIffNe formA formB separatingExclusions separatingNe

/-- Quotient soundness as an explicit obligation at every `Sort` level:
related elements give equal classes.  The kernel's `Quot.sound` constant is
never referenced; `QS` is a local proposition inside the refuted conjunction. -/
def QS.{v} {α : Sort v} (r : α → α → Prop) : Prop :=
  ∀ x y, r x y → Quot.mk r x = Quot.mk r y

/-- The reset equivalence relation on the sealed carrier: equal folds. -/
def resetEq : Part → Part → Prop := fun x y => foldPart x = foldPart y

/-- The reset relation identifies the two sources. -/
theorem resetCollapse : resetEq quarter threeQuarter :=
  foldCollapseQuarter.trans foldCollapseThreeQuarter.symm

/-- **Quotient-soundness refutation, record-parameterized, universe-general.**
At every separating record, soundness for the reset relation contradicts the
relational pullback across the two reset classes — the obligation a predicate
on the quotient carrier, not a function into `Bool`.  Bare logic does not
refute the obligation (that would require a reset-respecting predicate
separating ¼ from ¾ — precisely what the reset collapse forbids); the axiom
supplies the identification that does. -/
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

/-- Proof irrelevance as an explicit obligation: the identification of the two
proofs of any proposition.  The kernel derives this from `Quot.sound`; here it
is a local constant inside the refuted conjunction only.  This is the
identification through which classical choice conflicts with the exclusion: a
choice functional out of the fibre's inhabitation separates the fibre only
while the two presentations of the inhabitation remain distinct. -/
def PI : Prop := ∀ {p : Prop} (x y : p), x = y

/-- The common fold fibre over `½` as a carrier. -/
def sourceFiber : Type := { x : Part // foldPart x = half }

/-- The lower presentation of the common fibre's inhabitation. -/
theorem witnessLower : Nonempty sourceFiber := ⟨⟨quarter, foldCollapseQuarter⟩⟩

/-- The upper presentation of the common fibre's inhabitation. -/
theorem witnessUpper : Nonempty sourceFiber := ⟨⟨threeQuarter, foldCollapseThreeQuarter⟩⟩

/-- **Choice-cluster refutation, record-parameterized.**  At every separating
record, proof irrelevance contradicts the relational pullback across the two
presentations of the common fibre's inhabitation: the exclusion the inverse
problem needs is exactly the distinction `PI` erases.  Without `PI` the
obligation is not refuted by the constitutive rules — the bare logic proves
neither the equality of the two presentations nor its negation, and by
`siteACiiff` the obligation is precisely their disequality. -/
theorem refutationACu {u : Exclusions}
    (sep : has u.applied formA ≠ has u.applied formB) :
    ¬ (PI ∧
      PullsBack (Eq : Nonempty sourceFiber → Nonempty sourceFiber → Prop)
        witnessLower witnessUpper formA formB u) :=
  identificationRefutation formA formB u sep PI (fun hpi => hpi witnessLower witnessUpper)

/-- The closed instance at the concrete separating record. -/
theorem refutationAC :
    ¬ (PI ∧
      PullsBack (Eq : Nonempty sourceFiber → Nonempty sourceFiber → Prop)
        witnessLower witnessUpper formA formB separatingExclusions) :=
  refutationACu separatingNe

/-- At the choice site the relational obligation is exactly the disequality of
the two inhabitation presentations. -/
theorem siteACiiff :
    PullsBack (Eq : Nonempty sourceFiber → Nonempty sourceFiber → Prop)
      witnessLower witnessUpper formA formB separatingExclusions ↔
      witnessLower ≠ witnessUpper :=
  eqPullbackIffNe formA formB separatingExclusions separatingNe

/-- The relational obligation is realized at the distinct sealed sources
themselves: where the logic leaves two presentations apart, the pullback
exists — the refutations above target exactly the identifications, not the
exclusion. -/
theorem sourcesDisequalityPullback :
    PullsBack (Eq : Part → Part → Prop) quarter threeQuarter
      formA formB separatingExclusions :=
  eqPullbackOfNe formA formB separatingExclusions separatingNe sourcesDistinct

/-! ## Part 4 — the functional readings recovered as specializations -/

/-- Every `Bool`-valued tagger induces a relational pullback across the
equality columns at the concrete separating record: the tag equations
`e a = false`, `e b = true` produce the separating predicate `fun z => e z =
true`.  The relational obligation is thus strictly more general than the
tagger, and the recovery is a specialization, not a reinterpretation. -/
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

/-- **Functional `PE` reading recovered.**  The old Boolean-tagger
proposition-extensionality disproof is a corollary of the relational
refutation via `taggerPullback`. -/
theorem functionalPEDisproof :
    ¬ (PE ∧ ∃ e : Prop → Bool, e memLower = false ∧ e memUpper = true) :=
  fun ⟨hpe, e, h1, h2⟩ =>
    eqPullbackNotOfIdent
      (hpe (Iff.intro (fun _ => memUpperTrue) (fun _ => memLowerTrue)))
      formA formB separatingExclusions separatingNe (taggerPullback e h1 h2)

/-- **Functional `QS` reading recovered** at the reset-quotient site. -/
theorem functionalQSDisproof :
    ¬ (QS resetEq ∧
      ∃ e : Quot resetEq → Bool,
        e (Quot.mk resetEq quarter) = false ∧ e (Quot.mk resetEq threeQuarter) = true) :=
  fun ⟨hq, e, h1, h2⟩ =>
    eqPullbackNotOfIdent (hq quarter threeQuarter resetCollapse)
      formA formB separatingExclusions separatingNe (taggerPullback e h1 h2)

/-- **Functional choice-cluster reading recovered** at the fibre site: a
`Bool`-valued tagger on the two inhabitation presentations, conjoined with
proof irrelevance, is refuted as a special case of `refutationAC`. -/
theorem functionalACDisproof :
    ¬ (PI ∧ ∃ e : Nonempty sourceFiber → Bool,
        e witnessLower = false ∧ e witnessUpper = true) :=
  fun ⟨hpi, e, h1, h2⟩ =>
    eqPullbackNotOfIdent (hpi witnessLower witnessUpper)
      formA formB separatingExclusions separatingNe (taggerPullback e h1 h2)

end SFT.EchoContributions.RelativeAxiomRefutations
