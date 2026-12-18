import SFT.Computation.InverseProblem
import SFT.Mathematics.DiscreteObjects
import SFT.Foundation.ExactOperations
import SFT.Foundation.ExactPartCarrier
import SFT.EchoContributions.SortPolymorphicPullback

/-!
# The Multi-Column Exclusion Pullback: `Fin n` Columns, Exact Hit Accounting,
# Binary-to-`n` Growth and Recovery, and a Closed Three-Column Fold-Fibre Instance

Extends the author's `SFT.EchoContributions.SortPolymorphicPullback`
(DOI 10.5281/zenodo.25382156) to ARBITRARILY MANY columns: sources `os : Fin n → O`,
exclusion identifiers `xs : Fin n → Form`, carriers at any two universes.  `PullsBackN`
demands a single predicate tagging the fibre over each source exactly when the record has
not applied the corresponding identifier.

Results: the forward law `pullsBackNPairOnlyIf` / `pullsBackNAllAgree` holds with NO
fibre-inhabitant premise; the backward law `pullsBackNOfAgreement` needs inhabitants ONLY
at the columns the record REJECTS (the first exact accounting of where Smith's `hit`
premise is actually consumed); the exact iff `pullsBackNLaw`; the model-independent no-go
`noPullbackNOfSeparation` at any separating identifier pair; EXACT recovery both ways —
every `n`-column pullback specializes to Smith's binary `PullsBack`
(`pullsBackNImpliesPair`) and, under matched columns and record agreement, a single
binary pullback GROWS to all `n` columns (`pullsBackNOfPairAndAgreement`), with
`PullsBackN` at `n = 2` equivalent to the binary obligation
(`pullsBackN2_iff_PullsBack`).

The sealed Fold is at most 2-to-1 on exact parts (`¼, ¾ ↦ ½`), so a three-element shared
fold fibre does not exist on the bare carrier; the closed instance therefore places THREE
distinct columns `(¼, tt), (¾, tt), (¼, ff)` on the single sealed two-source fibre via a
trivial presentation label, against THREE identifiers `formA, formB, formC`.  At the
record `tripleRecord` applying only `formA`: no predicate implements the three-way
exclusion (`tripleNotSeparable`), yet the SAME record ADMITS the binary pullback across
the agreeing pair of columns (`triplePairBCAdmits`); the empty record admits the full
three-way obligation using the fibre inhabitants (`admitNil`), the full record admits it
with no inhabitant used at all (`admitFull`), and a second separating record is refuted
(`denyAB`) — pinning the exact iff law at `n = 3` from both sides.

Every theorem is derived with zero kernel axioms.
-/

namespace SFT.EchoContributions.MultiColumnExclusion

open SFT.Mathematics.DiscreteObjects SFT.Computation.InverseProblem
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open SFT.EchoContributions.SortPolymorphicPullback
set_option autoImplicit false

/-! ## Part 1 — the multi-column pullback and its laws -/

/-- The `n`-column relational exclusion pullback: one predicate on the input domain
tags the fibre over `os k` exactly when the record has not applied `xs k`, for EVERY
column simultaneously.  At `n = 2` this is Smith's binary `implements` obligation
(through `SortPolymorphicPullback.PullsBack`). -/
def PullsBackN.{v, w} {n : Nat} {I : Sort v} {O : Sort w} (G : I → O → Prop)
    (os : Fin n → O) (xs : Fin n → Form) (u : Exclusions) : Prop :=
  ∃ keep : I → Prop, ∀ k, (∃ i, G i (os k) ∧ keep i) ↔ has u.applied (xs k) = false

/-- All columns matched: membership of each fibre is the same statement whichever
source presents it. -/
def AllMatched.{v, w} {n : Nat} {I : Sort v} {O : Sort w} (G : I → O → Prop)
    (os : Fin n → O) : Prop :=
  ∀ (i : I) (j k : Fin n), G i (os j) ↔ G i (os k)

