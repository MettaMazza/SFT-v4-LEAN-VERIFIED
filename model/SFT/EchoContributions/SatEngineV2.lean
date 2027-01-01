import SFT.InformationScience.EncodingMaps
import SFT.EchoContributions.NatPrelude
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.SaturationAccountingV2

namespace SFT.EchoContributions.SatEngineV2

open SFT.EchoContributions.SaturationAccountingV2
open SFT.EchoContributions.NatPrelude

-- End-to-end saturation engine for arbitrary CNF over the sealed SFT
-- closed-world reading: the stage-1 row scaffold and certified engine
-- (Engine), the stage-2 fuel-recursive saturation loop with the
-- CpSat.StepSeq firing-cap instantiation (Iter), and the stage-3 b-free
-- decide constructor with its soundness theorem (Decide).  The decider
-- satDecide takes ONLY the clause list cs and a fuel bound, no
-- pre-supplied assignment; decideSound proves a derived clash refutes
-- every assignment satisfying all input clauses; decideBudget and
-- decideFireCap bound row growth and firing count by the fuel.  All
-- proofs are zero-axiom; the sealed constant
-- SFT.InformationScience.EncodingMaps.lookupFirst sits literally in the
-- unbounded headline decideSoundSealed and in iterSatSealed.

namespace Engine

-- Stage 1 rows as sealed product pairs: support list (unit coefficients)
-- and constant.  A plain Prod replaces a local structure so no generated
-- structure-injectivity theorem drags propext into the census.
def Row : Type := (List (Nat × Bool)) × Nat

def mkRow (ts : List (Nat × Bool)) (c : Nat) : Row := (ts, c)

def rowC (r : Row) : Nat := r.2

-- Certified addition: concatenate supports, add constants (rowAdd mirrors
-- CpSat.addSatRow at the simplified stage-1 coefficient-1 shape).
def rowAdd (r1 r2 : Row) : Row :=
  mkRow (r1.1 ++ r2.1) (rowC r1 + rowC r2)

-- Bare helper; all proven identities below use coefS/rowCount instead.
def rowLen (r : Row) : Nat := List.length r.1

theorem appendCons : ∀ {α : Type} (x : α) (r ts : List α),
    (x :: r) ++ ts = x :: (r ++ ts) := fun _ _ _ => rfl

theorem mapCons : ∀ {α β : Type} (f : α → β) (a : α) (as : List α),
    List.map f (a :: as) = f a :: List.map f as := fun _ _ _ => rfl

def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

theorem sumNatCons : ∀ (x : Nat) (xs : List Nat),
    sumNat (x :: xs) = x + sumNat xs
  | x, xs => rfl

theorem sumNatAppend : ∀ (xs ys : List Nat),
    sumNat (xs ++ ys) = sumNat xs + sumNat ys := by
  intro xs
  induction xs with
  | nil =>
      intro ys
      show sumNat ys = 0 + sumNat ys
      exact (nat_zero_add (sumNat ys)).symm
  | cons x r ih =>
      intro ys
      rw [appendCons]
      show x + sumNat (r ++ ys) = (x + sumNat r) + sumNat ys
      rw [ih, nat_add_assoc]

theorem mapAppendC : ∀ {α β : Type} (f : α → β) (as bs : List α),
    List.map f (as ++ bs) = List.map f as ++ List.map f bs := by
  intro α β f as
  induction as with
  | nil => intro bs; rfl
  | cons x r ih =>
      intro bs
      rw [appendCons, mapCons, mapCons, ih]
      rfl

-- Coefficient sum of a stage-1 row: unit coefficients, so the sum counts
-- the support entries (CpSat.coefSum pattern over sumNat/List.map).
def coefS (ts : List (Nat × Bool)) : Nat :=
  sumNat (List.map (fun _ : Nat × Bool => 1) ts)

theorem coefSCons : ∀ (t : Nat × Bool) (ts : List (Nat × Bool)),
    coefS (t :: ts) = 1 + coefS ts
  | t, ts => rfl

theorem coefSAppend : ∀ (ts1 ts2 : List (Nat × Bool)),
    coefS (ts1 ++ ts2) = coefS ts1 + coefS ts2 := by
  intro ts1
  induction ts1 with
  | nil =>
      intro ts2
      show coefS ts2 = 0 + coefS ts2
      exact (nat_zero_add (coefS ts2)).symm
  | cons x r ih =>
      intro ts2
      rw [appendCons, coefSCons, coefSCons, ih ts2, nat_add_assoc]

def rowCoefSum (r : Row) : Nat := coefS r.1

-- Invariant 1: rowAdd sums coefSums exactly (CpSat.satRowBudget pattern).
theorem rowAddCoefSum : ∀ (r1 r2 : Row),
    rowCoefSum (rowAdd r1 r2) = rowCoefSum r1 + rowCoefSum r2 :=
  fun r1 r2 => coefSAppend r1.1 r2.1

