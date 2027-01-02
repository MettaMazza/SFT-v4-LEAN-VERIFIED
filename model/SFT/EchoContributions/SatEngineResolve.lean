import SFT.InformationScience.EncodingMaps
import SFT.EchoContributions.NatPrelude
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.SaturationAccountingV2
import SFT.EchoContributions.SatEngineV2

namespace SFT.EchoContributions.SatEngineResolve

open SFT.EchoContributions.SatEngineV2.Engine
open SFT.EchoContributions.SatEngineV2.Iter
open SFT.EchoContributions.SatEngineV2.Decide
open SFT.EchoContributions.SaturationAccountingV2
open SFT.EchoContributions.NatPrelude

-- Foundation for the resolution upgrade of the saturation engine: the
-- sealed complement identity, the head-resolution rule, and its
-- validity preservation.  The stage-1 addition rule cannot derive the
-- unit forced by two complementary rows sharing a literal; resolution
-- closes exactly that gap, and its soundness rides on the sealed
-- closed-world reading alone.

/-- Zero-axiom subtraction window: dropping one from the left of a
unit-slack bound preserves the bound; proved by structural induction,
no Init subtraction lemma. -/
theorem subOneLeOfLeAdd1 : ∀ (t s : Nat), t ≤ s + 1 → t - 1 ≤ s := by
  intro t
  induction t with
  | zero =>
      intro s _
      exact Nat.zero_le s
  | succ u ih =>
      intro s h
      exact Nat.le_of_succ_le_succ h

/-- The sealed lookup reads a head entry of either polarity at once:
the resolution rule drops exactly such a head pair. -/
theorem lookupFirstHeadPolarity :
    ∀ (as : List (Nat × Bool)) (x : Nat) (s : Bool),
      SFT.InformationScience.EncodingMaps.lookupFirst ((x, s) :: as) x =
        some s := by
  intro as x s
  show (if x = x then some s
    else SFT.InformationScience.EncodingMaps.lookupFirst as x) = some s
  exact ite_eq_left rfl

/-- A head-pinned literal evaluates to one under the sealed reading at
its own polarity: the dropped complementary pair contributes exactly
one to each parent row. -/
theorem litValHeadPinned : ∀ (as : List (Nat × Bool)) (x : Nat) (s : Bool),
    litVal ((x, s) :: as) x s = 1 := by
  intro as x s
  cases s with
  | false =>
      show 1 -
        Rac.valbOf
          (SFT.InformationScience.EncodingMaps.lookupFirst ((x, false) :: as) x)
        = 1
      rw [lookupFirstHeadPolarity]
      rfl
  | true =>
      show Rac.valbOf
        (SFT.InformationScience.EncodingMaps.lookupFirst ((x, true) :: as) x) =
        1
      rw [lookupFirstHeadPolarity]
      rfl

/-- The sealed complement identity: a literal and its negation sum to
exactly one at every assignment, by the closed-world first-match lookup. -/
theorem litValComplement : ∀ (b : List (Nat × Bool)) (x : Nat),
    litVal b x true + litVal b x false = 1 := by
  intro b x
  show Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x) +
    (1 - Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x)) = 1
  have key : ∀ (o : Option Bool),
      Rac.valbOf o + (1 - Rac.valbOf o) = 1 := by
    intro o
    cases o with
    | none => rfl
    | some s =>
        cases s with
        | false => rfl
        | true => rfl
  exact key (SFT.InformationScience.EncodingMaps.lookupFirst b x)

/-- Head-resolution: from rows with supports (x,s1) ++ A and (x,s2) ++ B
and constants c1, c2, derive the row over A ++ B with constant
c1 + c2 - 1 (the dropped pair contributes exactly 1). -/
def resolveAt (A B : List (Nat × Bool)) (c1 c2 : Nat) : Row :=
  (A ++ B, c1 + c2 - 1)

/-- Resolution validity at the sealed reading: the derived row is valid
at every assignment validating both parent rows, for any complementary
polarity pair whose literal values sum to one. -/
theorem resolveAtSat : ∀ (b : List (Nat × Bool)) (x : Nat)
    (s1 s2 : Bool) (c1 : Nat) (A : List (Nat × Bool))
    (c2 : Nat) (B : List (Nat × Bool)),
    litVal b x s1 + litVal b x s2 = 1 →
    c1 ≤ litVal b x s1 + sumNat (List.map
      (fun t : Nat × Bool => litVal b t.1 t.2) A) →
    c2 ≤ litVal b x s2 + sumNat (List.map
      (fun t : Nat × Bool => litVal b t.1 t.2) B) →
    c1 + c2 - 1 ≤ sumNat (List.map
      (fun t : Nat × Bool => litVal b t.1 t.2) (A ++ B)) := by
  intro b x s1 s2 c1 A c2 B hcomp h1 h2
  have hsum := nat_add_le_add h1 h2
  have hrear : (litVal b x s1 + sumNat (List.map
        (fun t : Nat × Bool => litVal b t.1 t.2) A)) +
      (litVal b x s2 + sumNat (List.map
        (fun t : Nat × Bool => litVal b t.1 t.2) B)) =
      (sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) A) +
        sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B)) + 1 := by
    rw [nat_add_assoc,
      nat_add_left_comm (sumNat (List.map
        (fun t : Nat × Bool => litVal b t.1 t.2) A))
        (litVal b x s2)
        (sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B)),
      ← nat_add_assoc, hcomp,
      nat_add_comm 1 (sumNat (List.map
        (fun t : Nat × Bool => litVal b t.1 t.2) A) +
        sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B))]
  have hbound : c1 + c2 ≤
      (sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) A) +
        sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B)) + 1 :=
    Nat.le_trans hsum (Nat.le_of_eq hrear)
  show c1 + c2 - 1 ≤
    sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) (A ++ B))
  rw [mapAppendC, sumNatAppend]
  exact subOneLeOfLeAdd1 _ _ hbound

/-- The resolution rule's budget: the derived support is no longer than
the parents' supports combined (step accounting for the upgrade). -/
theorem resolveAtLen : ∀ (A B : List (Nat × Bool)),
    listLength (listAppend A B) ≤ listLength A + listLength B :=
  fun A B => Nat.le_of_eq (listAppend_length A B)

end SFT.EchoContributions.SatEngineResolve