/-- Forward characterization for ANY pair of matched columns, with NO hit premise:
an `n`-column pullback forces the record to agree on the pair's identifiers. -/
theorem pullsBackNPairOnlyIf.{v, w} {n : Nat} {I : Sort v} {O : Sort w} (G : I → O → Prop)
    (os : Fin n → O) (xs : Fin n → Form) (j k : Fin n)
    (matchAt : ∀ i, G i (os j) ↔ G i (os k)) (u : Exclusions) :
    PullsBackN G os xs u → has u.applied (xs j) = has u.applied (xs k) := by
  rintro ⟨keep, h⟩
  have eqv : (has u.applied (xs j) = false) ↔ (has u.applied (xs k) = false) :=
    (h j).symm.trans (Iff.trans
      ⟨fun ⟨i,g,hh⟩ => ⟨i,(matchAt i).mp g,hh⟩,
       fun ⟨i,g,hh⟩ => ⟨i,(matchAt i).mpr g,hh⟩⟩ (h k))
  cases hj : has u.applied (xs j) with
  | false => exact (eqv.mp hj).symm
  | true =>
    cases hk : has u.applied (xs k) with
    | true => rfl
    | false => exact False.elim (Bool.noConfusion (hj.symm.trans (eqv.mpr hk)))

/-- Forward law, hit-free: a fully matched `n`-column pullback forces the record to
agree on ALL identifiers simultaneously. -/
theorem pullsBackNAllAgree.{v, w} {n : Nat} {I : Sort v} {O : Sort w} (G : I → O → Prop)
    (os : Fin n → O) (xs : Fin n → Form) (u : Exclusions)
    (matchAt : AllMatched G os) :
    PullsBackN G os xs u → ∀ j k, has u.applied (xs j) = has u.applied (xs k) :=
  fun pull j k => pullsBackNPairOnlyIf G os xs j k (fun i => matchAt i j k) u pull

/-- Backward law with EXACT hit accounting: the fibre-inhabitant premise is needed
ONLY at columns the record rejects — rejection is the only branch that must produce a
witness.  Where the record accepts every identifier, no inhabitant is required at all. -/
theorem pullsBackNOfAgreement.{v, w} {n : Nat} {I : Sort v} {O : Sort w} (G : I → O → Prop)
    (os : Fin n → O) (xs : Fin n → Form) (u : Exclusions)
    (hit : ∀ k, has u.applied (xs k) = false → ∃ i, G i (os k))
    (agree : ∀ j k, has u.applied (xs j) = has u.applied (xs k)) :
    PullsBackN G os xs u := by
  refine ⟨fun _ => ∀ j, has u.applied (xs j) = false, fun k => ⟨?_, ?_⟩⟩
  · rintro ⟨_, _, h⟩; exact h k
  · intro h
    obtain ⟨i, gi⟩ := hit k h
    exact ⟨i, gi, fun j => (agree j k).trans h⟩

/-- The exact iff law for `n` columns: matched columns admit the multi-column
pullback IF AND ONLY IF the record agrees on all identifiers. -/
theorem pullsBackNLaw.{v, w} {n : Nat} {I : Sort v} {O : Sort w} (G : I → O → Prop)
    (os : Fin n → O) (xs : Fin n → Form) (u : Exclusions)
    (matchAt : AllMatched G os)
    (hit : ∀ k, has u.applied (xs k) = false → ∃ i, G i (os k)) :
    PullsBackN G os xs u ↔ ∀ j k, has u.applied (xs j) = has u.applied (xs k) :=
  ⟨pullsBackNAllAgree G os xs u matchAt, pullsBackNOfAgreement G os xs u hit⟩

/-- Model-independent no-go: matched columns admit NO `n`-column implementation at
any record separating ANY pair of the identifiers. -/
theorem noPullbackNOfSeparation.{v, w} {n : Nat} {I : Sort v} {O : Sort w} (G : I → O → Prop)
    (os : Fin n → O) (xs : Fin n → Form) (u : Exclusions)
    (matchAt : AllMatched G os)
    (sep : ∃ j k, has u.applied (xs j) ≠ has u.applied (xs k)) :
    ¬ PullsBackN G os xs u := by
  intro pull
  obtain ⟨j, k, ne⟩ := sep
  exact absurd (pullsBackNPairOnlyIf G os xs j k (fun i => matchAt i j k) u pull) ne