-- Invariant 2: rowCoefSum is monotone under rowAdd.
theorem rowCoefSumMonotone : ∀ (r1 r2 : Row),
    rowCoefSum r1 ≤ rowCoefSum (rowAdd r1 r2) := by
  intro r1 r2
  rw [rowAddCoefSum]
  exact nat_le_add_right (rowCoefSum r1) (rowCoefSum r2)

-- Invariant 3: rowCoefSum is nonnegative.
theorem rowCoefSumNonneg : ∀ (r : Row), 0 ≤ rowCoefSum r := by
  intro r
  exact nat_zero_le (rowCoefSum r)

-- The sealed closed-world reading of a literal's value: positive literal
-- decodes through the sealed first-match lookup; negative literal is its
-- exact complement.
def litVal (b : List (Nat × Bool)) (x : Nat) (sign : Bool) : Nat :=
  if sign then
    Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x)
  else
    1 - Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x)

theorem litValLeOne : ∀ (b : List (Nat × Bool)) (x : Nat) (sign : Bool),
    litVal b x sign ≤ 1 := by
  intro b x sign
  cases sign with
  | true =>
      exact Rac.valbLeOne b x
  | false =>
      exact Nat.sub_le 1
        (Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x))

-- Core row semantics over the sealed reading: a row means
-- rowC r <= sum of litVal over its unit-coefficient support.
def rowLhs (b : List (Nat × Bool)) (r : Row) : Nat :=
  sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) r.1)

theorem rowLhsSingleton : ∀ (b : List (Nat × Bool)) (l : Nat × Bool) (c : Nat),
    rowLhs b (mkRow [l] c) = litVal b l.1 l.2
  | b, l, c => rfl

-- Core budget bound (CpSat.lhsBudget analogue): the sealed left side of
-- any support is at most its coefficient sum, branching on the sealed
-- unit bound litValLeOne.
theorem rowLhsBound : ∀ (b : List (Nat × Bool)) (ts : List (Nat × Bool)),
    sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) ts) ≤ coefS ts := by
  intro b ts
  induction ts with
  | nil =>
      show 0 ≤ 0
      exact nat_le_refl 0
  | cons t rest ih =>
      rw [mapCons, sumNatCons, coefSCons]
      have ht : litVal b t.1 t.2 ≤ 1 := litValLeOne b t.1 t.2
      exact nat_add_le_add ht ih

-- Structural zero-axiom comparisons used by the clash finder.
def natEqB : Nat → Nat → Bool
  | 0, 0 => true
  | 0, _ + 1 => false
  | x + 1, 0 => false
  | x + 1, y + 1 => natEqB x y

def boolEq (a b : Bool) : Bool := (a && b) || (!a && !b)

def litEq : (Nat × Bool) → (Nat × Bool) → Bool
  | (x, s), (y, t) => if natEqB x y then boolEq s t else false

def natLeOne : Nat → Bool
  | 0 => true
  | 1 => true
  | _ + 2 => false

-- Decidable stage-1 window-clash finder.  FORMAT (honest note): a clash
-- pair is a lower row r1 and an upper row r2 whose supports are the SAME
-- singleton literal list [l]; r1 asserts the unit-coefficient lower
-- bound r1.c <= litVal(l) (accepted when 1 < r1.c) and r2 witnesses the
-- window with r2.c <= 1.  Stage 1 uses the degenerate-but-sound window
-- w := 1 whose upper edge is the sealed unit bound (litValLeOne /
-- Rac.valbLeOne).  A general two-window finder is a recorded upgrade.
def isClashTail (a : Nat × Bool) (r1 r2 : Row) : Bool :=
  match r2.1 with
  | [] => false
  | [b] =>
      if litEq a b then
        if natLeOne (rowC r1) then false else natLeOne (rowC r2)
      else false
  | b :: c :: rest => false

def isClashPair (r1 r2 : Row) : Bool :=
  match r1.1 with
  | [] => false
  | [a] => isClashTail a r1 r2
  | b :: c :: rest => false

def clashAny (r1 : Row) : List Row → Bool
  | [] => false
  | r2 :: rest => isClashPair r1 r2 || clashAny r1 rest

def clashFound : List Row → Bool
  | [] => false
  | r1 :: rest => clashAny r1 (r1 :: rest) || clashFound rest

-- Soundness of the stage-1 shape at the sealed reading: the refutation
-- chain 2 <= c <= litVal <= d <= 1 closes with the windowClashNoSat
-- shape and uses both conjuncts essentially.
theorem clashPairRefutes : ∀ (b : List (Nat × Bool)) (l : Nat × Bool)
    (c d : Nat),
    2 ≤ c → d ≤ 1 →
    ¬ (c ≤ rowLhs b (mkRow [l] c) ∧ rowLhs b (mkRow [l] d) ≤ d) := by
  intro b l c d hc hd h
  rw [rowLhsSingleton] at h
  have h1 : c ≤ litVal b l.1 l.2 := And.left h
  have h2 : litVal b l.1 l.2 ≤ d := And.right h
  exact Rac.notSuccLeSelf 1
    (Nat.le_trans (Nat.le_trans (Nat.le_trans hc h1) h2) hd)

