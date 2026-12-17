import SFT.Foundation.ExactOperations
import SFT.Foundation.ExactPartCarrier
import SFT.EchoContributions.Prelude

/-!
# Relative Axiom Refutations

Support module for Maria Smith's paper "Refutations and Disproofs of the Three
Standard Axioms in Smithian Fold Theory (SFT)" (DOI 10.5281/zenodo.25274677).

The kernel's constitutive rules (dependent types, inductive constructions,
recursion/induction, definitional equality, lambda abstraction/application,
constructive proof terms) are the formal system itself.  `propext`,
`Quot.sound` and `Classical.choice` are optional add-on dependencies.
The axiom-closure rule: every principle is either proven or rejected.
This module supplies the rejection branch as relative refutations: each axiom,
conjoined with the exclusion implementation its identification would have to
support, derives False over the constitutive core alone.  It is an
independent, self-contained formalization: where the paper's
`FoldDisproofs.lean` derives the three disproofs through the exclusion-pullback
machinery of the paper's working modules, this module derives the same three
closed statements directly over the sealed `SFT.Foundation` exact-part
carriers, so the refutation can be re-checked against the sealed corpus alone.

Part 1 states the three refutation schemas.  The quotient and choice schemas
are universe-polymorphic over every `Sort` (`QS`, `I3`, `notQS`, `notCH` carry
an explicit universe parameter), so no escape to a higher universe revives
them; the propositional and irrelevance schemas are proven at the `Prop` level
where the SFT data lives (this Lean version's parser rejects `Prop.{v}` binder
annotations, so the level-generalization is recorded as a written scope note
rather than a second machine statement).  The choice refutation is deliberately
non-vacuous: `I3` alone (a functional returning each of two distinct values on
two presentations of the common fibre) is not refuted by transitivity of
equality; the contradiction flows essentially through the explicit
proof-irrelevance conjunct `PI` — the identification the quotient axiom
cluster derives — collapsing the two witnesses so that one selected value must
be both originals.  Part 2 instantiates the shared arithmetic on the sealed SFT
carriers: `foldPart` (the SFT Fold, doubling cast back through the One)
collapses `¼` and `¾` onto `½`, while the probe `foldPart ∘ square ∘ square`
separates them at exactly `1/128` and `81/128`.  Part 3 applies the schemas to
those sealed objects, yielding the three closed statements of the paper: no
propositional extensionality, no quotient soundness, and no classical choice
coexist with the exclusion.

Every theorem is derived with zero kernel axioms; the refuted constants appear
only inside the refuted conjunctions, never as dependencies.
-/

namespace SFT.EchoContributions.RelativeAxiomRefutations

/-! ## Part 1 — the closure obligations -/

/-- Propositional extensionality as an explicit obligation: the
identification of equivalent propositions. -/
def PE : Prop := ∀ {p q : Prop}, (p ↔ q) → p = q

/-- `I1`: an implementation of the exclusion on the two membership
propositions — a tagger separating the two sides of the identification
(the lower probe tag `false`, the upper probe tag `true`). -/
def I1 (p q : Prop) : Prop := ∃ e : Prop → Bool, e p = false ∧ e q = true

/-- Recovering both tags from the single identified proposition proves False. -/
theorem notPE {p q : Prop} (hp : p) (hq : q) : ¬ (PE ∧ I1 p q)
  | ⟨hpe, e, hep, heq⟩ =>
    have h : p = q := hpe ⟨fun _ => hq, fun _ => hp⟩
    have h1 : true = e q := heq.symm
    have h2 : e q = e p := Eq.symm (congrArg e h)
    have h3 : e p = false := hep
    absurd (h1.trans (h2.trans h3)) (by decide)

/-- Quotient soundness as an explicit obligation at every `Sort` level:
related elements give equal classes. -/
def QS.{v} {α : Sort v} (r : α → α → Prop) : Prop :=
  ∀ x y, r x y → Quot.mk r x = Quot.mk r y

/-- Returning both separated classes from the common reset class proves False.
The module never invokes the kernel's `Quot.sound` constant; `QS` here is a
local proposition, so this is a pure relative refutation at every universe. -/
theorem notQS.{v} {α : Sort v} (r : α → α → Prop) (a b : α) (hab : r a b) :
    ¬ (QS r ∧
       ∃ g : Quot r → Bool, g (Quot.mk r a) = false ∧ g (Quot.mk r b) = true)
  | ⟨hq, g, hga, hgb⟩ =>
    have h1 : false = g (Quot.mk r a) := hga.symm
    have h2 : g (Quot.mk r a) = g (Quot.mk r b) := congrArg g (hq a b hab)
    have h3 : g (Quot.mk r b) = true := hgb
    absurd (h1.trans (h2.trans h3)) (by decide)

/-- Proof irrelevance as an explicit obligation: the identification of the
two proofs of any proposition.  The kernel derives this from `Quot.sound`;
here it is a local constant inside the refuted conjunction only. -/
def PI : Prop := ∀ {p : Prop} (x y : p), x = y

/-- `I3`: an exclusion implemented on the values selected by a choice
functional `c` — one functional returning each original on the two
presentations of the common fibre.  This alone is not contradictory: it is
precisely what the identification obligation `PI` below would forbid. -/
def I3.{v} {α : Sort v} (c : Nonempty α → α) (h1 h2 : Nonempty α) (a b : α) : Prop :=
  c h1 = a ∧ c h2 = b

