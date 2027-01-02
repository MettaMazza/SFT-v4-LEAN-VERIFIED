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

-- Firing layer over the published row scaffold: the complementary
-- head-pair detector, the resolvent row, and the fuel-disciplined
-- resolution engine step mirroring the addition engine's shape.

/-- The head literal of a row, when its support is nonempty. -/
def headLit (r : Row) : Option (Nat × Bool) :=
  match r.1 with
  | t :: _ => some t
  | [] => none

/-- Two rows have complementary heads: the same variable with opposite
polarities at the front of both supports. -/
def compHeads (r1 r2 : Row) : Bool :=
  match headLit r1 with
  | some (x, s) =>
      match s with
      | true =>
          match headLit r2 with
          | some (y, t) =>
              match t with
              | false => natEqB x y
              | true => false
          | none => false
      | false =>
          match headLit r2 with
          | some (y, t) =>
              match t with
              | true => natEqB x y
              | false => false
          | none => false
  | none => false

/-- Scan the tail for a row with head complementary to the pivot. -/
def scanComp (r : Row) : List Row → Option Row
  | [] => none
  | s :: ss =>
      if compHeads r s = true then some s else scanComp r ss

/-- Detect a complementary head pair: the first pivot whose scan hits. -/
def resolveFound : List Row → Option (Row × Row)
  | [] => none
  | r :: rest =>
      match scanComp r rest with
      | some r2 => some (r, r2)
      | none => resolveFound rest

/-- The resolvent row: drop both head entries and one unit of constant;
the fallback branches compute only when a head is absent and the
detector never certifies such a pair. -/
def resolveRow (r1 r2 : Row) : Row :=
  match r1.1 with
  | _ :: A =>
      match r2.1 with
      | _ :: B => mkRow (A ++ B) (rowC r1 + rowC r2 - 1)
      | [] => mkRow (A ++ r2.1) (rowC r1 + rowC r2)
  | [] => mkRow r2.1 (rowC r1 + rowC r2)

/-- One resolution step: append the resolvent of a detected complementary
head pair, under the same fuel and clash discipline as the addition
engine step. -/
def engineStepR (fuel : Nat) (rs : List Row) : Option (List Row) :=
  match fuel with
  | 0 => none
  | g + 1 =>
      if clashFound rs = true then none
      else
        match resolveFound rs with
        | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
        | none => none

/-- The structural Nat equality decider reflects reflexivity. -/
theorem natEqBRefl : ∀ (x : Nat), natEqB x x = true := by
  intro x
  induction x with
  | zero => rfl
  | succ u ih => exact ih

/-- Double negation on polarity booleans. -/
theorem boolNotNot : ∀ (s : Bool), !(!s) = s := by
  intro s
  cases s with
  | false => rfl
  | true => rfl

/-- The Bool equality decider reflects reflexivity. -/
theorem boolEqRefl : ∀ (s : Bool), boolEq s s = true := by
  intro s
  cases s with
  | false => rfl
  | true => rfl

/-- Pivoting a complementary head pair: rows headed by opposite
polarities of the same variable are certified by the detector. -/
theorem compHeadsTrue : ∀ (x : Nat)
    (A B : List (Nat × Bool)) (c1 c2 : Nat),
    compHeads (mkRow ((x, true) :: A) c1)
        (mkRow ((x, false) :: B) c2) = true ∧
    compHeads (mkRow ((x, false) :: A) c1)
        (mkRow ((x, true) :: B) c2) = true := by
  intro x A B c1 c2
  refine And.intro ?_ ?_
  · show natEqB x x = true
    exact natEqBRefl x
  · show natEqB x x = true
    exact natEqBRefl x

/-- The resolution step's certified shape: with no clash and a detected
pair, one step appends exactly the resolvent row. -/
theorem engineStepRStep : ∀ (g : Nat) (rs : List Row) (r1 r2 : Row),
    clashFound rs = false →
    resolveFound rs = some (r1, r2) →
    engineStepR (g + 1) rs = some (rs ++ [resolveRow r1 r2]) := by
  intro g rs r1 r2 hc hp
  show (if clashFound rs = true then none
    else
      match resolveFound rs with
      | some (a, b) => some (rs ++ [resolveRow a b])
      | none => none) = some (rs ++ [resolveRow r1 r2])
  rw [hc, hp]
  rfl

/-- Structural Bool equality decider, plain nested matches. -/
def beqB (a b : Bool) : Bool :=
  match a with
  | true =>
      match b with
      | true => true
      | false => false
  | false =>
      match b with
      | true => false
      | false => true

/-- The structural Nat equality decider is sound. -/
theorem natEqBTrueEq : ∀ (x y : Nat), natEqB x y = true → x = y := by
  intro x
  induction x with
  | zero =>
      intro y h
      cases y with
      | zero => rfl
      | succ k => cases h
  | succ u ih =>
      intro y h
      cases y with
      | zero => cases h
      | succ v => exact congrArg Nat.succ (ih v h)

/-- Detector soundness at concrete heads: a certified complementary
pair shares its variable and carries opposite polarities. -/
theorem compHeadsSound : ∀ (x y : Nat) (s t : Bool)
    (A B : List (Nat × Bool)) (c1 c2 : Nat),
    compHeads (mkRow ((x, s) :: A) c1) (mkRow ((y, t) :: B) c2) = true →
    x = y ∧
      ((s = true ∧ t = false) ∨ (s = false ∧ t = true)) := by
  intro x y s t A B c1 c2 h
  cases s with
  | false =>
      cases t with
      | false => cases h
      | true =>
          exact And.intro (natEqBTrueEq x y h)
            (Or.inr (And.intro rfl rfl))
  | true =>
      cases t with
      | false =>
          exact And.intro (natEqBTrueEq x y h)
            (Or.inl (And.intro rfl rfl))
      | true => cases h

/-- Firing validity: from certified complementary head rows the
resolvent row is valid at the sealed reading. -/
theorem resolveRowSat : ∀ (b : List (Nat × Bool)) (x : Nat)
    (A B : List (Nat × Bool)) (c1 c2 : Nat),
    rowC (mkRow ((x, true) :: A) c1) ≤
        rowLhs b (mkRow ((x, true) :: A) c1) →
    rowC (mkRow ((x, false) :: B) c2) ≤
        rowLhs b (mkRow ((x, false) :: B) c2) →
    rowC (resolveRow (mkRow ((x, true) :: A) c1)
        (mkRow ((x, false) :: B) c2)) ≤
      rowLhs b (resolveRow (mkRow ((x, true) :: A) c1)
        (mkRow ((x, false) :: B) c2)) := by
  intro b x A B c1 c2 h1 h2
  show c1 + c2 - 1 ≤
    sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) (A ++ B))
  rw [mapAppendC, sumNatAppend]
  apply subOneLeOfLeAdd1
  have hsum := nat_add_le_add h1 h2
  have hrear :
      (litVal b x true +
          sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) A)) +
        (litVal b x false +
          sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B)) =
      (sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) A) +
          sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B)) +
        1 := by
    rw [nat_add_assoc,
      nat_add_left_comm (sumNat (List.map
        (fun t : Nat × Bool => litVal b t.1 t.2) A))
        (litVal b x false)
        (sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B)),
      ← nat_add_assoc, litValComplement b x,
      nat_add_comm 1 (sumNat (List.map
        (fun t : Nat × Bool => litVal b t.1 t.2) A) +
        sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B))]
  exact Nat.le_trans hsum (Nat.le_of_eq hrear)

/-- Two units distribute around a sum: structural assoc-comm only, no
stdlib subtraction or order lemmas. -/
theorem coefPlusTwo : ∀ (n m : Nat),
    n + m + 2 = (n + 1) + (m + 1) := by
  intro n m
  calc n + m + 2
      = n + (m + 2) := nat_add_assoc n m 2
    _ = n + ((m + 1) + 1) :=
        congrArg (fun q => n + q) ((rfl : (m + 1) + 1 = m + 2)).symm
    _ = (n + (m + 1)) + 1 := (nat_add_assoc n (m + 1) 1).symm
    _ = (n + (1 + m)) + 1 :=
        congrArg (fun q => (n + q) + 1) (nat_add_comm m 1)
    _ = ((n + 1) + m) + 1 :=
        (congrArg (fun q => q + 1) (nat_add_assoc n 1 m)).symm
    _ = (n + 1) + (m + 1) := nat_add_assoc (n + 1) m 1

/-- Append's length, oriented so the reduction equations close both
induction cases by pure definitional equality. -/
theorem listLenAppend : ∀ (A B : List (Nat × Bool)),
    (A ++ B).length = B.length + A.length := by
  intro A
  induction A with
  | nil => intro B; rfl
  | cons a as ih =>
      intro B
      exact congrArg Nat.succ (ih B)

