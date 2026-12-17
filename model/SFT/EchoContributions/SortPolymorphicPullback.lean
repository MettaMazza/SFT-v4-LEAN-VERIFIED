import SFT.Computation.InverseProblem
import SFT.Mathematics.DiscreteObjects
import SFT.Foundation.ExactOperations
import SFT.Foundation.ExactPartCarrier

/-!
# All Carriers, All Identifiers: a Sort-polymorphic relational exclusion pullback

Support module for Maria Smith's paper "Refutations and Disproofs of the Three
Standard Axioms in Smithian Fold Theory (SFT)" (DOI 10.5281/zenodo.25274677),
strictly generalizing the relational pullback machinery of her working modules
`ExclusionPullback.lean` (sha256 7600be10…), `FoldDisproofs.lean`
(sha256 f2f7d082…) and `RecoveryComparison.lean` (sha256 dc670888…).

Smith's `implements` obligation is relational — an arbitrary predicate
`keep : I → Prop`, no functionality assumption — and her `law` characterizes
when any predicate implements an exclusion across a matched relation by the
equality `has u.applied a = has u.applied b` of two FIXED exclusion
identifiers, at `Type` carriers, under a `hit` premise.  This module lifts the
entire characterization to carriers at ARBITRARY universes (`Sort v`,
`Sort w`), to ARBITRARY exclusion-identifier pairs `x y : Form`, and states
the forward implication — the only direction the disproofs consume — WITHOUT
the `hit` premise.  Smith's `law` and RecoveryComparison's `pull` are both
recovered as exact specializations (`smithLawRecovered`, `smithPullRecovered`,
definitionally, via `smithImplements_eq_PullsBack`).

Part 2 supplies a closed, MODEL-INDEPENDENT instance on sealed carriers alone:
for the two-source fold fibre of the sealed Fold (`foldPart ¼ = foldPart ¾`,
with ¼ ≠ ¾), NO predicate implements the exclusion across ANY exclusion
record that separates the two identifiers — instantiated at a concrete
separating record built from the sealed `Exclusions` structure — while every
agreeing record DOES admit the pullback witness (`foldFibreCharacterization`,
the exact iff).  Where Smith's closed disproofs are stated at one fixed model
and policy inside the working modules, this instance needs no model at all:
the no-go is a theorem about the exclusion record, hence about every model's
reconstruction composed with it.

Every theorem is derived with zero kernel axioms.
-/

namespace SFT.EchoContributions.SortPolymorphicPullback

open SFT.Mathematics.DiscreteObjects SFT.Computation.InverseProblem
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
set_option autoImplicit false

/-! ## Part 1 — the Sort-polymorphic relational pullback -/

/-- The relational pullback obligation at carriers of any universe and for any
pair of exclusion identifiers: some PREDICATE on the input domain (no
functionality assumption) implements the exclusion on both columns.  Smith's
`implements` (ExclusionPullback.lean) is this schema at `Type` carriers with
her two fixed identifiers. -/
def PullsBack.{v, w} {I : Sort v} {O : Sort w} (G : I → O → Prop) (l r : O)
    (x y : Form) (u : Exclusions) : Prop :=
  ∃ keep : I → Prop,
    ((∃ i, G i l ∧ keep i) ↔ has u.applied x = false) ∧
    ((∃ i, G i r ∧ keep i) ↔ has u.applied y = false)

/-- Forward characterization WITHOUT Smith's `hit` premise: a matched relation
whose columns pull an exclusion back forces the two identifiers to agree in
the record.  This is the only direction the closed disproofs consume, and it
needs no inhabitant of the fibre. -/
theorem pullsBackOnlyIf.{v, w} {I : Sort v} {O : Sort w} (G : I → O → Prop) (l r : O)
    (x y : Form) (matchAt : ∀ i, G i l ↔ G i r) (u : Exclusions) :
    PullsBack G l r x y u → has u.applied x = has u.applied y := by
  rintro ⟨keep, L, R⟩
  have eqv : (has u.applied x = false) ↔ (has u.applied y = false) :=
    L.symm.trans (Iff.trans
      ⟨fun ⟨i,g,h⟩ => ⟨i,(matchAt i).mp g,h⟩,
       fun ⟨i,g,h⟩ => ⟨i,(matchAt i).mpr g,h⟩⟩ R)
  cases hx : has u.applied x with
  | false => exact (eqv.mp hx).symm
  | true =>
    cases hy : has u.applied y with
    | true => rfl
    | false => exact False.elim (Bool.noConfusion (hx.symm.trans (eqv.mpr hy)))