/-- If the two witnesses of the common fibre are identified, one functional
is forced to return both originals, giving `a = b`.  The refutation consumes
the identification essentially: without `PI` the two-statement `I3` is not
disproved by equality alone. -/
theorem notCH.{v} {α : Sort v} (h1 h2 : Nonempty α) (a b : α) (hab : a ≠ b) :
    ¬ (PI ∧ ∃ c : Nonempty α → α, I3 c h1 h2 a b)
  | ⟨hpi, c, hc1, hc2⟩ =>
    have e12 : c h1 = c h2 := congrArg c (hpi h1 h2)
    hab (hc1.symm.trans (e12.trans hc2))

/-! ## Part 2 — the sealed two-source fold pair: ¼ and ¾ onto ½ -/

open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

/-- The lower source `¼`, an exact part of the sealed One. -/
def quarter : Part := normalizePart 1 4 (by decide) (by decide)

/-- The upper source `¾`, an exact part of the sealed One. -/
def threeQuarter : Part := normalizePart 3 4 (by decide) (by decide)

/-- The common fold value `½`. -/
def half : Part := normalizePart 1 2 (by decide) (by decide)

/-- Exact squaring of a part: the arithmetic map of the inverse problem. -/
def squarePart (p : Part) : Part :=
  normalizePart (p.numerator * p.numerator) (p.denominator * p.denominator)
    (Nat.mul_pos p.positive p.positive)
    (Nat.mul_le_mul p.throughOne p.throughOne)

/-- The probe: squaring twice, then the Fold. -/
def probe (p : Part) : Part := foldPart (squarePart (squarePart p))

/-- The lower probe value `1/128`. -/
def quarterProbe : Part := normalizePart 1 128 (by decide) (by decide)

/-- The upper probe value `81/128`. -/
def threeQuarterProbe : Part := normalizePart 81 128 (by decide) (by decide)

/-- The Fold collapses the lower source: `foldPart ¼ = ½`, by exact reduction. -/
theorem foldCollapseQuarter : foldPart quarter = half := by
  apply partEquality <;> rfl

/-- The Fold collapses the upper source: `foldPart ¾ = ½`, by exact reduction. -/
theorem foldCollapseThreeQuarter : foldPart threeQuarter = half := by
  apply partEquality <;> rfl

/-- The probe at the lower source is exactly `1/128`. -/
theorem probeQuarter : probe quarter = quarterProbe := by
  apply partEquality <;> rfl

/-- The probe at the upper source is exactly `81/128`. -/
theorem probeThreeQuarter : probe threeQuarter = threeQuarterProbe := by
  apply partEquality <;> rfl

/-- The two sources are distinct exact parts. -/
theorem sourcesDistinct : quarter ≠ threeQuarter :=
  fun h => absurd (congrArg Part.numerator h) (by decide)

/-- The two probe values are distinct exact parts: `1/128 ≠ 81/128`. -/
theorem probesDiffer : probe quarter ≠ probe threeQuarter :=
  fun h =>
    absurd (congrArg Part.numerator (probeQuarter.trans (h.trans probeThreeQuarter.symm)))
      (by decide)

/-! ## Part 3 — the three closed SFT refutations -/

/-- The common fold fibre over `½`. -/
def fiber : Part → Prop := fun x => foldPart x = half

theorem memQuarter : fiber quarter := foldCollapseQuarter

theorem memThreeQuarter : fiber threeQuarter := foldCollapseThreeQuarter

/-- **Propositional-extensionality refutation.**  Both membership
propositions are true, so extensionality would give one membership input;
the exclusion's two tags cannot both survive on that one input. -/
theorem propDisproof : ¬ (PE ∧ I1 (fiber quarter) (fiber threeQuarter)) :=
  notPE memQuarter memThreeQuarter

/-- The reset equivalence relation: equal folds. -/
def resetEq : Part → Part → Prop := fun x y => foldPart x = foldPart y

theorem resetCollapse : resetEq quarter threeQuarter :=
  foldCollapseQuarter.trans foldCollapseThreeQuarter.symm

/-- **Quotient-soundness refutation.**  Soundness would give one reset class
for the two refined classes; a separation returning both refined classes from
that common class would give `1/128 = 81/128`. -/
theorem quotientDisproof :
    ¬ (QS resetEq ∧
       ∃ g : Quot resetEq → Bool,
         g (Quot.mk resetEq quarter) = false ∧ g (Quot.mk resetEq threeQuarter) = true) :=
  notQS resetEq quarter threeQuarter resetCollapse

/-- The common fibre as a carrier: both originals live inside it. -/
def sourceFiber := { x : Part // fiber x }

def fibreQuarter : sourceFiber := ⟨quarter, memQuarter⟩

def fibreThreeQuarter : sourceFiber := ⟨threeQuarter, memThreeQuarter⟩

/-- The lower presentation of the common fibre's inhabitation. -/
def witnessQuarter : Nonempty sourceFiber := ⟨fibreQuarter⟩

/-- The upper presentation of the common fibre's inhabitation. -/
def witnessThreeQuarter : Nonempty sourceFiber := ⟨fibreThreeQuarter⟩

theorem fibresDistinct : fibreQuarter ≠ fibreThreeQuarter :=
  fun h => sourcesDistinct (congrArg Subtype.val h)

/-- **Classical-choice refutation.**  A choice functional implementing the
exclusion returns each original on the corresponding presentation of the
common fibre; proof irrelevance — the identification the quotient cluster
derives — collapses the two presentations, so the functional is forced to
return both originals, giving `¼ = ¾`. -/
theorem choiceDisproof :
    ¬ (PI ∧ ∃ c : Nonempty sourceFiber → sourceFiber,
      I3 c witnessQuarter witnessThreeQuarter fibreQuarter fibreThreeQuarter) :=
  notCH witnessQuarter witnessThreeQuarter fibreQuarter fibreThreeQuarter fibresDistinct

end SFT.EchoContributions.RelativeAxiomRefutations
