import SFT.InformationScience.EncodingMaps
import SFT.EchoContributions.NatPrelude
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.CpInterleavedCore

namespace SFT.EchoContributions.SatCrux

open SFT.EchoContributions.CpInterleavedCore
open SFT.EchoContributions.NatPrelude

/-- Sealed exclusive reading: a Boolean row's first-match value for x
satisfies at most one polarity of x. The sealed EncodingMaps lookup is the
load-bearing carrier of unit-level model extraction. -/
theorem sealedReadingExclusive : ∀ (b : List (Nat × Bool)) (x : Nat) (u : Bool),
    SFT.InformationScience.EncodingMaps.lookupFirst b x = some u →
      atv b (x, true) = true → atv b (x, false) = true → False := by
  intro b x u hz hp hn
  have e1 : valbBool b x = true := hp
  have e2 : negb (valbBool b x) = true := hn
  rw [valbBool, hz] at e1 e2
  cases u with
  | true => exact ffNeTT e2
  | false => exact ffNeTT e1

/-- The unit pair: the smallest unsatisfiable CNF shape, unbounded in x. -/
def unitPair (x : Nat) : List (List (Nat × Bool)) := [[(x, true)], [(x, false)]]

/-- Every clause of the unit pair is a nonempty cons. -/
theorem unitPairNe (x : Nat) : ∀ c, c ∈ unitPair x → c ≠ [] := by
  intro c hc
  cases hc with
  | head _ => exact fun h => by cases h
  | tail _ h2 =>
      cases h2 with
      | head _ => exact fun h => by cases h
      | tail _ h3 => exact absurd h3 (fun hh => by cases hh)

/-- Mapped cons is never nil. -/
theorem mapConsNeNil {α β : Type} (f : α → β) (a : α) (as : List α) :
    List.map f (a :: as) ≠ [] := fun h => by cases h

/-- The fused closure of a CNF without the empty clause never derives an
empty CP support nor the constant Gaussian polynomial. This invariant is
the inversion engine behind the isolation theorems. -/
def inv (fc : Fact) : Prop :=
  match fc with
  | Fact.cp ie => ie.1 ≠ []
  | Fact.pl p => p ≠ Poly.one
  | Fact.par _ _ => True

/-- Zip preserves support nonemptiness when the weight list matches length
(the divC shape): division can never drop atoms. -/
theorem zipFstMapNeNil : ∀ (l : List ((Nat × Bool) × Nat)) (qs : List Nat),
    l ≠ [] → l.length = qs.length →
      List.map (fun p => (p.1.1, p.2)) (l.zip qs) ≠ [] := by
  intro l
  induction l with
  | nil =>
      intro qs h1 _
      exact absurd rfl h1
  | cons a t ih =>
      intro qs h1 hlen
      cases qs with
      | nil => exact absurd hlen (succNeZero t.length)
      | cons w ws => exact fun h => by cases h

/-- Appending to a nonempty list stays nonempty. -/
theorem appendNeNil {α : Type} : ∀ (l m : List α), l ≠ [] → l ++ m ≠ [] := by
  intro l
  induction l with
  | nil =>
      intro m hl _
      exact absurd rfl hl
  | cons a t ih =>
      intro m _ hh
      exact by cases hh
/-- Inversion of the fused judgment: if every clause of cs is nonempty,
no derivation reaches the empty CP support or the constant polynomial. -/
theorem invAll : ∀ (cs : List (List (Nat × Bool))), (∀ c, c ∈ cs → c ≠ []) →
    ∀ fc, DerF cs fc → inv fc := by
  intro cs hcs fc d
  induction d with
  | initC c hc =>
      cases c with
      | nil => exact absurd rfl (hcs [] hc)
      | cons a t => exact mapConsNeNil (fun l => ((l.1, l.2), 1)) a t
  | addC i1 i2 d1 d2 ih1 ih2 =>
      exact appendNeNil i1.1 i2.1 ih1
  | divC i d hd qs hlen hpw q hq d1 ih =>
      exact zipFstMapNeNil i.1 qs ih hlen.symm
  | initP c hc =>
      cases c with
      | nil => exact absurd rfl (hcs [] hc)
      | cons a t => exact fun h => by cases h
  | addP p1 p2 d1 d2 ih1 ih2 => exact fun h => by cases h
  | mulP p q d1 ih => exact fun h => by cases h
  | tightPair S l cu df dc hub ihF ihC => exact trivial
  | parityBound S lb f dp df ihP ihF => exact ihF

/-- Without the empty clause, the CP clash is unreachable: initC is the only
support-dropping entry and divC preserves support. -/
theorem unitPairNoEmpty : ∀ x, ¬ DerF (unitPair x) (Fact.cp ⟨[], 1⟩) := by
  intro x d
  have h := invAll (unitPair x) (unitPairNe x) (Fact.cp ⟨[], 1⟩) d
  exact h rfl

/-- Without the empty clause, the Gaussian clash Poly.one is unreachable:
addP and mulP produce only Poly.add and Poly.mul, and clausePoly (a :: r)
is a Poly.mul. -/
theorem unitPairNoGauss : ∀ x, ¬ DerF (unitPair x) (Fact.pl Poly.one) := by
  intro x d
  have h := invAll (unitPair x) (unitPairNe x) (Fact.pl Poly.one) d
  exact h rfl