/-- The resolvent's support mass: exactly two fewer entries than the
parent supports combined (the dropped complementary head pair). -/
theorem resolveRowBudget : ∀ (x y : Nat) (s t : Bool)
    (A B : List (Nat × Bool)) (c1 c2 : Nat),
    (resolveRow (mkRow ((x, s) :: A) c1)
        (mkRow ((y, t) :: B) c2)).1.length + 2 =
      ((x, s) :: A).length + ((y, t) :: B).length := by
  intro x y s t A B c1 c2
  show (A ++ B).length + 2 =
    ((x, s) :: A).length + ((y, t) :: B).length
  exact Eq.trans
    (congrArg (fun q => q + 2)
      (Eq.trans (listLenAppend A B)
        (nat_add_comm B.length A.length)))
    (coefPlusTwo A.length B.length)

/-- Scan soundness: a hit is a member of the scanned tail and is
certified complementary to the pivot. -/
theorem scanCompSound : ∀ (r : Row) (ss : List Row) (s2 : Row),
    scanComp r ss = some s2 → s2 ∈ ss ∧ compHeads r s2 = true := by
  intro r ss
  induction ss with
  | nil =>
      intro s2 h
      cases h
  | cons x xs ih =>
      intro s2 h
      cases hb : compHeads r x with
      | true =>
          have hsome : scanComp r (x :: xs) = some x := if_pos hb
          have hs : x = s2 :=
            Option.some.inj (hsome.symm.trans h)
          refine And.intro ?_ ?_
          · rw [← hs]
            exact List.Mem.head xs
          · rw [← hs]
            exact hb
      | false =>
          have hite : scanComp r (x :: xs) = scanComp r xs := by
              show (if compHeads r x = true then some x
                else scanComp r xs) = scanComp r xs
              rw [hb]
              rfl
          rw [hite] at h
          cases ih s2 h with
          | intro m hc =>
              exact And.intro (List.Mem.tail x m) hc

/-- Detector soundness: a certified pair consists of two members of the
row list with complementary heads. -/
theorem resolveFoundSound : ∀ (rs : List Row) (p : Row × Row),
    resolveFound rs = some p →
      p.1 ∈ rs ∧ p.2 ∈ rs ∧ compHeads p.1 p.2 = true := by
  intro rs
  induction rs with
  | nil =>
      intro p h
      cases h
  | cons x xs ih =>
      intro p h
      cases hscan : scanComp x xs with
      | some s2 =>
          have hsm := scanCompSound x xs s2 hscan
          have hmatch :
              (match scanComp x xs with
                | some r2 => some (x, r2)
                | none => resolveFound xs) = some p := h
          rw [hscan] at hmatch
          have hpr : (x, s2) = p :=
            Option.some.inj (show some (x, s2) = some p from hmatch)
          have h1 : p.1 = x := (congrArg Prod.fst hpr).symm
          have h2 : p.2 = s2 := (congrArg Prod.snd hpr).symm
          refine And.intro ?_ (And.intro ?_ ?_)
          · rw [h1]
            exact List.Mem.head xs
          · rw [h2]
            exact List.Mem.tail x hsm.1
          · rw [h1, h2]
            exact hsm.2
      | none =>
          have hmatch :
              (match scanComp x xs with
                | some r2 => some (x, r2)
                | none => resolveFound xs) = some p := h
          rw [hscan] at hmatch
          have hrec : resolveFound xs = some p :=
            show resolveFound xs = some p from hmatch
          cases ih p hrec with
          | intro m1 rest =>
              cases rest with
              | intro m2 hc =>
                  exact And.intro (List.Mem.tail x m1)
                    (And.intro (List.Mem.tail x m2) hc)

/-- Membership of an appended singleton: either already a member of
the base list or equal to the appended row; structural induction. -/
theorem memAppendSingleton : ∀ (rs : List Row) (r x : Row),
    r ∈ rs ++ [x] → r ∈ rs ∨ r = x := by
  intro rs
  induction rs with
  | nil =>
      intro r x h
      cases h with
      | head as =>
          right
          rfl
      | tail b h2 => cases h2
  | cons a as ih =>
      intro r x h
      cases h with
      | head as2 =>
          left
          exact List.Mem.head as
      | tail b h2 =>
          cases ih r x h2 with
          | inl m =>
              left
              exact List.Mem.tail a m
          | inr e =>
              right
              exact e

/-- Firing validity in the swapped polarity orientation: the false head
rides the first parent, the true head the second. -/
theorem resolveRowSatSwap : ∀ (b : List (Nat × Bool)) (x : Nat)
    (A B : List (Nat × Bool)) (c1 c2 : Nat),
    rowC (mkRow ((x, false) :: A) c1) ≤
        rowLhs b (mkRow ((x, false) :: A) c1) →
    rowC (mkRow ((x, true) :: B) c2) ≤
        rowLhs b (mkRow ((x, true) :: B) c2) →
    rowC (resolveRow (mkRow ((x, false) :: A) c1)
        (mkRow ((x, true) :: B) c2)) ≤
      rowLhs b (resolveRow (mkRow ((x, false) :: A) c1)
        (mkRow ((x, true) :: B) c2)) := by
  intro b x A B c1 c2 h1 h2
  show c1 + c2 - 1 ≤
    sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) (A ++ B))
  rw [mapAppendC, sumNatAppend]
  apply subOneLeOfLeAdd1
  have hsum := nat_add_le_add h1 h2
  have pairf : litVal b x false + litVal b x true = 1 := by
      rw [nat_add_comm, litValComplement b x]
  have hrear :
      (litVal b x false +
          sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) A)) +
        (litVal b x true +
          sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B)) =
      (sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) A) +
          sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B)) +
        1 := by
    rw [nat_add_assoc,
      nat_add_left_comm (sumNat (List.map
        (fun t : Nat × Bool => litVal b t.1 t.2) A))
        (litVal b x true)
        (sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B)),
      ← nat_add_assoc, pairf,
      nat_add_comm 1 (sumNat (List.map
        (fun t : Nat × Bool => litVal b t.1 t.2) A) +
        sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) B))]
  exact Nat.le_trans hsum (Nat.le_of_eq hrear)

/-- Certified firing validity: any pair the detector certifies has a
resolvent valid at every reading validating both parents. -/
theorem compResolveValid : ∀ (b : List (Nat × Bool)) (r1 r2 : Row),
    compHeads r1 r2 = true →
    rowC r1 ≤ rowLhs b r1 →
    rowC r2 ≤ rowLhs b r2 →
    rowC (resolveRow r1 r2) ≤ rowLhs b (resolveRow r1 r2) := by
  intro b r1 r2 hcomp h1 h2
  cases r1 with
  | mk l1 c1 =>
      cases r2 with
      | mk l2 c2 =>
          cases l1 with
          | nil =>
              cases hcomp
          | cons hd A =>
              cases hd with
              | mk x s =>
                  cases l2 with
                  | nil =>
                      cases s with
                      | false => cases hcomp
                      | true => cases hcomp
                  | cons h2d B =>
                      cases h2d with
                      | mk y t =>
                          cases compHeadsSound x y s t A B c1 c2 hcomp with
                          | intro hxy hpol =>
                              cases hxy with
                              | refl =>
                                  cases hpol with
                                  | inl pol =>
                                      cases pol with
                                      | intro hs ht =>
                                          cases hs
                                          cases ht
                                          exact resolveRowSat b x A B c1 c2
                                            h1 h2
                                  | inr pol =>
                                      cases pol with
                                      | intro hs ht =>
                                          cases hs
                                          cases ht
                                          exact resolveRowSatSwap b x A B c1 c2
                                            h1 h2

/-- One certified firing preserves validity of the whole row list: a
step from a valid list yields a valid list. -/
theorem stepRPreservesValid : ∀ (g : Nat) (rs rs' : List Row)
    (b : List (Nat × Bool)),
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) →
    engineStepR (g + 1) rs = some rs' →
    ∀ r ∈ rs', rowC r ≤ rowLhs b r := by
  intro g rs rs' b hall hstep
  cases hc : clashFound rs with
  | true =>
      have hnone : engineStepR (g + 1) rs = none := by
        show (if clashFound rs = true then none
          else match resolveFound rs with
            | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
            | none => none) = none
        rw [hc]
        rfl
      rw [hnone] at hstep
      cases hstep
  | false =>
      rw [show engineStepR (g + 1) rs =
          (if clashFound rs = true then none
            else match resolveFound rs with
              | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
              | none => none) from rfl] at hstep
      rw [hc] at hstep
      cases hp : resolveFound rs with
      | none =>
          rw [hp] at hstep
          cases hstep
      | some p =>
          rw [hp] at hstep
          have heq : rs ++ [resolveRow p.1 p.2] = rs' :=
            Option.some.inj hstep
          have hsnd := resolveFoundSound rs p hp
          intro r h
          rw [← heq] at h
          cases memAppendSingleton rs r (resolveRow p.1 p.2) h with
          | inl m => exact hall r m
          | inr e =>
              rw [e]
              exact compResolveValid b p.1 p.2 hsnd.2.2
                (hall p.1 hsnd.1) (hall p.2 hsnd.2.1)