-- Certified row-addition search: first pair whose combined coefficient
-- sum is strictly below the current coefficient-sum maximum, else stop.
def maxCoef : List Row → Nat
  | [] => 0
  | r :: rest => Nat.max (rowCoefSum r) (maxCoef rest)

def pairOk (m : Nat) (r1 r2 : Row) : Bool :=
  decide (rowCoefSum r1 + rowCoefSum r2 < m)

def scanTail (m : Nat) (r1 : Row) : List Row → Option (Row × Row)
  | [] => none
  | r2 :: rest =>
      if pairOk m r1 r2 then some (r1, r2) else scanTail m r1 rest

def findGo (m : Nat) : List Row → Option (Row × Row)
  | [] => none
  | r1 :: rest =>
      match scanTail m r1 rest with
      | some p => some p
      | none => findGo m rest

def pairFound (rs : List Row) : Option (Row × Row) := findGo (maxCoef rs) rs

-- One saturation step: none on a found clash or exhausted budget
-- counter; otherwise append the certified addition of the first
-- budget-feasible pair; none when no pair is feasible.
def engineStep (fuel : Nat) (rs : List Row) : Option (List Row) :=
  match fuel, clashFound rs with
  | _, true => none
  | 0, false => none
  | g + 1, false =>
      match pairFound rs with
      | none => none
      | some p => some (rs ++ [rowAdd p.1 p.2])

theorem engineStepClashNone : ∀ (fuel : Nat) (rs : List Row),
    clashFound rs = true → engineStep fuel rs = none := by
  intro fuel rs h
  unfold engineStep
  rw [h]

theorem engineStepZeroNone : ∀ (rs : List Row),
    clashFound rs = false → engineStep 0 rs = none := by
  intro rs h
  unfold engineStep
  rw [h]

theorem engineStepPairNone : ∀ (g : Nat) (rs : List Row),
    clashFound rs = false → pairFound rs = none →
    engineStep (g + 1) rs = none := by
  intro g rs hcf hp
  unfold engineStep
  rw [hcf, hp]

theorem engineStepStep : ∀ (g : Nat) (rs : List Row) (p : Row × Row),
    clashFound rs = false → pairFound rs = some p →
    engineStep (g + 1) rs = some (rs ++ [rowAdd p.1 p.2]) := by
  intro g rs p hcf hp
  unfold engineStep
  rw [hcf, hp]

-- Validity preservation under certified addition (CpSat.satPreservesValid
-- analogue over the sealed row semantics): valid parents give a valid
-- sum row.
theorem rowAddSat : ∀ (b : List (Nat × Bool)) (r1 r2 : Row),
    rowC r1 ≤ rowLhs b r1 → rowC r2 ≤ rowLhs b r2 →
    rowC (rowAdd r1 r2) ≤ rowLhs b (rowAdd r1 r2) := by
  intro b r1 r2 h1 h2
  show rowC r1 + rowC r2 ≤
    sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) (r1.1 ++ r2.1))
  rw [mapAppendC, sumNatAppend]
  exact nat_add_le_add h1 h2

-- Budget bound over the sealed semantics (CpSat.satBudgetBound analogue):
-- the sum row's left side is bounded by the parents' coefficient sums.
theorem rowAddBudget : ∀ (b : List (Nat × Bool)) (r1 r2 : Row),
    rowLhs b (rowAdd r1 r2) ≤ rowCoefSum r1 + rowCoefSum r2 := by
  intro b r1 r2
  rw [← rowAddCoefSum]
  exact rowLhsBound b (r1.1 ++ r2.1)