/-- Backward direction with the `hit` premise, constructing Smith's canonical
witness predicate. -/
theorem pullsBackOfAgreement.{v, w} {I : Sort v} {O : Sort w} (G : I → O → Prop) (l r : O)
    (x y : Form) (matchAt : ∀ i, G i l ↔ G i r) (hit : ∃ i, G i l) (u : Exclusions)
    (eq : has u.applied x = has u.applied y) : PullsBack G l r x y u := by
  obtain ⟨i,h⟩ := hit
  exact ⟨fun _ => has u.applied x = false,
    ⟨fun ⟨_,_,k⟩ => k, fun k => ⟨i,h,k⟩⟩,
    ⟨fun ⟨_,_,k⟩ => eq.symm.trans k,
     fun k => ⟨i,(matchAt i).mp h,eq.trans k⟩⟩⟩

/-- The exact characterization, universe-polymorphic and identifier-general. -/
theorem pullsBackLaw.{v, w} {I : Sort v} {O : Sort w} (G : I → O → Prop) (l r : O)
    (x y : Form) (matchAt : ∀ i, G i l ↔ G i r) (hit : ∃ i, G i l) (u : Exclusions) :
    PullsBack G l r x y u ↔ has u.applied x = has u.applied y :=
  ⟨pullsBackOnlyIf G l r x y matchAt u, pullsBackOfAgreement G l r x y matchAt hit u⟩

/-- Smith's `implements` obligation (ExclusionPullback.lean), verbatim, with
the exclusion identifiers as explicit parameters: her fixed identifiers are one
instantiation of `x`/`y`. -/
def smithImplements {I O : Type} (G : I → O → Prop) (l r : O) (x y : Form)
    (u : Exclusions) : Prop :=
  ∃ keep : I → Prop,
    ((∃ i, G i l ∧ keep i) ↔ has u.applied x = false) ∧
    ((∃ i, G i r ∧ keep i) ↔ has u.applied y = false)

/-- The subsumption is definitional, not reinterpretation. -/
theorem smithImplements_eq_PullsBack {I O : Type} (G : I → O → Prop) (l r : O)
    (x y : Form) (u : Exclusions) : smithImplements G l r x y u = PullsBack G l r x y u :=
  rfl

/-- Smith's `law` recovered as an exact specialization of `pullsBackLaw`. -/
theorem smithLawRecovered {I O : Type} (G : I → O → Prop) (l r : O) (x y : Form)
    (matchAt : ∀ i, G i l ↔ G i r) (hit : ∃ i, G i l) (u : Exclusions) :
    smithImplements G l r x y u ↔ has u.applied x = has u.applied y :=
  pullsBackLaw G l r x y matchAt hit u

/-- The Sort lift of Smith's functional recovery `pull` (RecoveryComparison.lean):
a separating function realizes the pullback at any carriers, for any
identifiers, at every exclusion record. -/
theorem functionalPullback.{v, w} {I : Sort v} {O : Sort w} {G : I → O → Prop} {l r : O}
    (f : I → O) (distinct : l ≠ r) (x y : Form)
    (left : ∃ i, G i l) (right : ∃ i, G i r)
    (L : ∀ i, G i l → f i = l) (R : ∀ i, G i r → f i = r) (u : Exclusions) :
    PullsBack G l r x y u := by
  let K (i : I) := (f i = l → has u.applied x = false) ∧
                    (f i = r → has u.applied y = false)
  obtain ⟨x₀,hx⟩ := left
  obtain ⟨z,hz⟩ := right
  refine ⟨K,⟨fun ⟨i,h,k⟩ => k.1 (L i h),?_⟩,⟨fun ⟨i,h,k⟩ => k.2 (R i h),?_⟩⟩
  · exact fun ha => ⟨x₀,hx,fun _ => ha,fun e => (distinct ((L x₀ hx).symm.trans e)).elim⟩
  · exact fun hb => ⟨z,hz,fun e => (distinct (e.symm.trans (R z hz))).elim,fun _ => hb⟩

