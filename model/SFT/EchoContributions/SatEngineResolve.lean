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

end SFT.EchoContributions.SatEngineResolve