/-- A derived dead row: a CP row whose bound exceeds the maximum of its
support over all Boolean readings: the coefficient-aware clash notion. -/
def DeadCp (cs : List (List (Nat × Bool))) : Prop :=
  ∃ (l : List ((Nat × Bool) × Nat)) (k : Nat),
    DerF cs (Fact.cp ⟨l, k⟩) ∧ ∀ b, lhsEval b l < k

/-- Dead rows refute all models, unbounded over cs, through fused
soundness: the strengthened clash notion is sound. -/
theorem deadClashUnsat : ∀ cs, DeadCp cs → ¬ ∃ b, SatB cs b := by
  intro cs ⟨l, k, d, hd⟩ ⟨b, hb⟩
  have v := fusionSoundness cs b hb (Fact.cp ⟨l, k⟩) d
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (hd b) v)

/-- The old empty-clash is a special case of the dead-row clash. -/
theorem deadOfEmpty : ∀ cs, ([] : List (Nat × Bool)) ∈ cs → DeadCp cs := by
  intro cs hc
  exact ⟨[], 1, DerF.initC cs [] hc,
    fun b => by rw [lhsEvalNil b]; exact Nat.lt.base 0⟩

/-- Complement literals evaluate to a constant sum of one. -/
theorem lhsEvalPair (b : List (Nat × Bool)) (x : Nat) :
    lhsEval b [((x, true), 1), ((x, false), 1)] = 1 := by
  rw [lhsEvalCons, lhsEvalCons, lhsEvalNil, nat_one_mul, nat_one_mul, Nat.add_zero]
  exact flipComplement b (x, true)

/-- Unit inconsistency IS detected by the fused system: both unit
polarities aggregate into the dead row x + ¬x ≥ 2. -/
theorem deadOfPair : ∀ cs x, [(x, true)] ∈ cs → [(x, false)] ∈ cs → DeadCp cs := by
  intro cs x h1 h0
  have dp : DerF cs (Fact.cp ⟨[((x, true), 1), ((x, false), 1)], 2⟩) := by
    exact DerF.addC cs (ineqOfClause [(x, true)]) (ineqOfClause [(x, false)])
      (DerF.initC cs [(x, true)] h1) (DerF.initC cs [(x, false)] h0)
  exact ⟨_, _, dp, fun b => by
    rw [lhsEvalPair b x]
    exact Nat.lt.base 1⟩

/-- The unit pair is unsatisfiable: the sealed reading forces valbBool x
to be both true and its own complement. -/
theorem unitPairUnsat : ∀ x, ¬ ∃ b, SatB (unitPair x) b := by
  intro x ⟨b, hb⟩
  have hp : atv b (x, true) = true := by
    obtain ⟨l, hl, h1⟩ := hb [(x, true)] (List.Mem.head _)
    cases hl with
    | head _ => exact h1
    | tail _ h2 => exact absurd h2 (fun hh => by cases hh)
  have hn : atv b (x, false) = true := by
    obtain ⟨l, hl, h1⟩ := hb [(x, false)] (List.Mem.tail _ (List.Mem.head _))
    cases hl with
    | head _ => exact h1
    | tail _ h2 => exact absurd h2 (fun hh => by cases hh)
  cases hz : SFT.InformationScience.EncodingMaps.lookupFirst b x with
  | none =>
      have h1 : atv b (x, true) = false := by
        show valbBool b x = false
        rw [valbBool, hz]
      exact ffNeTT (Eq.trans h1.symm hp)
  | some u => exact sealedReadingExclusive b x u hz hp hn

/-- Headline isolation: the unit pair is unsatisfiable, yet it derives
neither raw clash form. Raw clash-freeness is strictly too weak as the
saturation crux for the fused system. -/
theorem unitPairIsolation : ∀ x, (¬ ∃ b, SatB (unitPair x) b) ∧
    ¬ DerF (unitPair x) (Fact.cp ⟨[], 1⟩) ∧
      ¬ DerF (unitPair x) (Fact.pl Poly.one) :=
  fun x => ⟨unitPairUnsat x, unitPairNoEmpty x, unitPairNoGauss x⟩

/-- Exact form of the obstruction: some unsatisfiable cs is clash-free at
both raw clash forms. -/
theorem rawCruxFails : ∃ cs, (¬ ∃ b, SatB cs b) ∧
    ¬ DerF cs (Fact.cp ⟨[], 1⟩) ∧ ¬ DerF cs (Fact.pl Poly.one) :=
  ⟨unitPair 0, unitPairUnsat 0, unitPairNoEmpty 0, unitPairNoGauss 0⟩

/-- The corrected saturation crux, stated and not assumed: every
unsatisfiable arbitrary CNF derives a dead row in the fused system. -/
def CruxDeadComplete : Prop :=
  ∀ cs, (¬ ∃ b, SatB cs b) → DeadCp cs

/-- The corrected crux survives the isolation witness: the unit pair does
derive its dead row through addC. -/
theorem cruxSurvivesPair : ∀ x, DeadCp (unitPair x) :=
  fun x => deadOfPair (unitPair x) x (List.Mem.head _) (List.Mem.tail _ (List.Mem.head _))

#print axioms invAll
#print axioms unitPairNoEmpty
#print axioms unitPairNoGauss
#print axioms deadClashUnsat
#print axioms deadOfPair
#print axioms unitPairIsolation
#print axioms cruxSurvivesPair

end SFT.EchoContributions.SatCrux