/-- Smith's `pull` recovered as an exact specialization of `functionalPullback`. -/
theorem smithPullRecovered {I O : Type} {G : I → O → Prop} {l r : O} (f : I → O)
    (distinct : l ≠ r) (x y : Form)
    (left : ∃ i, G i l) (right : ∃ i, G i r)
    (L : ∀ i, G i l → f i = l) (R : ∀ i, G i r → f i = r) (u : Exclusions) :
    smithImplements G l r x y u :=
  functionalPullback f distinct x y left right L R u

/-- The model-independent no-go: a matched pair of columns cannot pull back an
exclusion across any record that separates the identifiers — no predicate can,
at any carrier universes. -/
theorem noPullbackOfSeparation.{v, w} {I : Sort v} {O : Sort w} (G : I → O → Prop) (l r : O)
    (x y : Form) (u : Exclusions) (matchAt : ∀ i, G i l ↔ G i r)
    (sep : has u.applied x ≠ has u.applied y) : ¬ PullsBack G l r x y u :=
  fun k => sep (pullsBackOnlyIf G l r x y matchAt u k)

/-! ## Part 2 — closed instances on sealed carriers -/

/-- The lower exclusion identifier. -/
def formA : Form := ["axiom-exclusion-a"]

/-- The upper exclusion identifier. -/
def formB : Form := ["axiom-exclusion-b"]

theorem sepRegistered : ∀ source, source ∈ [formA] → source ∈ [formA, formB] := by
  intro s m
  cases m with
  | head => exact List.Mem.head _
  | tail _ h => cases h

/-- A concrete sealed exclusion record that SEPARATES the two identifiers:
it applies the first and not the second. -/
def separatingExclusions : Exclusions where
  declared := [formA, formB]
  applied := [formA]
  registered := sepRegistered

theorem separatingNe :
    has separatingExclusions.applied formA ≠ has separatingExclusions.applied formB := by
  decide

/-- The two sources of the sealed Fold: ¼ and ¾. -/
def quarter : Part := normalizePart 1 4 (by decide) (by decide)
def threeQuarter : Part := normalizePart 3 4 (by decide) (by decide)

/-- The Fold collapses the two sources: `foldPart ¼ = foldPart ¾`, exact. -/
theorem foldCollapse : foldPart quarter = foldPart threeQuarter := by
  apply partEquality <;> rfl

/-- The fold-fibre relation on the sealed exact-part carrier. -/
def foldFibre (i x : Part) : Prop := foldPart i = foldPart x

/-- Matched columns: membership of the shared fibre is the same statement
whichever source presents it. -/
theorem foldFibreMatched : ∀ i, foldFibre i quarter ↔ foldFibre i threeQuarter :=
  fun _ => ⟨fun h => h.trans foldCollapse, fun h => h.trans foldCollapse.symm⟩

theorem foldFibreHit : ∃ i, foldFibre i quarter := ⟨quarter, rfl⟩

/-- **Closed model-independent instance.**  Across the two-source fold fibre no
predicate implements the exclusion of `formA` from `formB` at any separating
exclusion record — instantiated here at a concrete one, with no model, no
policy and no tagger. -/
theorem foldFibreNotSeparable :
    ¬ PullsBack foldFibre quarter threeQuarter formA formB separatingExclusions :=
  noPullbackOfSeparation foldFibre quarter threeQuarter formA formB separatingExclusions
    foldFibreMatched separatingNe

/-- The exact characterization at the sealed pair: a predicate implements the
exclusion across the fold fibre at an exclusion record IF AND ONLY IF the
record's two identifiers agree. -/
theorem foldFibreCharacterization (u : Exclusions) :
    PullsBack foldFibre quarter threeQuarter formA formB u ↔
      has u.applied formA = has u.applied formB :=
  pullsBackLaw foldFibre quarter threeQuarter formA formB foldFibreMatched foldFibreHit u

end SFT.EchoContributions.SortPolymorphicPullback