/-- The fuel-bounded resolution run: zero fuel returns the input
list; successor fuel fires one certified step and continues. -/
def engineRunR : Nat → List Row → List Row
  | 0, rs => rs
  | g + 1, rs =>
      match engineStepR (g + 1) rs with
      | some rs' => engineRunR g rs'
      | none => rs

/-- Iterated firing closure: every row of a fuel-bounded resolution
run is valid at every reading that validates the input list. -/
theorem iterRPreservesValid : ∀ (g : Nat) (rs rs' : List Row)
    (b : List (Nat × Bool)),
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) →
    engineRunR g rs = rs' →
    ∀ r ∈ rs', rowC r ≤ rowLhs b r := by
  intro g
  induction g with
  | zero =>
      intro rs rs' b hall hrun
      rw [show engineRunR 0 rs = rs from rfl] at hrun
      rw [← hrun]
      exact hall
  | succ k ih =>
      intro rs rs' b hall hrun
      cases hs : engineStepR (k + 1) rs with
      | none =>
          rw [show engineRunR (k + 1) rs =
              (match engineStepR (k + 1) rs with
                | some rs2 => engineRunR k rs2
                | none => rs) from rfl] at hrun
          rw [hs] at hrun
          rw [← hrun]
          exact hall
      | some mid =>
          have hmid := stepRPreservesValid k rs mid b hall hs
          rw [show engineRunR (k + 1) rs =
              (match engineStepR (k + 1) rs with
                | some rs2 => engineRunR k rs2
                | none => rs) from rfl] at hrun
          rw [hs] at hrun
          exact ih mid rs' b hmid hrun

/-- A halted step freezes the fuel-bounded run at the input list. -/
theorem runRStepNone : ∀ (g : Nat) (rs : List Row),
    engineStepR (g + 1) rs = none → engineRunR (g + 1) rs = rs := by
  intro g rs h
  show (match engineStepR (g + 1) rs with
    | some rs2 => engineRunR g rs2
    | none => rs) = rs
  rw [h]

/-- Clash halts the run: a clashed list is returned untouched. -/
theorem runRClashHalt : ∀ (g : Nat) (rs : List Row),
    clashFound rs = true → engineRunR (g + 1) rs = rs := by
  intro g rs hc
  have hstep : engineStepR (g + 1) rs = none := by
    show (if clashFound rs = true then none
      else match resolveFound rs with
        | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
        | none => none) = none
    rw [hc]
    rfl
  exact runRStepNone g rs hstep

/-- An exhausted detector halts the run: with no clash and no
complementary head pair the fuel-bounded run cannot fire. -/
theorem runRNoPairHalt : ∀ (g : Nat) (rs : List Row),
    clashFound rs = false → resolveFound rs = none →
    engineRunR (g + 1) rs = rs := by
  intro g rs hc hp
  have hstep : engineStepR (g + 1) rs = none := by
    show (if clashFound rs = true then none
      else match resolveFound rs with
        | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
        | none => none) = none
    rw [hc, hp]
    rfl
  exact runRStepNone g rs hstep

/-- Run clash certificate: a clash found in the output of a
fuel-bounded resolution run refutes every reading that validates the
input list — the run's clash is a zero-axiom UNSAT certificate. -/
theorem runRClashRefute : ∀ (g : Nat) (rs : List Row)
    (b : List (Nat × Bool)),
    clashFound (engineRunR g rs) = true →
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) → False := by
  intro g rs b hcl hvalid
  exact clashFoundRefute b (engineRunR g rs) hcl
    (iterRPreservesValid g rs (engineRunR g rs) b hvalid rfl)

/-- The same certificate at a named run output. -/
theorem runRClashRefuteAt : ∀ (g : Nat) (rs rs' : List Row)
    (b : List (Nat × Bool)),
    engineRunR g rs = rs' →
    clashFound rs' = true →
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) → False := by
  intro g rs rs' b hrun hcl hvalid
  rw [← hrun] at hcl
  exact runRClashRefute g rs b hcl hvalid

/-- A validating reading survives saturation: under a reading that
validates the input list, the run output never reports a clash. -/
theorem runRNoClashUnderValid : ∀ (g : Nat) (rs rs' : List Row)
    (b : List (Nat × Bool)),
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) →
    engineRunR g rs = rs' →
    clashFound rs' = false := by
  intro g rs rs' b hvalid hrun
  rw [← hrun]
  cases hc : clashFound (engineRunR g rs) with
  | true =>
      exact False.elim (runRClashRefute g rs b hc hvalid)
  | false =>
      rfl

/-- Membership survives a singleton append on the right. -/
theorem memAppendRight : ∀ (rs : List Row) (x r : Row),
    r ∈ rs → r ∈ rs ++ [x] := by
  intro rs
  induction rs with
  | nil =>
      intro x r h
      cases h
  | cons a as ih =>
      intro x r h
      cases h with
      | head _ => exact List.Mem.head (as ++ [x])
      | tail _ h2 => exact List.Mem.tail a (ih x r h2)

/-- Every input row survives the run: firings only append. -/
theorem memEngineRunR : ∀ (g : Nat) (rs rs' : List Row),
    engineRunR g rs = rs' →
    ∀ r : Row, r ∈ rs → r ∈ rs' := by
  intro g
  induction g with
  | zero =>
      intro rs rs' hrun r hmem
      rw [show engineRunR 0 rs = rs from rfl] at hrun
      rw [← hrun]
      exact hmem
  | succ k ih =>
      intro rs rs' hrun r hmem
      cases hs : engineStepR (k + 1) rs with
      | none =>
          rw [show engineRunR (k + 1) rs =
              (match engineStepR (k + 1) rs with
                | some rs2 => engineRunR k rs2
                | none => rs) from rfl] at hrun
          rw [hs] at hrun
          rw [← hrun]
          exact hmem
      | some mid =>
          cases hcl : clashFound rs with
          | true =>
              have hnone : engineStepR (k + 1) rs = none := by
                show (if clashFound rs = true then none
                  else match resolveFound rs with
                    | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
                    | none => none) = none
                rw [hcl]
                rfl
              rw [hnone] at hs
              cases hs
          | false =>
              cases hp : resolveFound rs with
              | none =>
                  have hnone : engineStepR (k + 1) rs = none := by
                    show (if clashFound rs = true then none
                      else match resolveFound rs with
                        | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
                        | none => none) = none
                    rw [hcl, hp]
                    rfl
                  rw [hnone] at hs
                  cases hs
              | some p =>
                  have hsome : engineStepR (k + 1) rs =
                      some (rs ++ [resolveRow p.1 p.2]) := by
                    show (if clashFound rs = true then none
                      else match resolveFound rs with
                        | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
                        | none => none) =
                        some (rs ++ [resolveRow p.1 p.2])
                    rw [hcl, hp]
                    rfl
                  have hmid : rs ++ [resolveRow p.1 p.2] = mid :=
                    Option.some.inj (hsome.symm.trans hs)
                  rw [show engineRunR (k + 1) rs =
                      (match engineStepR (k + 1) rs with
                        | some rs2 => engineRunR k rs2
                        | none => rs) from rfl] at hrun
                  rw [hs] at hrun
                  have hmem' : r ∈ mid := by
                    rw [← hmid]
                    exact memAppendRight rs (resolveRow p.1 p.2) r hmem
                  exact ih mid rs' hrun r hmem'

/-- Satisfiability invariance under a fuel-bounded run: a reading
validates every output row exactly when it validates every input row. -/
theorem runRValidIff : ∀ (g : Nat) (rs rs' : List Row)
    (b : List (Nat × Bool)),
    engineRunR g rs = rs' →
    ((∀ r ∈ rs', rowC r ≤ rowLhs b r) ↔
      (∀ r ∈ rs, rowC r ≤ rowLhs b r)) := by
  intro g rs rs' b hrun
  refine Iff.intro ?_ ?_
  · intro hall r hmem
    exact hall r (memEngineRunR g rs rs' hrun r hmem)
  · intro hall
    exact iterRPreservesValid g rs rs' b hall hrun

-- Rotation layer: cyclic support rotation is meaning-preserving at
-- every closed-world reading, so an engine rotation step can bring any
-- literal to the head position without changing validity (hand note 38:
-- the head-only firing policy is incomplete without this step).

/-- Cyclic rotation of a support: the head literal moves to the tail. -/
def rotate : List (Nat × Bool) → List (Nat × Bool)
  | [] => []
  | t :: rest => rest ++ [t]

/-- The sealed left side of an append-tail singleton: the rotated sum
commutes around the fold by structural induction. -/
theorem rowLhsRotate : ∀ (b : List (Nat × Bool))
    (ts : List (Nat × Bool)) (t : Nat × Bool),
    sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) (ts ++ [t])) =
      litVal b t.1 t.2 +
        sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) ts) := by
  intro b ts
  induction ts with
  | nil =>
      intro t
      exact rfl
  | cons u rest ih =>
      intro t
      show litVal b u.1 u.2 +
          sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2)
            (rest ++ [t])) =
        litVal b t.1 t.2 +
          (litVal b u.1 u.2 +
            sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) rest))
      rw [ih t]
      calc litVal b u.1 u.2 + (litVal b t.1 t.2 + sumNat (List.map
            (fun q : Nat × Bool => litVal b q.1 q.2) rest))
          = litVal b u.1 u.2 + litVal b t.1 t.2 + sumNat (List.map
              (fun q : Nat × Bool => litVal b q.1 q.2) rest) :=
              (nat_add_assoc (litVal b u.1 u.2) (litVal b t.1 t.2)
                (sumNat (List.map
                  (fun q : Nat × Bool => litVal b q.1 q.2) rest))).symm
        _ = litVal b t.1 t.2 + litVal b u.1 u.2 + sumNat (List.map
              (fun q : Nat × Bool => litVal b q.1 q.2) rest) :=
              congrArg (fun q => q + sumNat (List.map
                (fun q : Nat × Bool => litVal b q.1 q.2) rest))
                (nat_add_comm (litVal b u.1 u.2) (litVal b t.1 t.2))
        _ = litVal b t.1 t.2 + (litVal b u.1 u.2 + sumNat (List.map
              (fun q : Nat × Bool => litVal b q.1 q.2) rest)) :=
              nat_add_assoc (litVal b t.1 t.2) (litVal b u.1 u.2)
                (sumNat (List.map
                  (fun q : Nat × Bool => litVal b q.1 q.2) rest))