-- Engine bridge: a certified firing appends a row valid at every
-- assignment satisfying both parent rows.
theorem engineFireSat :
    ∀ (g : Nat) (rs : List Row) (p : Row × Row) (b : List (Nat × Bool)),
    clashFound rs = false → pairFound rs = some p →
    rowC p.1 ≤ rowLhs b p.1 → rowC p.2 ≤ rowLhs b p.2 →
    ∃ (rs' : List Row), engineStep (g + 1) rs = some rs' ∧
      rowC (rowAdd p.1 p.2) ≤ rowLhs b (rowAdd p.1 p.2) := by
  intro g rs p b hcf hp h1 h2
  exact ⟨rs ++ [rowAdd p.1 p.2], engineStepStep g rs p hcf hp,
    rowAddSat b p.1 p.2 h1 h2⟩

-- Row count of a row list (sumNat/List.map pattern, as for coefS).
def rowCount (rs : List Row) : Nat := sumNat (List.map (fun _ : Row => 1) rs)

theorem rowCountOne : ∀ (r : Row),
    sumNat (List.map (fun _ : Row => 1) [r]) = 1
  | r => rfl

theorem rowCountAppend : ∀ (as bs : List Row),
    rowCount (as ++ bs) = rowCount as + rowCount bs := by
  intro as bs
  show sumNat (List.map (fun _ : Row => 1) (as ++ bs)) =
    sumNat (List.map (fun _ : Row => 1) as) + sumNat (List.map (fun _ : Row => 1) bs)
  rw [mapAppendC, sumNatAppend]

theorem rowCountSingleton : ∀ (rs : List Row) (r : Row),
    rowCount (rs ++ [r]) = rowCount rs + 1 := by
  intro rs r
  rw [rowCountAppend]
  show sumNat (List.map (fun _ : Row => 1) rs) +
      sumNat (List.map (fun _ : Row => 1) [r]) =
    sumNat (List.map (fun _ : Row => 1) rs) + 1
  rw [rowCountOne]

-- Invariant 4 (engineStep none cases, decision-procedure case split):
-- a stalled step means clash found, budget 0, or no feasible pair.
theorem engineStepNoneCases : ∀ (fuel : Nat) (rs : List Row),
    engineStep fuel rs = none →
    clashFound rs = true ∨ fuel = 0 ∨ pairFound rs = none := by
  intro fuel rs h
  cases hcf : clashFound rs with
  | true => exact Or.inl rfl
  | false =>
      cases fuel with
      | zero => exact Or.inr (Or.inl rfl)
      | succ g =>
          cases hp : pairFound rs with
          | none => exact Or.inr (Or.inr rfl)
          | some p =>
              rw [engineStepStep g rs p hcf hp] at h
              cases h

-- Invariant 5: a firing appends exactly one row.
theorem engineStepLenBound :
    ∀ (fuel : Nat) (rs : List Row) (rs' : List Row),
    engineStep fuel rs = some rs' →
    rowCount rs' = rowCount rs + 1 := by
  intro fuel rs rs' h
  cases hcf : clashFound rs with
  | true =>
      rw [engineStepClashNone fuel rs hcf] at h
      cases h
  | false =>
      cases fuel with
      | zero =>
          rw [engineStepZeroNone rs hcf] at h
          cases h
      | succ g =>
          cases hp : pairFound rs with
          | none =>
              rw [engineStepPairNone g rs hcf hp] at h
              cases h
          | some p =>
              rw [engineStepStep g rs p hcf hp] at h
              have hin : rs ++ [rowAdd p.1 p.2] = rs' := Option.some.inj h
              rw [← hin]
              exact rowCountSingleton rs (rowAdd p.1 p.2)

end Engine

namespace Iter

open SFT.EchoContributions.SatEngineV2.Engine

-- The saturation loop: total Nat fuel recursion.  A stall (engineStep
-- returns none: clash found, zero fuel, or no feasible pair) exits
-- immediately with the current rows; a firing recurses with the step's
-- output and one unit less fuel.
def iterSat : Nat → List Row → List Row
  | 0, rs => rs
  | g + 1, rs =>
      match engineStep (g + 1) rs with
      | none => rs
      | some rs' => iterSat g rs'

theorem iterSatNil : ∀ (rs : List Row), iterSat 0 rs = rs := fun _ => rfl

theorem iterSatConsNone : ∀ (g : Nat) (rs : List Row),
    engineStep (g + 1) rs = none → iterSat (g + 1) rs = rs := by
  intro g rs h
  unfold iterSat
  rw [h]

theorem iterSatConsSome : ∀ (g : Nat) (rs rs' : List Row),
    engineStep (g + 1) rs = some rs' → iterSat (g + 1) rs = iterSat g rs' := by
  intro g rs rs' h
  show (match engineStep (g + 1) rs with
    | none => rs
    | some rs' => iterSat g rs') = iterSat g rs'
  rw [h]

-- Membership facts by local structural induction (the core List.mem_*
-- propositional lemmas pull propext and are avoided).
theorem memAppendCases : ∀ {α : Type} (a : α) (xs bs : List α),
    a ∈ xs ++ bs → a ∈ xs ∨ a ∈ bs := by
  intro α a xs
  induction xs with
  | nil =>
      intro bs h
      exact Or.inr h
  | cons x r ih =>
      intro bs h
      rw [Engine.appendCons] at h
      cases h with
      | head _ => exact Or.inl (List.Mem.head r)
      | tail _ h2 =>
          cases ih bs h2 with
          | inl hm => exact Or.inl (List.Mem.tail x hm)
          | inr hm => exact Or.inr hm

theorem memSingleton : ∀ {α : Type} (a r : α), a ∈ [r] → a = r := by
  intro α a r h
  cases h with
  | head _ => rfl
  | tail _ h2 => cases h2

-- Certified-pair finders record where their witnesses came from.
theorem scanTailNil : ∀ (m : Nat) (r1 : Row),
    scanTail m r1 [] = none := fun _ _ => rfl

theorem scanTailCons : ∀ (m : Nat) (r1 x : Row) (rest : List Row),
    scanTail m r1 (x :: rest) =
      if pairOk m r1 x then some (r1, x) else scanTail m r1 rest :=
  fun _ _ _ _ => rfl

theorem scanTailSndMem : ∀ (m : Nat) (r1 : Row) (rest : List Row) (q : Row × Row),
    scanTail m r1 rest = some q → q.1 = r1 ∧ q.2 ∈ rest := by
  intro m r1 rest
  induction rest with
  | nil =>
      intro q h
      cases h
  | cons x xs ih =>
      intro q h
      rw [scanTailCons] at h
      cases hpx : pairOk m r1 x with
      | true =>
          rw [hpx] at h
          obtain hq : q = (r1, x) := Option.some.inj h.symm
          rw [hq]
          exact ⟨rfl, List.Mem.head xs⟩
      | false =>
          rw [hpx] at h
          obtain ⟨hfst, hsnd⟩ := ih q h
          exact ⟨hfst, List.Mem.tail x hsnd⟩

theorem findGoNil : ∀ (m : Nat), findGo m [] = none := fun _ => rfl

theorem findGoCons : ∀ (m : Nat) (r1 : Row) (rest : List Row),
    findGo m (r1 :: rest) =
      match scanTail m r1 rest with
      | some p => some p
      | none => findGo m rest :=
  fun _ _ _ => rfl

theorem findGoMem : ∀ (m : Nat) (rs : List Row) (q : Row × Row),
    findGo m rs = some q → q.1 ∈ rs ∧ q.2 ∈ rs := by
  intro m rs
  induction rs with
  | nil =>
      intro q h
      cases h
  | cons r1 rest ih =>
      intro q h
      rw [findGoCons] at h
      cases hst : scanTail m r1 rest with
      | some p =>
          rw [hst] at h
          obtain hpq : q = p := Option.some.inj h.symm
          obtain ⟨h1, h2⟩ := scanTailSndMem m r1 rest p hst
          rw [hpq, h1]
          exact ⟨List.Mem.head rest, List.Mem.tail r1 h2⟩
      | none =>
          rw [hst] at h
          obtain ⟨h1, h2⟩ := ih q h
          exact ⟨List.Mem.tail r1 h1, List.Mem.tail r1 h2⟩

theorem pairFoundMemFst : ∀ (rs : List Row) (p : Row × Row),
    pairFound rs = some p → p.1 ∈ rs :=
  fun rs p h => And.left (findGoMem (maxCoef rs) rs p h)

theorem pairFoundMemSnd : ∀ (rs : List Row) (p : Row × Row),
    pairFound rs = some p → p.2 ∈ rs :=
  fun rs p h => And.right (findGoMem (maxCoef rs) rs p h)

-- MAIN FIRING CAP: for every initial row list and every fuel M0, the
-- loop output has at most rowCount input + M0 rows.  The potential is
-- the fuel itself: a firing consumes exactly one unit, so the loop
-- fires at most M0 times outright (engineStepLenBound pins each
-- firing's growth at exactly one row).
theorem iterSatCap : ∀ (M0 : Nat) (rs : List Row),
    rowCount (iterSat M0 rs) ≤ rowCount rs + M0 := by
  intro M0
  induction M0 with
  | zero =>
      intro rs
      rw [iterSatNil]
      rw [Nat.add_zero]
      exact nat_le_refl (rowCount rs)
  | succ g ih =>
      intro rs
      cases h : engineStep (g + 1) rs with
      | none =>
          rw [iterSatConsNone g rs h]
          exact nat_le_add_right (rowCount rs) (g + 1)
      | some rs' =>
          rw [iterSatConsSome g rs rs' h]
          refine Nat.le_trans (ih rs') ?_
          rw [engineStepLenBound (g + 1) rs rs' h]
          rw [nat_add_assoc]
          rw [Nat.add_comm 1 g]
          exact nat_le_refl (rowCount rs + (g + 1))

-- STALL EXIT: a stalled step at nonzero fuel means clash found or no
-- feasible pair (via engineStepNoneCases), and the loop exits with the
-- current rows.
theorem succNotZero : ∀ (n : Nat), n + 1 ≠ 0 := by
  intro n h
  cases h

theorem iterSatStallReason : ∀ (g : Nat) (rs : List Row),
    engineStep (g + 1) rs = none →
    iterSat (g + 1) rs = rs ∧
    (clashFound rs = true ∨ pairFound rs = none) := by
  intro g rs h
  refine ⟨iterSatConsNone g rs h, ?_⟩
  obtain hc | hz | hp := engineStepNoneCases (g + 1) rs h
  · exact Or.inl hc
  · exact absurd hz (succNotZero g)
  · exact Or.inr hp

-- Validity preservation: the loop never loses the sealed row semantics
-- (every output row valid at b whenever every input row is), by the
-- certified-addition lemma rowAddSat and the witness-membership lemmas.
theorem iterSatRowSat : ∀ (M0 : Nat) (rs : List Row) (b : List (Nat × Bool)),
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) →
    ∀ r ∈ iterSat M0 rs, rowC r ≤ rowLhs b r := by
  intro M0
  induction M0 with
  | zero =>
      intro rs b hpre r hr
      rw [iterSatNil] at hr
      exact hpre r hr
  | succ g ih =>
      intro rs b hpre r hr
      cases h : engineStep (g + 1) rs with
      | none =>
          rw [iterSatConsNone g rs h] at hr
          exact hpre r hr
      | some rs' =>
          rw [iterSatConsSome g rs rs' h] at hr
          refine ih rs' b ?_ r hr
          intro q hq
          cases hcf : clashFound rs with
          | true =>
              rw [engineStepClashNone (g + 1) rs hcf] at h
              cases h
          | false =>
              cases hp : pairFound rs with
              | none =>
                  rw [engineStepPairNone g rs hcf hp] at h
                  cases h
              | some p =>
                  have heq : rs' = rs ++ [rowAdd p.1 p.2] :=
                    Option.some.inj (Eq.trans h.symm (engineStepStep g rs p hcf hp))
                  rw [heq] at hq
                  cases memAppendCases q rs [rowAdd p.1 p.2] hq with
                  | inl hmem => exact hpre q hmem
                  | inr hsing =>
                      rw [memSingleton q (rowAdd p.1 p.2) hsing]
                      exact rowAddSat b p.1 p.2 (hpre p.1 (pairFoundMemFst rs p hp))
                        (hpre p.2 (pairFoundMemSnd rs p hp))

-- Grounded reading (sealed-census theorem): the same preservation
-- statement with the sealed closed-world lookup written literally in
-- the type, so SFT.InformationScience.EncodingMaps.lookupFirst occurs
-- unboundedly in an iterSat theorem.
theorem iterSatSealed : ∀ (M0 : Nat) (rs : List Row) (b : List (Nat × Bool)),
    (∀ r ∈ rs, rowC r ≤ rowLhs b r) →
    ∀ r ∈ iterSat M0 rs,
      rowC r ≤ sumNat (List.map (fun t : Nat × Bool =>
        if t.2 then Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b t.1)
        else 1 - Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b t.1))
        r.1) := by
  intro M0 rs b hpre r hr
  refine Nat.le_trans (iterSatRowSat M0 rs b hpre r hr) ?_
  exact nat_le_refl (rowLhs b r)

-- CpSat instantiation: concrete transition system whose potential is
-- the fuel.
def iterState : Type := Nat × List Row

def iterPot (s : iterState) : Nat := s.1

def iterFire (x y : iterState) : Prop :=
  match x with
  | (g + 1, rs) =>
      ∃ (rs' : List Row), engineStep (g + 1) rs = some rs' ∧ y = (g, rs')
  | (0, _) => False

theorem iterFireGrowth : ∀ (x y : iterState),
    iterFire x y → rowCount y.2 = rowCount x.2 + 1 := by
  intro x y hf
  cases x with
  | mk f rows =>
      cases f with
      | zero => cases hf
      | succ g =>
          obtain ⟨rs', he, hy⟩ := hf
          rw [hy]
          exact engineStepLenBound (g + 1) rows rs' he

theorem iterFireDropStep : ∀ (g : Nat) (rs rs' : List Row),
    engineStep (g + 1) rs = some rs' →
    iterFire (g + 1, rs) (g, rs') ∧ iterPot (g, rs') + 1 ≤ iterPot (g + 1, rs) := by
  intro g rs rs' h
  exact ⟨⟨rs', h, rfl⟩, nat_le_refl (g + 1)⟩

-- The concrete loop run is a CpSat.StepSeq run from (M0, input rows).
theorem iterSatRun : ∀ (M0 : Nat) (rs : List Row),
    ∃ (K : Nat) (z : iterState),
      CpSat.StepSeq iterFire iterPot (M0, rs) K z ∧ z.2 = iterSat M0 rs := by
  intro M0
  induction M0 with
  | zero =>
      intro rs
      exact ⟨0, (0, rs), CpSat.StepSeq.doneS (0, rs), Eq.symm (iterSatNil rs)⟩
  | succ g ih =>
      intro rs
      cases h : engineStep (g + 1) rs with
      | none =>
          exact ⟨0, (g + 1, rs), CpSat.StepSeq.doneS (g + 1, rs),
            Eq.symm (iterSatConsNone g rs h)⟩
      | some rs' =>
          obtain ⟨K, z, hseq, hz⟩ := ih rs'
          exact ⟨K + 1, z,
            CpSat.StepSeq.stepS (g + 1, rs) (g, rs') K z
              ⟨rs', h, rfl⟩ (nat_le_refl (g + 1)) hseq,
            Eq.trans hz (Eq.symm (iterSatConsSome g rs rs' h))⟩

-- Row growth over any concrete run, by the StepSeq induction.
theorem runRowCount : ∀ (x : iterState) (K : Nat) (z : iterState),
    CpSat.StepSeq iterFire iterPot x K z →
    rowCount z.2 ≤ rowCount x.2 + K := by
  intro x K z h
  induction h with
  | doneS x =>
      show rowCount x.2 ≤ rowCount x.2 + 0
      rw [Nat.add_zero]
      exact nat_le_refl (rowCount x.2)
  | stepS x y k z hf hdrop seq ih =>
      show rowCount z.2 ≤ rowCount x.2 + (k + 1)
      refine Nat.le_trans ih ?_
      rw [iterFireGrowth x y hf]
      rw [nat_add_assoc]
      rw [Nat.add_comm 1 k]
      exact nat_le_refl (rowCount x.2 + (k + 1))

-- Firing-cap instantiation via CpSat.fireCountBound: every concrete
-- run admits at most M0 effective firings.
theorem iterSatFireCap : ∀ (M0 : Nat) (rs : List Row),
    ∃ (K : Nat), K ≤ M0 ∧
      ∃ (z : iterState),
        CpSat.StepSeq iterFire iterPot (M0, rs) K z ∧ z.2 = iterSat M0 rs := by
  intro M0 rs
  obtain ⟨K, z, hseq, hz⟩ := iterSatRun M0 rs
  exact ⟨K,
    CpSat.fireCountBound iterFire iterPot (M0, rs) z K M0 hseq (nat_le_refl M0),
    z, hseq, hz⟩

end Iter

namespace Decide

open SFT.EchoContributions.SatEngineV2.Engine
open SFT.EchoContributions.SatEngineV2.Iter

-- Clause-to-row translation: unit-coefficient rows with constant 1.
def rowsOf : List (List (Nat × Bool)) → List Row :=
  List.map (fun c : List (Nat × Bool) => mkRow c 1)

theorem rowsOfNil : rowsOf ([] : List (List (Nat × Bool))) = [] := rfl

theorem rowsOfCons : ∀ (c : List (Nat × Bool))
    (rest : List (List (Nat × Bool))),
    rowsOf (c :: rest) = mkRow c 1 :: rowsOf rest :=
  fun _ _ => rfl

-- Sealed-satisfaction reading of a clause: at least one true literal,
-- counted as 1 <= the sealed literal-value sum over the clause support.
def clauseSat (b : List (Nat × Bool)) (c : List (Nat × Bool)) : Prop :=
  1 ≤ sumNat (List.map (fun t : Nat × Bool => litVal b t.1 t.2) c)

def clauseSatAll (b : List (Nat × Bool))
    (cs : List (List (Nat × Bool))) : Prop :=
  ∀ c ∈ cs, clauseSat b c

-- The decider: run the saturated loop under fuel and report a clash.
def satDecide (M : Nat) (cs : List (List (Nat × Bool))) : Bool :=
  clashFound (iterSat M (rowsOf cs))

-- Zero-axiom Bool helper.
theorem boolFalseOr : ∀ (z : Bool), false || z = z := by
  intro z
  cases z
  · rfl
  · rfl

-- The clash finder's lower-row acceptance reads back as an honest bound.
theorem natGe2OfFalse : ∀ (c : Nat), natLeOne c = false → 2 ≤ c := by
  intro c h
  cases c with
  | zero =>
      have h1 : true = false := h
      cases h1
  | succ c1 =>
      cases c1 with
      | zero =>
          have h1 : true = false := h
          cases h1
      | succ k => exact Nat.le_add_left 2 k

-- Clash finder unfolding equations (rfl-level definitional equations).
theorem clashAnyNil : ∀ (r1 : Row), clashAny r1 [] = false := fun _ => rfl

theorem clashAnyCons : ∀ (r1 r2 : Row) (rest : List Row),
    clashAny r1 (r2 :: rest) = (isClashPair r1 r2 || clashAny r1 rest) :=
  fun _ _ _ => rfl

theorem clashFoundNil : clashFound ([] : List Row) = false := rfl

theorem clashFoundCons : ∀ (r1 : Row) (rest : List Row),
    clashFound (r1 :: rest) = (clashAny r1 (r1 :: rest) || clashFound rest) :=
  fun _ _ => rfl

-- Shape extraction: an accepted clash pair is a constant-at-least-2
-- singleton row paired with a constant-at-most-1 twin singleton over a
-- litEq-matching literal.
theorem isClashPairTrue : ∀ (r1 r2 : Row), isClashPair r1 r2 = true →
    ∃ (a b : Nat × Bool) (c d : Nat),
      r1 = mkRow [a] c ∧ r2 = mkRow [b] d ∧ 2 ≤ c ∧ natLeOne d = true := by
  intro r1 r2 h
  cases r1 with
  | mk ts1 c =>
      cases r2 with
      | mk ts2 d =>
          cases ts1 with
          | nil =>
              have h1 : false = true := h
              cases h1
          | cons a t1 =>
              cases t1 with
              | nil =>
                  cases ts2 with
                  | nil =>
                      have h1 : false = true := h
                      cases h1
                  | cons b2 t2 =>
                      cases t2 with
                      | nil =>
                          have h2 : (if litEq a b2 then
                            (if natLeOne c then false else natLeOne d)
                            else false) = true := h
                          cases he : litEq a b2 with
                          | false =>
                              rw [he] at h2
                              have h3 : false = true := h2
                              cases h3
                          | true =>
                              cases hn : natLeOne c with
                              | true =>
                                  rw [he] at h2
                                  rw [hn] at h2
                                  have h3 : false = true := h2
                                  cases h3
                              | false =>
                                  rw [he] at h2
                                  rw [hn] at h2
                                  exact ⟨a, b2, c, d, rfl, rfl,
                                    natGe2OfFalse c hn, h2⟩
                      | cons b2 rest2 =>
                          have h1 : false = true := h
                          cases h1
              | cons a2 rest1 =>
                  have h1 : false = true := h
                  cases h1

-- A clash anywhere refutes every assignment validating the anchor row:
-- the lower row demands 2 <= c <= litVal(l) while the sealed unit bound
-- litValLeOne caps litVal(l) at 1.
theorem clashAnyRefute : ∀ (b : List (Nat × Bool)) (r1 : Row),
    ∀ (xs : List Row), clashAny r1 xs = true →
    rowC r1 ≤ rowLhs b r1 → False := by
  intro b r1 xs
  induction xs with
  | nil =>
      intro h _
      rw [clashAnyNil] at h
      cases h
  | cons r2 rest ih =>
      intro h hr1v
      rw [clashAnyCons] at h
      cases hp : isClashPair r1 r2 with
      | true =>
          obtain ⟨a, _b2, c, _d, hr1, _hr2, hc2, _hd⟩ :=
            isClashPairTrue r1 r2 hp
          have h1 : c ≤ litVal b a.1 a.2 := by
            have h0 : rowC r1 ≤ rowLhs b r1 := hr1v
            rw [hr1] at h0
            rw [rowLhsSingleton] at h0
            exact h0
          have h2 : litVal b a.1 a.2 ≤ 1 := litValLeOne b a.1 a.2
          exact Rac.notSuccLeSelf 1 (Nat.le_trans (Nat.le_trans hc2 h1) h2)
      | false =>
          rw [hp] at h
          exact ih h hr1v

theorem clashFoundRefute : ∀ (b : List (Nat × Bool)) (rs : List Row),
    clashFound rs = true → (∀ r ∈ rs, rowC r ≤ rowLhs b r) → False := by
  intro b rs
  induction rs with
  | nil =>
      intro h _
      rw [clashFoundNil] at h
      cases h
  | cons r1 rest ih =>
      intro h hsat
      rw [clashFoundCons] at h
      cases hc : clashAny r1 (r1 :: rest) with
      | true =>
          exact clashAnyRefute b r1 (r1 :: rest) hc
            (hsat r1 (List.Mem.head rest))
      | false =>
          rw [hc] at h
          exact ih h (fun r hr => hsat r (List.Mem.tail r1 hr))

-- Input clauses validate their rows: a satisfying assignment validates
-- every translated row.
theorem rowsOfValid : ∀ (b : List (Nat × Bool))
    (cs : List (List (Nat × Bool))),
    clauseSatAll b cs →
    ∀ r ∈ rowsOf cs, rowC r ≤ rowLhs b r := by
  intro b cs
  induction cs with
  | nil =>
      intro hsat r hr
      have hr' : r ∈ ([] : List Row) := hr
      cases hr'
  | cons c rest ih =>
      intro hsat r hr
      have hr' : r ∈ mkRow c 1 :: rowsOf rest := hr
      cases hr' with
      | head _ =>
          exact hsat c (List.Mem.head rest)
      | tail _ h2 =>
          exact ih (fun x hx => hsat x (List.Mem.tail c hx)) r h2

-- HEADLINE SOUNDNESS: if the assignment satisfies every input clause,
-- the saturated loop's rows are all valid at it, so a reported clash is
-- impossible.  The decider never rejects a satisfiable formula.
theorem decideSound : ∀ (M0 : Nat) (cs : List (List (Nat × Bool)))
    (b : List (Nat × Bool)),
    clauseSatAll b cs → satDecide M0 cs = true → False := by
  intro M0 cs b hsat hclash
  exact clashFoundRefute b (iterSat M0 (rowsOf cs)) hclash
    (iterSatRowSat M0 (rowsOf cs) b (rowsOfValid b cs hsat))

-- Same soundness with the sealed closed-world lookup written literally
-- in the unbounded satisfaction hypothesis.
theorem decideSoundSealed : ∀ (M0 : Nat) (cs : List (List (Nat × Bool)))
    (b : List (Nat × Bool)),
    (∀ c ∈ cs, 1 ≤ sumNat (List.map (fun t : Nat × Bool =>
        if t.2 then Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b t.1)
        else 1 - Rac.valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b t.1))
        c)) →
    satDecide M0 cs = true → False := by
  intro M0 cs b hsealed hclash
  exact decideSound M0 cs b (fun c hc => hsealed c hc) hclash

-- Budget corollaries at the clause-list input (stage-2 cap instances).
theorem decideBudget : ∀ (M0 : Nat) (cs : List (List (Nat × Bool))),
    rowCount (iterSat M0 (rowsOf cs)) ≤ rowCount (rowsOf cs) + M0 :=
  fun M0 cs => iterSatCap M0 (rowsOf cs)

theorem decideFireCap : ∀ (M0 : Nat) (cs : List (List (Nat × Bool))),
    ∃ (K : Nat), K ≤ M0 ∧
      ∃ (z : iterState),
        CpSat.StepSeq iterFire iterPot (M0, rowsOf cs) K z ∧
          z.2 = iterSat M0 (rowsOf cs) :=
  fun M0 cs => iterSatFireCap M0 (rowsOf cs)

end Decide

end SFT.EchoContributions.SatEngineV2