/-! ## Part 2 — exact growth and recovery between binary and `n` columns -/

/-- Recovery downward: every `n`-column pullback specializes to the author's binary
`PullsBack` (Smith's `implements`) at ANY pair of its columns — same witness predicate. -/
theorem pullsBackNImpliesPair.{v, w} {n : Nat} {I : Sort v} {O : Sort w} (G : I → O → Prop)
    (os : Fin n → O) (xs : Fin n → Form) (j k : Fin n) (u : Exclusions) :
    PullsBackN G os xs u → PullsBack G (os j) (os k) (xs j) (xs k) u :=
  fun ⟨keep, h⟩ => ⟨keep, h j, h k⟩

/-- Growth upward: under matched columns, ONE binary pullback at ANY pair of columns
GROWS to the full `n`-column obligation as soon as the record agrees everywhere — the
same predicate, transported column to column. -/
theorem pullsBackNOfPairAndAgreement.{v, w} {n : Nat} {I : Sort v} {O : Sort w}
    (G : I → O → Prop) (os : Fin n → O) (xs : Fin n → Form) (u : Exclusions)
    (j k : Fin n) (matchAt : AllMatched G os)
    (pair : PullsBack G (os j) (os k) (xs j) (xs k) u)
    (agree : ∀ a b, has u.applied (xs a) = has u.applied (xs b)) :
    PullsBackN G os xs u := by
  obtain ⟨keep, hj, _hk⟩ := pair
  refine ⟨keep, fun l => ⟨fun ⟨i,gl,h⟩ => ?_, ?_⟩⟩
  · exact (agree j l).symm.trans (hj.mp ⟨i, (matchAt i j l).mpr gl, h⟩)
  · intro h
    have hj' : has u.applied (xs j) = false := (agree j l).trans h
    obtain ⟨i, gj, hk⟩ := hj.mpr hj'
    exact ⟨i, (matchAt i j l).mp gj, hk⟩

/-- Exactness of the generalization: at `n = 2` the multi-column obligation is
equivalent to the binary `PullsBack`. -/
theorem pullsBackN2_iff_PullsBack.{v, w} {I : Sort v} {O : Sort w} (G : I → O → Prop)
    (os : Fin 2 → O) (xs : Fin 2 → Form) (u : Exclusions) :
    PullsBackN G os xs u ↔
      PullsBack G (os ⟨0, by decide⟩) (os ⟨1, by decide⟩)
        (xs ⟨0, by decide⟩) (xs ⟨1, by decide⟩) u := by
  constructor
  · rintro ⟨keep, h⟩
    exact ⟨keep, h ⟨0, by decide⟩, h ⟨1, by decide⟩⟩
  · rintro ⟨keep, h0, h1⟩
    refine ⟨keep, fun m => ?_⟩
    cases m with
    | mk m hm =>
      cases m with
      | zero => exact h0
      | succ p =>
        cases p with
        | zero => exact h1
        | succ q =>
          cases q with
          | zero => exact absurd hm (by decide)
          | succ r =>
            have h2 : 2 < Nat.succ (Nat.succ (Nat.succ r)) :=
              Nat.succ_lt_succ (Nat.succ_lt_succ (Nat.zero_lt_succ r))
            exact absurd hm (Nat.not_lt_of_ge (Nat.le_of_lt h2))

/-! ## Part 3 — closed three-column instance on sealed carriers -/

/-- The third exclusion identifier. -/
def formC : Form := ["axiom-exclusion-c"]

/-- The exact half — the sealed fold value of both sources (`¼, ¾ ↦ ½`). -/
def half : Part := normalizePart 1 2 (by decide) (by decide)

theorem foldQuarter : foldPart quarter = half := by
  apply partEquality <;> rfl

theorem foldThreeQuarter : foldPart threeQuarter = half := by
  apply partEquality <;> rfl

/-- The sealed Fold is a doubling cast back through the One, so its fibres hold at most
TWO exact sources; a three-element shared fold fibre does not exist on the bare carrier.
The three columns below therefore sit on the single sealed two-source fibre with a
trivial presentation label, as distinct columns with one shared fibre. -/
def tripleSources : Fin 3 → Part × Bool :=
  fun ⟨m, _⟩ => match m with
    | 0 => (quarter, true)
    | 1 => (threeQuarter, true)
    | _ => (quarter, false)

/-- The three identifiers, paired columnwise with the sources. -/
def tripleIdents : Fin 3 → Form :=
  fun ⟨m, _⟩ => match m with
    | 0 => formA
    | 1 => formB
    | _ => formC

/-- Shared fold fibre: the labelled source lies over the fold of the column. -/
def tripleFibre (i x : Part × Bool) : Prop := foldPart i.1 = foldPart x.1

/-- Every column lies over the same sealed fold value `half`. -/
theorem srcFold (k : Fin 3) : foldPart (tripleSources k).1 = half := by
  cases k with
  | mk m hm =>
    cases m with
    | zero => exact foldQuarter
    | succ p =>
      cases p with
      | zero => exact foldThreeQuarter
      | succ q =>
        cases q with
        | zero => exact foldQuarter
        | succ r =>
          have h3 : 3 ≤ r + 3 := Nat.le_add_left 3 r
          exact absurd (Nat.lt_of_lt_of_le hm h3)
            (Nat.lt_irrefl (Nat.succ (Nat.succ (Nat.succ r))))

/-- The three fibre columns are fully matched. -/
theorem tripleMatched : AllMatched tripleFibre tripleSources := by
  intro i j k
  exact ⟨fun h => h.trans ((srcFold j).trans (srcFold k).symm),
    fun h => h.trans ((srcFold k).trans (srcFold j).symm)⟩

/-- Every column fibre has a canonical inhabitant, so the conditional hit premise
is free at the sealed triple. -/
theorem tripleHit (u : Exclusions) (k : Fin 3) (_ : has u.applied (tripleIdents k) = false) :
    ∃ i, tripleFibre i (tripleSources k) := ⟨(quarter, true), foldQuarter.trans (srcFold k).symm⟩

/-- A sealed record applying ONLY `formA`. -/
def tripleRecord : Exclusions where
  declared := [formA, formB, formC]
  applied := [formA]
  registered := by
    intro s hmem
    cases hmem with
    | head => exact List.Mem.head _
    | tail _ h => cases h

theorem tripleSeparated :
    has tripleRecord.applied (tripleIdents ⟨0, by decide⟩) ≠
      has tripleRecord.applied (tripleIdents ⟨1, by decide⟩) := by
  decide

/-- **Closed three-column no-go.**  Across the shared fold fibre no predicate
implements the three-way exclusion at the record `[formA]` — one separating identifier
poisons the whole multi-column obligation, even though the other two columns agree. -/
theorem tripleNotSeparable :
    ¬ PullsBackN tripleFibre tripleSources tripleIdents tripleRecord :=
  noPullbackNOfSeparation tripleFibre tripleSources tripleIdents tripleRecord tripleMatched
    ⟨⟨0, by decide⟩, ⟨1, by decide⟩, tripleSeparated⟩

/-- The same record, the SAME fibre: the binary pullback across the two columns whose
identifiers the record agrees on DOES exist — pinning the exact iff law against the
no-go above at `n = 3`. -/
theorem triplePairBCAdmits :
    PullsBack tripleFibre (tripleSources ⟨1, by decide⟩) (tripleSources ⟨2, by decide⟩)
      (tripleIdents ⟨1, by decide⟩) (tripleIdents ⟨2, by decide⟩) tripleRecord :=
  pullsBackOfAgreement tripleFibre (tripleSources ⟨1, by decide⟩) (tripleSources ⟨2, by decide⟩)
    (tripleIdents ⟨1, by decide⟩) (tripleIdents ⟨2, by decide⟩)
    (fun i => tripleMatched i ⟨1, by decide⟩ ⟨2, by decide⟩)
    ⟨(threeQuarter, true), rfl⟩ tripleRecord rfl

/-- The exact iff law instantiated at the sealed triple. -/
theorem tripleLaw (u : Exclusions) :
    PullsBackN tripleFibre tripleSources tripleIdents u ↔
      ∀ j k, has u.applied (tripleIdents j) = has u.applied (tripleIdents k) :=
  pullsBackNLaw tripleFibre tripleSources tripleIdents u tripleMatched (tripleHit u)

/-- The record applying NOTHING. -/
def emptyRecord : Exclusions where
  declared := [formA, formB, formC]
  applied := []
  registered := by
    intro s hmem
    cases hmem

theorem emptyHas (k : Fin 3) : has ([] : List Form) (tripleIdents k) = false := by
  cases k with
  | mk m hm =>
    cases m with
    | zero => rfl
    | succ p =>
      cases p with
      | zero => rfl
      | succ q =>
        cases q with
        | zero => rfl
        | succ r =>
          have h3 : 3 ≤ r + 3 := Nat.le_add_left 3 r
          exact absurd (Nat.lt_of_lt_of_le hm h3)
            (Nat.lt_irrefl (Nat.succ (Nat.succ (Nat.succ r))))

/-- The empty record ADMITS the full three-way obligation, using the fibre inhabitants
at every column: the empty record rejects everything, so the hit premise is fully used. -/
theorem admitNil : PullsBackN tripleFibre tripleSources tripleIdents emptyRecord :=
  pullsBackNOfAgreement tripleFibre tripleSources tripleIdents emptyRecord
    (tripleHit emptyRecord) (fun j k => (emptyHas j).trans (emptyHas k).symm)

/-- The record applying EVERY identifier. -/
def fullRecord : Exclusions where
  declared := [formA, formB, formC]
  applied := [formA, formB, formC]
  registered := by
    intro s hmem
    exact hmem

theorem hasFull (k : Fin 3) :
    has [formA, formB, formC] (tripleIdents k) = true := by
  cases k with
  | mk m hm =>
    cases m with
    | zero => rfl
    | succ p =>
      cases p with
      | zero => rfl
      | succ q =>
        cases q with
        | zero => rfl
        | succ r =>
          have h3 : 3 ≤ r + 3 := Nat.le_add_left 3 r
          exact absurd (Nat.lt_of_lt_of_le hm h3)
            (Nat.lt_irrefl (Nat.succ (Nat.succ (Nat.succ r))))

/-- The full record ADMITS the obligation with NO inhabitant used: it rejects nothing,
so the conditional hit premise is vacuous.  The exact accounting of
`pullsBackNOfAgreement` is tight at both ends — the empty record uses the inhabitants,
the full record needs none. -/
theorem admitFull : PullsBackN tripleFibre tripleSources tripleIdents fullRecord :=
  pullsBackNOfAgreement tripleFibre tripleSources tripleIdents fullRecord
    (tripleHit fullRecord) (fun j k => (hasFull j).trans (hasFull k).symm)

/-- A second separating record: applying `formA` and `formB` separates those two
identifiers, so the three-way obligation fails as well. -/
theorem denyAB : ¬ PullsBackN tripleFibre tripleSources tripleIdents
    { declared := [formA, formB, formC], applied := [formA, formB],
      registered := by
        intro s hmem
        cases hmem with
        | head => exact List.Mem.head _
        | tail t h =>
          cases h with
          | head => exact List.Mem.tail _ (List.Mem.head _)
          | tail _ h' => cases h' } :=
  noPullbackNOfSeparation tripleFibre tripleSources tripleIdents _ tripleMatched
    ⟨⟨0, by decide⟩, ⟨2, by decide⟩, by decide⟩

end SFT.EchoContributions.MultiColumnExclusion