/-- The same rotation identity at the row left-side notation. -/
theorem rowLhsRotateCons : ∀ (b : List (Nat × Bool))
    (t : Nat × Bool) (ts : List (Nat × Bool)) (c : Nat),
    rowLhs b (mkRow (rotate (t :: ts)) c) =
      litVal b t.1 t.2 + rowLhs b (mkRow ts c) :=
  fun b t ts c => rowLhsRotate b ts t

/-- Rotation soundness: a valid row remains valid after rotation, at
every closed-world reading, for every nonempty support. -/
theorem rowRotateValid : ∀ (b : List (Nat × Bool))
    (t : Nat × Bool) (ts : List (Nat × Bool)) (c : Nat),
    rowC (mkRow (t :: ts) c) ≤ rowLhs b (mkRow (t :: ts) c) →
    rowC (mkRow (rotate (t :: ts)) c) ≤
      rowLhs b (mkRow (rotate (t :: ts)) c) := by
  intro b t ts c h
  exact Nat.le_trans h
    (Nat.le_of_eq ((rowLhsRotateCons b t ts c).symm))

/-- Empty-row invalidity: a row with empty support and positive
constant is invalid at every closed-world reading. -/
theorem emptyRowInvalid : ∀ (b : List (Nat × Bool)) (c : Nat),
    1 ≤ c →
    ¬ (rowC (mkRow ([] : List (Nat × Bool)) c) ≤
      rowLhs b (mkRow ([] : List (Nat × Bool)) c)) := by
  intro b c hc hv
  exact Nat.not_succ_le_zero 0 (Nat.le_trans hc hv)

/-- The lowered unit exactly cancels the increment, structurally. -/
theorem addOneSubOne : ∀ (n : Nat), n + 1 - 1 = n := by
  intro n
  cases n with
  | zero => rfl
  | succ u => rfl

/-- Boolean absorption soundness: for a zero-one valued literal,
removing one copy of a repeated literal and lowering the constant by
one preserves validity — the contraction rule that turns duplicated
resolvent occurrences into units. -/
theorem absorbValid : ∀ (b : List (Nat × Bool)) (x : Nat) (s : Bool)
    (A : List (Nat × Bool)) (c : Nat),
    c ≤ litVal b x s +
      (litVal b x s +
        sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A)) →
    c - 1 ≤ litVal b x s +
      sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A) := by
  intro b x s A c hv
  rw [← nat_add_assoc (litVal b x s) (litVal b x s)
    (sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A))] at hv
  have hv1 : litVal b x s ≤ 1 := litValLeOne b x s
  have hmid : litVal b x s +
      sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A) ≤
      sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A) + 1 :=
    Nat.le_trans
      (nat_add_le_add hv1 (nat_le_refl
        (sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A))))
      (Nat.le_of_eq (nat_add_comm 1
        (sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A))))
  have hcalc : litVal b x s + litVal b x s +
      sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A) ≤
      (litVal b x s +
        sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A)) + 1 :=
    Nat.le_trans
      (Nat.le_of_eq
        (nat_add_assoc (litVal b x s) (litVal b x s)
          (sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A))))
      (Nat.le_trans
        (nat_add_le_add (nat_le_refl (litVal b x s)) hmid)
        (Nat.le_of_eq
          (Eq.symm (nat_add_assoc (litVal b x s)
            (sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A))
            1))))
  exact Nat.le_trans
    (Nat.le_trans (Nat.sub_le_sub_right hv 1) (Nat.sub_le_sub_right hcalc 1))
    (Nat.le_of_eq
      (addOneSubOne
        (litVal b x s +
          sumNat (List.map (fun q : Nat × Bool => litVal b q.1 q.2) A))))

/-- Rotation preserves the support size: the budget of the firing
layer is unaffected by rotation steps. -/
theorem rotateLength : ∀ (ts : List (Nat × Bool)),
    (rotate ts).length = ts.length := by
  intro ts
  cases ts with
  | nil => rfl
  | cons t rest =>
      exact Eq.trans (listLenAppend rest [t])
        (Eq.trans
          (congrArg (fun q => q + rest.length) (rfl : [t].length = 1))
          (nat_add_comm 1 rest.length))

-- Extended engine soundness layer: the empty-row clash detector and
-- the absorption and rotation steps that make rotation-complete
-- saturation able to derive refutations (hand note 38 roadmap).

/-- Positivity decider for Nat, structural and total. -/
def natPosB : Nat → Bool
  | 0 => false
  | _ + 1 => true

/-- The positivity decider is sound. -/
theorem natPosBSound : ∀ (c : Nat), natPosB c = true → 1 ≤ c := by
  intro c
  cases c with
  | zero =>
      intro h
      cases h
  | succ u =>
      intro _
      exact Nat.le_add_left 1 u

/-- Empty-row clash detector: a row with empty support and positive
constant is an immediate refutation at every reading. -/
def detectEmpty : Row → Bool
  | (ts, c) =>
      match ts with
      | [] => natPosB c
      | _ :: _ => false

/-- The empty-row detector is sound: a detected row is invalid at
every closed-world reading, so a valid list contains none. -/
theorem detectEmptyInvalid : ∀ (r : Row) (b : List (Nat × Bool)),
    detectEmpty r = true → ¬ (rowC r ≤ rowLhs b r) := by
  intro r b h hv
  cases r with
  | mk ts c =>
      cases ts with
      | nil =>
          exact emptyRowInvalid b c (natPosBSound c h) hv
      | cons t rest =>
          cases h
/-- Head-duplication detector: the two leading support entries are the
same literal, so the absorption rule applies. -/
def headDup (r : Row) : Bool :=
  match r.1 with
  | [] => false
  | t :: rest =>
      match rest with
      | [] => false
      | u :: _ => litEq t u

/-- The absorbed row: drop one copy of the duplicated head literal and
lower the constant by one. -/
def absorbRow (r : Row) : Row :=
  match r.1 with
  | _ :: rest => mkRow rest (rowC r - 1)
  | [] => mkRow [] (rowC r)

/-- The Bool equality decider is sound. -/
theorem boolEqTrue : ∀ (a b : Bool), boolEq a b = true → a = b := by
  intro a
  cases a with
  | false =>
      intro b h
      cases b with
      | false => rfl
      | true => cases h
  | true =>
      intro b h
      cases b with
      | false => cases h
      | true => rfl

/-- The literal equality decider is sound. -/
theorem litEqTrue : ∀ (p q : Nat × Bool), litEq p q = true → p = q := by
  intro p q h
  cases p with
  | mk x s =>
      cases q with
      | mk y t =>
          have h2 : (if natEqB x y then boolEq s t else false) = true := h
          cases hx : natEqB x y with
          | false =>
              rw [hx] at h2
              cases h2
          | true =>
              rw [hx] at h2
              cases hs : boolEq s t with
              | false =>
                  rw [hs] at h2
                  cases h2
              | true =>
                  exact Eq.trans
                    (congrArg (fun v : Nat => (v, s)) (natEqBTrueEq x y hx))
                    (congrArg (fun w : Bool => (y, w)) (boolEqTrue s t hs))

/-- Absorption step soundness: from a certified duplicated head, the
absorbed row is valid at every reading validating the parent. -/
theorem absorbStepValid : ∀ (b : List (Nat × Bool)) (r : Row),
    headDup r = true →
    rowC r ≤ rowLhs b r →
    rowC (absorbRow r) ≤ rowLhs b (absorbRow r) := by
  intro b r hdup hv
  cases r with
  | mk ts c =>
      cases ts with
      | nil => cases hdup
      | cons t rest =>
          cases rest with
          | nil => cases hdup
          | cons u rest2 =>
              have htu : t = u := litEqTrue t u hdup
              have hv2 :
                  c ≤ litVal b t.1 t.2 +
                    (litVal b u.1 u.2 +
                      sumNat (List.map
                        (fun q : Nat × Bool => litVal b q.1 q.2) rest2)) := hv
              rw [← htu] at hv2
              have hconc := absorbValid b t.1 t.2 rest2 c hv2
              rw [htu] at hconc
              show c - 1 ≤ litVal b u.1 u.2 +
                sumNat (List.map
                  (fun q : Nat × Bool => litVal b q.1 q.2) rest2)
              exact hconc

/-- Rotation step soundness: the rotated copy of any row is valid at
every reading validating the row. -/
theorem rotateStepValid : ∀ (b : List (Nat × Bool)) (r : Row),
    rowC r ≤ rowLhs b r →
    rowC (mkRow (rotate r.1) (rowC r)) ≤
      rowLhs b (mkRow (rotate r.1) (rowC r)) := by
  intro b r hv
  cases r with
  | mk ts c =>
      cases ts with
      | nil => exact hv
      | cons t rest => exact rowRotateValid b t rest c hv

-- Extended engine: one ordered step resolving, absorbing or rotating,
-- followed by the fuel-bounded extended run and its validity closure.

/-- Scan for the first row whose head is duplicated. -/
def scanDup : List Row → Option Row
  | [] => none
  | r :: rest =>
      if headDup r = true then some r else scanDup rest

/-- A duplicated-head scan hit is a member of the scanned list. -/
theorem scanDupSound : ∀ (rs : List Row) (r : Row),
    scanDup rs = some r → r ∈ rs ∧ headDup r = true := by
  intro rs
  induction rs with
  | nil =>
      intro r h
      cases h
  | cons x xs ih =>
      intro r h
      rw [scanDup] at h
      cases hd : headDup x with
      | true =>
          rw [hd] at h
          have er : x = r := Option.some.inj h
          rw [← er]
          exact And.intro (List.Mem.head xs) hd
      | false =>
          rw [hd] at h
          cases ih r h with
          | intro m1 hc2 =>
              exact And.intro (List.Mem.tail x m1) hc2

/-- Scan for the first row with nonempty support (a rotation target). -/
def scanRot : List Row → Option Row
  | [] => none
  | r :: rest =>
      match r.1 with
      | _ :: _ => some r
      | [] => scanRot rest

/-- A rotation scan hit is a member of the scanned list. -/
theorem scanRotMem : ∀ (rs : List Row) (r : Row),
    scanRot rs = some r → r ∈ rs := by
  intro rs
  induction rs with
  | nil =>
      intro r h
      cases h
  | cons x xs ih =>
      intro r h
      rw [scanRot] at h
      cases hx : x.1 with
      | cons t rest =>
          rw [hx] at h
          have er : x = r := Option.some.inj h
          rw [← er]
          exact List.Mem.head xs
      | nil =>
          rw [hx] at h
          exact List.Mem.tail x (ih r h)

/-- Any append step preserves whole-list validity when the appended
row is itself valid. -/
theorem stepPreservesGeneral : ∀ (b : List (Nat × Bool))
    (rs rs' : List Row) (r : Row),
    rs' = rs ++ [r] →
    (∀ x ∈ rs, rowC x ≤ rowLhs b x) →
    rowC r ≤ rowLhs b r →
    ∀ x ∈ rs', rowC x ≤ rowLhs b x := by
  intro b rs rs' r heq hall hrv x hx
  rw [heq] at hx
  cases memAppendSingleton rs x r hx with
  | inl m => exact hall x m
  | inr e =>
      rw [e]
      exact hrv

/-- The extended engine step: resolve a certified pair, else absorb the
first duplicated head, else rotate the first nonempty support. -/
def engineStepRX (fuel : Nat) (rs : List Row) : Option (List Row) :=
  match fuel with
  | 0 => none
  | g + 1 =>
      if clashFound rs = true then none
      else
        match resolveFound rs with
        | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
        | none =>
            match scanDup rs with
            | some r => some (rs ++ [absorbRow r])
            | none =>
                match scanRot rs with
                | some r => some (rs ++ [mkRow (rotate r.1) (rowC r)])
                | none => none

/-- One extended firing preserves validity of the whole list. -/
theorem engineStepRXPreservesValid : ∀ (g : Nat) (rs rs' : List Row)
    (b : List (Nat × Bool)),
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) →
    engineStepRX (g + 1) rs = some rs' →
    ∀ r ∈ rs', rowC r ≤ rowLhs b r := by
  intro g rs rs' b hall hstep
  cases hc : clashFound rs with
  | true =>
      have hnone : engineStepRX (g + 1) rs = none := by
        show (if clashFound rs = true then none
          else match resolveFound rs with
            | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
            | none =>
                match scanDup rs with
                | some r => some (rs ++ [absorbRow r])
                | none =>
                    match scanRot rs with
                    | some r => some (rs ++ [mkRow (rotate r.1) (rowC r)])
                    | none => none) = none
        rw [hc]
        rfl
      rw [hnone] at hstep
      cases hstep
  | false =>
      rw [show engineStepRX (g + 1) rs =
          (if clashFound rs = true then none
            else match resolveFound rs with
              | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
              | none =>
                  match scanDup rs with
                  | some r => some (rs ++ [absorbRow r])
                  | none =>
                      match scanRot rs with
                      | some r => some (rs ++ [mkRow (rotate r.1) (rowC r)])
                      | none => none) from rfl] at hstep
      rw [hc] at hstep
      cases hp : resolveFound rs with
      | some p =>
          rw [hp] at hstep
          have heq : rs ++ [resolveRow p.1 p.2] = rs' :=
            Option.some.inj hstep
          have hsnd := resolveFoundSound rs p hp
          exact stepPreservesGeneral b rs rs' (resolveRow p.1 p.2) heq.symm hall
            (compResolveValid b p.1 p.2 hsnd.2.2
              (hall p.1 hsnd.1) (hall p.2 hsnd.2.1))
      | none =>
          rw [hp] at hstep
          cases hdp : scanDup rs with
          | some r =>
              rw [hdp] at hstep
              have heq : rs ++ [absorbRow r] = rs' :=
                Option.some.inj hstep
              have hsnd := scanDupSound rs r hdp
              exact stepPreservesGeneral b rs rs' (absorbRow r) heq.symm hall
                (absorbStepValid b r hsnd.2
                  (hall r hsnd.1))
          | none =>
              rw [hdp] at hstep
              cases hr : scanRot rs with
              | some r =>
                  rw [hr] at hstep
                  have heq : rs ++ [mkRow (rotate r.1) (rowC r)] = rs' :=
                    Option.some.inj hstep
                  exact stepPreservesGeneral b rs rs'
                    (mkRow (rotate r.1) (rowC r)) heq.symm hall
                    (rotateStepValid b r
                      (hall r (scanRotMem rs r hr)))
              | none =>
                  rw [hr] at hstep
                  cases hstep

/-- The fuel-bounded extended run. -/
def engineRunRX : Nat → List Row → List Row
  | 0, rs => rs
  | g + 1, rs =>
      match engineStepRX (g + 1) rs with
      | some rs' => engineRunRX g rs'
      | none => rs

/-- Extended-run validity closure: every row of an extended run is
valid at every reading that validates the input list. -/
theorem iterRXPreservesValid : ∀ (g : Nat) (rs rs' : List Row)
    (b : List (Nat × Bool)),
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) →
    engineRunRX g rs = rs' →
    ∀ r ∈ rs', rowC r ≤ rowLhs b r := by
  intro g
  induction g with
  | zero =>
      intro rs rs' b hall hrun
      rw [show engineRunRX 0 rs = rs from rfl] at hrun
      rw [← hrun]
      exact hall
  | succ k ih =>
      intro rs rs' b hall hrun
      cases hs : engineStepRX (k + 1) rs with
      | none =>
          rw [show engineRunRX (k + 1) rs =
              (match engineStepRX (k + 1) rs with
                | some rs2 => engineRunRX k rs2
                | none => rs) from rfl] at hrun
          rw [hs] at hrun
          rw [← hrun]
          exact hall
      | some mid =>
          have hmid := engineStepRXPreservesValid k rs mid b hall hs
          rw [show engineRunRX (k + 1) rs =
              (match engineStepRX (k + 1) rs with
                | some rs2 => engineRunRX k rs2
                | none => rs) from rfl] at hrun
          rw [hs] at hrun
          exact ih mid rs' b hmid hrun

/-- List-level empty-row detector. -/
def anyEmpty : List Row → Bool
  | [] => false
  | r :: rest =>
      if detectEmpty r = true then true else anyEmpty rest

/-- A detected empty row refutes whole-list validity. -/
theorem anyEmptySound : ∀ (rs : List Row) (b : List (Nat × Bool)),
    anyEmpty rs = true → ¬ (∀ r ∈ rs, rowC r ≤ rowLhs b r) := by
  intro rs
  induction rs with
  | nil =>
      intro b h hall
      cases h
  | cons x xs ih =>
      intro b h hall
      rw [anyEmpty] at h
      cases hd : detectEmpty x with
      | true =>
          rw [hd] at h
          exact detectEmptyInvalid x b hd (hall x (List.Mem.head xs))
      | false =>
          rw [hd] at h
          exact ih b h (fun y hy => hall y (List.Mem.tail x hy))

/-- Under a validating reading, the extended run output contains no
empty refutation row. -/
theorem runRXNoEmpty : ∀ (g : Nat) (rs rs' : List Row)
    (b : List (Nat × Bool)),
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) →
    engineRunRX g rs = rs' →
    anyEmpty rs' = false := by
  intro g rs rs' b hall hrun
  cases he : anyEmpty rs' with
  | true =>
      exact False.elim
        (anyEmptySound rs' b he
          (iterRXPreservesValid g rs rs' b hall hrun))
  | false =>
      rfl

-- Pin-cover model layer: the completeness half.  A saturated,
-- clash-free run output has uniform pinned heads and unit-bounded
-- constants, and the pin-cover reading validates every row at once.

/-- The pinned heads of a row list: the head literal of every
nonempty row, collected into a closed-world reading. -/
def headList : List Row → List (Nat × Bool)
  | [] => []
  | r :: rest =>
      match r.1 with
      | [] => headList rest
      | h :: _ => h :: headList rest

/-- A nonempty row's head is pinned by its list. -/
theorem headListMem : ∀ (rs : List Row) (ts : List (Nat × Bool))
    (c : Nat) (h : Nat × Bool) (t : List (Nat × Bool)),
    (mkRow ts c) ∈ rs → ts = h :: t → h ∈ headList rs := by
  intro rs
  induction rs with
  | nil =>
      intro ts c h t hm
      cases hm
  | cons x xs ih =>
      intro ts c h t hm heq
      cases htx : x.1 with
      | nil =>
          rw [headList]
          rw [htx]
          cases hm with
          | head _ =>
              have hts : ts = [] := htx
              rw [hts] at heq
              cases heq
          | tail _ h2 =>
              exact ih ts c h t h2 heq
      | cons k rest =>
          rw [headList]
          cases hm with
          | head _ =>
              have h2 : ts = k :: rest := htx
              rw [h2] at heq
              have hkh : k = h :=
                congrArg
                  (fun ts : List (Nat × Bool) =>
                    match ts with | [] => k | x :: _ => x)
                  heq
              rw [htx]
              rw [hkh]
              exact List.Mem.head (headList xs)
          | tail _ h2 =>
              rw [htx]
              exact List.Mem.tail k (ih ts c h t h2 heq)

/-- The closed-world lookup at a variable whose pinned entries all
share one polarity returns exactly that polarity. -/
theorem lookupFirstUniform :
    ∀ (as : List (Nat × Bool)) (x : Nat) (s : Bool),
      (x, s) ∈ as →
      (∀ u ∈ as, u.1 = x → u.2 = s) →
      SFT.InformationScience.EncodingMaps.lookupFirst as x = some s := by
  intro as
  induction as with
  | nil =>
      intro x s hin
      cases hin
  | cons a rest ih =>
      intro x s hin hunif
      cases hmem : a with
      | mk y t =>
          show (if y = x then some t
            else SFT.InformationScience.EncodingMaps.lookupFirst rest x) =
            some s
          cases Nat.decEq y x with
          | isTrue hyx =>
              rw [hmem] at hunif
              rw [if_pos hyx]
              have hts : t = s :=
                hunif (y, t) (List.Mem.head rest) hyx
              exact congrArg (fun w : Bool => some w) hts
          | isFalse hyx =>
              rw [hmem] at hunif hin
              rw [if_neg hyx]
              cases hin with
              | head _ =>
                  exact (hyx rfl).elim
              | tail _ h2 =>
                  exact ih x s h2
                    (fun u hu hut =>
                      hunif u (List.Mem.tail (y, t) hu) hut)

/-- A uniform pinned literal evaluates to one at its reading. -/
theorem litValPinnedHeads : ∀ (as : List (Nat × Bool)) (x : Nat) (s : Bool),
    (x, s) ∈ as →
    (∀ u ∈ as, u.1 = x → u.2 = s) →
    litVal as x s = 1 := by
  intro as x s hin hunif
  have hlk := lookupFirstUniform as x s hin hunif
  cases s with
  | false =>
      show 1 -
        Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst as x) = 1
      rw [hlk]
      rfl
  | true =>
      show Rac.valbOf
        (SFT.InformationScience.EncodingMaps.lookupFirst as x) = 1
      rw [hlk]
      rfl

/-- Model existence by pin cover: a row list whose pinned heads are
uniform, whose nonempty rows carry constant at most one and whose
empty rows carry constant zero, is validated wholesale by the
pin-cover reading headList rs — the saturated clash-free output is
satisfiable, witnessed by construction. -/
theorem pinCoverModel : ∀ (rs : List Row),
    (∀ u ∈ headList rs, ∀ v ∈ headList rs, u.1 = v.1 → u.2 = v.2) →
    (∀ r ∈ rs, match r.1 with
      | [] => rowC r = 0
      | _ :: _ => rowC r ≤ 1) →
    ∀ r ∈ rs, rowC r ≤ rowLhs (headList rs) r := by
  intro rs hunif hbound r hmem
  cases r with
  | mk ts c =>
      cases ts with
      | nil =>
          have h0 := hbound (mkRow [] c) hmem
          rw [show rowC (mkRow [] c) = c from rfl] at h0
          rw [h0]
          exact Nat.zero_le _
      | cons h t =>
          have hc := hbound (mkRow (h :: t) c) hmem
          have hpin : h ∈ headList rs :=
            headListMem rs (h :: t) c h t hmem rfl
          have hval : litVal (headList rs) h.1 h.2 = 1 :=
            litValPinnedHeads (headList rs) h.1 h.2 hpin
              (fun v hv => hunif v hv h hpin)
          show c ≤ litVal (headList rs) h.1 h.2 +
            sumNat (List.map (fun q : Nat × Bool =>
              litVal (headList rs) q.1 q.2) t)
          rw [hval]
          exact Nat.le_trans hc (Nat.le_add_right 1 _)

-- Saturation completeness package: a resolved-pair-free, clash-free,
-- empty-free run output has uniform pinned heads, so the pin-cover
-- reading is a concrete model of the whole run and of the input.

/-- The Nat equality decider is symmetric. -/
theorem natEqBSymm : ∀ (x y : Nat), natEqB x y = natEqB y x := by
  intro x
  induction x with
  | zero =>
      intro y
      cases y with
      | zero => rfl
      | succ k => rfl
  | succ u ih =>
      intro y
      cases y with
      | zero => rfl
      | succ v => exact ih v

/-- The complementary-head detector is symmetric in its two rows. -/
theorem compHeadsSwap : ∀ (r1 r2 : Row),
    compHeads r1 r2 = compHeads r2 r1 := by
  intro r1 r2
  rw [compHeads]
  cases h1 : headLit r1 with
  | none =>
      cases h2 : headLit r2 with
      | none =>
          rw [compHeads, h1, h2]
      | some p2 =>
          rw [compHeads, h1, h2]
          cases p2 with
          | mk y t =>
              cases t with
              | false => rfl
              | true => rfl
  | some p1 =>
      cases h2 : headLit r2 with
      | none =>
          rw [compHeads, h1, h2]
          cases p1 with
          | mk x s =>
              cases s with
              | false => rfl
              | true => rfl
      | some p2 =>
          rw [compHeads, h1, h2]
          cases p1 with
          | mk x s =>
              cases p2 with
              | mk y t =>
                  cases s with
                  | false =>
                      cases t with
                      | false => rfl
                      | true => exact natEqBSymm x y
                  | true =>
                      cases t with
                      | false => exact natEqBSymm x y
                      | true => rfl

/-- No row is complementary to itself: equal heads never clash. -/
theorem compHeadsSame : ∀ (r : Row), compHeads r r = false := by
  intro r
  rw [compHeads]
  cases h : headLit r with
  | none => rfl
  | some p =>
      cases p with
      | mk x s =>
          cases s with
          | false => rfl
          | true => rfl

/-- An exhausted scan certifies every scanned row non-complementary. -/
theorem scanCompNone : ∀ (r : Row) (ss : List Row) (s2 : Row),
    scanComp r ss = none → s2 ∈ ss → compHeads r s2 = false := by
  intro r ss
  induction ss with
  | nil =>
      intro s2 h hm
      cases hm
  | cons x xs ih =>
      intro s2 h hm
      rw [scanComp] at h
      cases hb : compHeads r x with
      | true =>
          rw [hb] at h
          cases h
      | false =>
          rw [hb] at h
          cases hm with
          | head _ => exact hb
          | tail _ h2 => exact ih s2 h h2

/-- An exhausted detector means no complementary head pair among the
members: the saturation condition is exactly head-compatibility. -/
theorem noCompPair : ∀ (rs : List Row) (r1 r2 : Row),
    resolveFound rs = none → r1 ∈ rs → r2 ∈ rs →
    compHeads r1 r2 = false := by
  intro rs
  induction rs with
  | nil =>
      intro r1 r2 h m1
      cases m1
  | cons x xs ih =>
      intro r1 r2 h m1 m2
      rw [resolveFound] at h
      cases hsc : scanComp x xs with
      | some p =>
          rw [hsc] at h
          cases h
      | none =>
          rw [hsc] at h
          cases m1 with
          | head _ =>
              cases m2 with
              | head _ =>
                  exact compHeadsSame x
              | tail _ m2b =>
                  exact scanCompNone x xs r2 hsc m2b
          | tail _ m1b =>
              cases m2 with
              | head _ =>
                  rw [compHeadsSwap r1 x]
                  exact scanCompNone x xs r1 hsc m1b
              | tail _ m2b =>
                  exact ih r1 r2 h m1b m2b

/-- Every pinned literal comes from the head of an actual member row. -/
theorem headListExists : ∀ (rs : List Row) (h : Nat × Bool),
    h ∈ headList rs →
    ∃ (r : Row) (t : List (Nat × Bool)), r ∈ rs ∧ r.1 = h :: t := by
  intro rs
  induction rs with
  | nil =>
      intro h hm
      cases hm
  | cons x xs ih =>
      intro h hm
      cases hx : x.1 with
      | nil =>
          rw [headList] at hm
          rw [hx] at hm
          cases ih h hm with
          | intro r hr =>
              cases hr with
              | intro t ht =>
                  exact Exists.intro r
                    (Exists.intro t
                      (And.intro (List.Mem.tail x ht.1) ht.2))
      | cons k rest =>
          rw [headList] at hm
          rw [hx] at hm
          cases hm with
          | head _ =>
              exact Exists.intro x
                (Exists.intro rest (And.intro (List.Mem.head xs) hx))
          | tail _ h2 =>
              cases ih h h2 with
              | intro r hr =>
                  cases hr with
                  | intro t ht =>
                      exact Exists.intro r
                        (Exists.intro t
                          (And.intro (List.Mem.tail x ht.1) ht.2))

/-- With no complementary head pair, pinned heads sharing a variable
share their polarity: the pin cover is a consistent reading. -/
theorem headListUniformOfNoPair : ∀ (rs : List Row),
    (∀ r1 ∈ rs, ∀ r2 ∈ rs, compHeads r1 r2 = false) →
    ∀ u ∈ headList rs, ∀ v ∈ headList rs, u.1 = v.1 → u.2 = v.2 := by
  intro rs hno u hu v hv hvar
  cases headListExists rs u hu with
  | intro r1 hr1 =>
      cases hr1 with
      | intro t1 ht1 =>
          cases headListExists rs v hv with
          | intro r2 hr2 =>
              cases hr2 with
              | intro t2 ht2 =>
                  cases u with
                  | mk x s =>
                      cases v with
                      | mk y t =>
                          have hxy : x = y := hvar
                          cases r1 with
                          | mk ts1 c1 =>
                              cases r2 with
                              | mk ts2 c2 =>
                                  have hcomp :
                                      compHeads (ts1, c1) (ts2, c2) = false :=
                                    hno (ts1, c1) ht1.1 (ts2, c2) ht2.1
                                  cases s with
                                  | false =>
                                      cases t with
                                      | false => rfl
                                      | true =>
                                          have h1r :
                                              ts1 = (x, false) :: t1 := ht1.2
                                          have h2r :
                                              ts2 = (y, true) :: t2 := ht2.2
                                          have htrue :
                                              compHeads (ts1, c1) (ts2, c2) =
                                                true := by
                                            rw [h1r, h2r]
                                            show natEqB x y = true
                                            rw [hxy]
                                            exact natEqBRefl y
                                          rw [htrue] at hcomp
                                          cases hcomp
                                  | true =>
                                      cases t with
                                      | false =>
                                          have h1r :
                                              ts1 = (x, true) :: t1 := ht1.2
                                          have h2r :
                                              ts2 = (y, false) :: t2 := ht2.2
                                          have htrue :
                                              compHeads (ts1, c1) (ts2, c2) =
                                                true := by
                                            rw [h1r, h2r]
                                            show natEqB x y = true
                                            rw [hxy]
                                            exact natEqBRefl y
                                          rw [htrue] at hcomp
                                          cases hcomp
                                      | true => rfl

/-- An empty row passing the empty detector carries zero constant. -/
theorem detectEmptyFalseZero : ∀ (r : Row),
    detectEmpty r = false → r.1 = [] → rowC r = 0 := by
  intro r
  cases r with
  | mk ts c =>
      intro hd hnil
      cases ts with
      | nil =>
          cases c with
          | zero => rfl
          | succ k => cases hd
      | cons h t => cases hnil

/-- An empty-free list leaves only zero constants on empty rows. -/
theorem anyEmptyFalseZero : ∀ (rs : List Row) (r : Row),
    anyEmpty rs = false → r ∈ rs → r.1 = [] → rowC r = 0 := by
  intro rs
  induction rs with
  | nil =>
      intro r h hm
      cases hm
  | cons x xs ih =>
      intro r h hm hnil
      rw [anyEmpty] at h
      cases hd : detectEmpty x with
      | true =>
          rw [hd] at h
          cases h
      | false =>
          rw [hd] at h
          cases hm with
          | head _ =>
              exact detectEmptyFalseZero _ hd hnil
          | tail _ h2 =>
              exact ih r h h2 hnil

/-- Model existence for a saturated run output: a resolution run that
halts with no complementary head pair and no empty refutation row,
whose rows are clause-bounded, is validated wholesale by the pin-cover
reading — at the output and, by satisfiability invariance, at the
input. This is the completeness half of the b-free resolution decider. -/
theorem runRSatModel : ∀ (g : Nat) (rs rs' : List Row),
    engineRunR g rs = rs' →
    resolveFound rs' = none →
    anyEmpty rs' = false →
    (∀ r ∈ rs', match r.1 with
      | [] => rowC r = 0
      | _ :: _ => rowC r ≤ 1) →
    ∃ b : List (Nat × Bool),
      (∀ r ∈ rs', rowC r ≤ rowLhs b r) ∧
        (∀ r ∈ rs, rowC r ≤ rowLhs b r) := by
  intro g rs rs' hrun hnone hne hbound
  have hno : ∀ r1 ∈ rs', ∀ r2 ∈ rs', compHeads r1 r2 = false :=
    fun r1 m1 r2 m2 => noCompPair rs' r1 r2 hnone m1 m2
  have hmodel := pinCoverModel rs'
    (headListUniformOfNoPair rs' hno) hbound
  exact Exists.intro (headList rs')
    (And.intro hmodel
      ((runRValidIff g rs rs' (headList rs') hrun).mp hmodel))

/-- The resolvent constant of two unit-bounded certified rows stays
within the unit bound: two parents of constant at most one produce a
resolvent of constant at most one. -/
theorem resolventConstBound : ∀ (c1 c2 : Nat),
    c1 ≤ 1 → c2 ≤ 1 → c1 + c2 - 1 ≤ 1 := by
  intro c1 c2 h1 h2
  have hsum : c1 + c2 ≤ 1 + 1 := Nat.add_le_add h1 h2
  exact Nat.le_trans (Nat.sub_le_sub_right hsum 1)
    (Nat.le_of_eq (rfl : (1 + 1 - 1 : Nat) = 1))

/-- The resolvent row of two unit-bounded complementary-head rows is
unit-bounded. -/
theorem resolveRowCLeOne : ∀ (r1 r2 : Row),
    rowC r1 ≤ 1 → rowC r2 ≤ 1 →
    compHeads r1 r2 = true →
    rowC (resolveRow r1 r2) ≤ 1 := by
  intro r1 r2 h1 h2 hcomp
  cases r1 with
  | mk ts1 c1 =>
      cases r2 with
      | mk ts2 c2 =>
          cases ts1 with
          | nil => cases hcomp
          | cons l1 A =>
              cases ts2 with
              | nil =>
                  cases l1 with
                  | mk v1 s1 =>
                      cases s1 with
                      | false => cases hcomp
                      | true => cases hcomp
              | cons l2 B =>
                  show c1 + c2 - 1 ≤ 1
                  exact resolventConstBound c1 c2 h1 h2

/-- Unit-bound preservation: every row of a fuel-bounded resolution
run has constant at most one whenever the input rows do. -/
theorem runRBound1 : ∀ (g : Nat) (rs rs' : List Row),
    engineRunR g rs = rs' →
    (∀ r ∈ rs, rowC r ≤ 1) →
    (∀ r ∈ rs', rowC r ≤ 1) := by
  intro g
  induction g with
  | zero =>
      intro rs rs' hrun hall r hmem
      rw [show engineRunR 0 rs = rs from rfl] at hrun
      rw [← hrun] at hmem
      exact hall r hmem
  | succ k ih =>
      intro rs rs' hrun hall
      rw [show engineRunR (k + 1) rs =
          (match engineStepR (k + 1) rs with
            | some rs2 => engineRunR k rs2
            | none => rs) from rfl] at hrun
      cases hs : engineStepR (k + 1) rs with
      | none =>
          rw [hs] at hrun
          rw [← hrun]
          exact hall
      | some mid =>
          rw [hs] at hrun
          apply ih mid rs' hrun
          intro r hrm
          cases hc : clashFound rs with
          | true =>
              have hstep1 : engineStepR (k + 1) rs = none := by
                show (if clashFound rs = true then none
                  else match resolveFound rs with
                    | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
                    | none => none) = none
                rw [hc]
                rfl
              rw [hstep1] at hs
              cases hs
          | false =>
              cases hp : resolveFound rs with
              | none =>
                  have hstep1 : engineStepR (k + 1) rs = none := by
                    show (if clashFound rs = true then none
                      else match resolveFound rs with
                        | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
                        | none => none) = none
                    rw [hc, hp]
                    rfl
                  rw [hstep1] at hs
                  cases hs
              | some p =>
                  have hstep2 : engineStepR (k + 1) rs =
                      some (rs ++ [resolveRow p.1 p.2]) := by
                    show (if clashFound rs = true then none
                      else match resolveFound rs with
                        | some (r1, r2) => some (rs ++ [resolveRow r1 r2])
                        | none => none) =
                        some (rs ++ [resolveRow p.1 p.2])
                    rw [hc, hp]
                    rfl
                  have heq : rs ++ [resolveRow p.1 p.2] = mid :=
                    Option.some.inj (hstep2.symm.trans hs)
                  rw [← heq] at hrm
                  cases memAppendSingleton rs r (resolveRow p.1 p.2) hrm with
                  | inl hmem => exact hall r hmem
                  | inr he =>
                      have hsnd := resolveFoundSound rs p hp
                      rw [he]
                      exact resolveRowCLeOne p.1 p.2
                        (hall p.1 hsnd.1) (hall p.2 hsnd.2.1) hsnd.2.2

/-- Completeness for unit-bounded inputs: a resolution run halting
with no complementary head pair and no empty refutation row, whose
input rows all carry constant at most one, is validated wholesale by
the pin-cover reading at the output and at the input. The match-form
bound hypothesis of the pin-cover model is discharged here from the
input bound and the empty-free halt. -/
theorem runRSatBounded : ∀ (g : Nat) (rs rs' : List Row),
    engineRunR g rs = rs' →
    resolveFound rs' = none →
    anyEmpty rs' = false →
    (∀ r ∈ rs, rowC r ≤ 1) →
    ∃ b : List (Nat × Bool),
      (∀ r ∈ rs', rowC r ≤ rowLhs b r) ∧
        (∀ r ∈ rs, rowC r ≤ rowLhs b r) := by
  intro g rs rs' hrun hnone hne hall
  have hbound : ∀ r ∈ rs', match r.1 with
      | [] => rowC r = 0
      | _ :: _ => rowC r ≤ 1 := by
      intro r hmem
      cases r with
      | mk ts cc =>
          cases ts with
          | nil =>
              exact anyEmptyFalseZero rs' (mkRow [] cc) hne hmem rfl
          | cons l t =>
              exact runRBound1 g rs rs' hrun hall (mkRow (l :: t) cc) hmem
  exact runRSatModel g rs rs' hrun hnone hne hbound

/-- The engine step reads its fuel only as a gate: any two positive
fuels perform exactly the same step, so a positive fuel budget can be
raised freely without changing the computation. -/
theorem engineStepRFuelFree : ∀ (g h : Nat) (rs : List Row),
    engineStepR (g + 1) rs = engineStepR (h + 1) rs :=
  fun g h rs => rfl

/-- Two-sided correctness of the b-free resolution engine: for a
fuel-bounded run on unit-bounded input, an output containing an empty
refutation row refutes every reading of the input, while a pair-free
empty-free output is certified satisfiable by the pin-cover reading.
The only remaining output shape is fuel exhaustion, and a polynomial
fuel bound for the rotation-complete engine is the open crux. -/
theorem resolutionDecision : ∀ (g : Nat) (rs rs' : List Row),
    engineRunR g rs = rs' →
    (∀ r ∈ rs, rowC r ≤ 1) →
    (anyEmpty rs' = true →
      ¬ ∃ b : List (Nat × Bool), ∀ r ∈ rs, rowC r ≤ rowLhs b r) ∧
    (anyEmpty rs' = false → resolveFound rs' = none →
      ∃ b : List (Nat × Bool), ∀ r ∈ rs, rowC r ≤ rowLhs b r) := by
  intro g rs rs' hrun hall
  refine And.intro ?_ ?_
  · intro hex hb
    cases hb with
    | intro b hb =>
        have href := anyEmptySound rs' b hex
        exact href (iterRPreservesValid g rs rs' b hb hrun)
  · intro hne hnone
    cases runRSatBounded g rs rs' hrun hnone hne hall with
    | intro b hb =>
        exact Exists.intro b hb.2

-- Subsumption layer: the pure-append engine can refire forever when a
-- resolvent repeats an existing row (self-subsuming resolution), so a
-- halting engine must gate each firing on the resolvent being new.

/-- A literal is structurally equal to itself. -/
theorem litEqRefl : ∀ (p : Nat × Bool), litEq p p = true := by
  intro p
  cases p with
  | mk x s =>
      show (if natEqB x x then boolEq s s else false) = true
      rw [natEqBRefl x]
      rw [boolEqRefl s]
      rfl

/-- Structural equality decider for literal supports, recursive in the
first list with an explicit inner match to stay off the sparse-case
machinery of overlapping two-list wildcards. -/
def litSeqEq : List (Nat × Bool) → List (Nat × Bool) → Bool
  | [] =>
      fun bs =>
        match bs with
        | [] => true
        | _ :: _ => false
  | a :: rest =>
      fun bs =>
        match bs with
        | [] => false
        | b :: restb =>
            if litEq a b = true then litSeqEq rest restb else false

/-- Every support is equal to itself. -/
theorem litSeqEqRefl : ∀ (as : List (Nat × Bool)),
    litSeqEq as as = true := by
  intro as
  induction as with
  | nil => rfl
  | cons a rest ih =>
      show (if litEq a a = true then litSeqEq rest rest else false) = true
      rw [litEqRefl a]
      exact ih

/-- Structural order decider on Nat. -/
def natLeB : Nat → Nat → Bool
  | 0, _ => true
  | _ + 1, 0 => false
  | a + 1, b + 1 => natLeB a b

/-- The list already carries a row with the same support and no worse
constant: a resolvent hit by this detector adds nothing. -/
def subsumedBy : List Row → Row → Bool
  | [], _ => false
  | r :: rest, q =>
      if litSeqEq r.1 q.1 = true then
          if natLeB (rowC r) (rowC q) = true
            then true
            else subsumedBy rest q
      else subsumedBy rest q

/-- A subsumption hit names an actual member with equal support and a
constant no larger than the candidate's. -/
theorem subsumedByTrue : ∀ (qs : List Row) (q : Row),
    subsumedBy qs q = true →
    ∃ (r : Row),
      r ∈ qs ∧ litSeqEq r.1 q.1 = true ∧ natLeB (rowC r) (rowC q) = true := by
  intro qs
  induction qs with
  | nil =>
      intro q h
      cases h
  | cons x xs ih =>
      intro q h
      rw [subsumedBy] at h
      cases h1 : litSeqEq x.1 q.1 with
      | true =>
          cases h2 : natLeB (rowC x) (rowC q) with
          | true =>
              exact Exists.intro x
                (And.intro (List.Mem.head xs)
                  (And.intro h1 h2))
          | false =>
              rw [h1, h2] at h
              cases ih q h with
              | intro r hr =>
                  exact Exists.intro r
                    (And.intro (List.Mem.tail x hr.1) hr.2)
      | false =>
          rw [h1] at h
          cases ih q h with
          | intro r hr =>
              exact Exists.intro r
                (And.intro (List.Mem.tail x hr.1) hr.2)

/-- The subsumption-gated resolution step: fire only when the
resolvent is genuinely new to the list. -/
def engineStepRS (fuel : Nat) (rs : List Row) : Option (List Row) :=
  match fuel with
  | 0 => none
  | g + 1 =>
      if clashFound rs = true then none
      else
        match resolveFound rs with
        | some (r1, r2) =>
            if subsumedBy rs (resolveRow r1 r2) = true
              then none
              else some (rs ++ [resolveRow r1 r2])
        | none => none

/-- The fuel-bounded subsumption-gated run. -/
def engineRunRS : Nat → List Row → List Row
  | 0, rs => rs
  | g + 1, rs =>
      match engineStepRS (g + 1) rs with
      | some rs' => engineRunRS g rs'
      | none => rs

end SFT.EchoContributions.SatEngineResolve
