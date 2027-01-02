import SFT.InformationScience.EncodingMaps
import SFT.EchoContributions.CpInterleavedCore
import SFT.EchoContributions.SatCrux

namespace SFT.EchoContributions.SatSuppBound

open SFT.EchoContributions.CpInterleavedCore
open SFT.EchoContributions.SatCrux

-- Sealed grounding: the {0,1}-valued first-match reading.
theorem sealedValbCases (b : List (Nat × Bool)) (x : Nat) (u : Bool)
    (hz : SFT.InformationScience.EncodingMaps.lookupFirst b x = some u) :
    valb b x = if u then 1 else 0 := by
  rw [valb, hz]
  cases u <;> rfl

theorem termEvalLeOne : ∀ (b : List (Nat × Bool)) (l : Nat × Bool),
    termEval b l ≤ 1 := by
  intro b l
  cases l with
  | mk x s =>
      cases s with
      | true =>
          cases hz : SFT.InformationScience.EncodingMaps.lookupFirst b x with
          | none =>
              show valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x) ≤ 1
              rw [hz]
              exact Nat.le_add_right 0 1
          | some u =>
              show valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x) ≤ 1
              rw [hz]
              cases u with
              | true => exact Nat.le_refl 1
              | false => exact Nat.le_add_right 0 1
      | false => exact Nat.sub_le 1 _

theorem flipFlip : ∀ (a : Nat × Bool), flipLit (flipLit a) = a := by
  intro a
  cases a with
  | mk x s => cases s <;> rfl

-- Sum machinery over literal supports.
theorem sumNatLe : ∀ (b : List (Nat × Bool)) (l : List (Nat × Bool)),
    sumNat (List.map (termEval b) l) ≤ l.length := by
  intro b l
  induction l with
  | nil => exact Nat.le_refl 0
  | cons a t ih =>
      show termEval b a + sumNat (List.map (termEval b) t) ≤ t.length + 1
      exact Nat.le_trans (Nat.add_le_add (termEvalLeOne b a) ih)
        (Nat.le_of_eq (Nat.add_comm 1 t.length))

-- Zero-axiom beq reflection (core Nat.beq_eq injects propext).
theorem natBeqSelf : ∀ x : Nat, (x == x) = true := by
  intro x
  induction x with
  | zero => rfl
  | succ n ih =>
      show (n == n) = true
      exact ih

theorem natEqOfBeq : ∀ u v : Nat, (u == v) = true → u = v := by
  intro u
  induction u with
  | zero =>
      intro v h
      cases v with
      | zero => rfl
      | succ m => exact absurd h (fun hh => by cases hh)
  | succ n ih =>
      intro v h
      cases v with
      | zero => exact absurd h (fun hh => by cases hh)
      | succ m =>
          have h2 : (n == m) = true := h
          exact congrArg Nat.succ (ih m h2)

theorem boolEqOfBeq : ∀ p q : Bool, (p == q) = true → p = q := by
  intro p q h
  cases p with
  | true =>
      cases q with
      | true => rfl
      | false => exact absurd h (fun hh => by cases hh)
  | false =>
      cases q with
      | true => exact absurd h (fun hh => by cases hh)
      | false => rfl

theorem pairEqOfBeq : ∀ (y a : Nat × Bool), (y == a) = true → y = a := by
  intro y
  cases y with
  | mk u p =>
      intro a h
      cases a with
      | mk v q =>
          change (u == v && p == q) = true at h
          cases hv : u == v with
          | false => exact absurd h (fun hh => by rw [hv] at hh; cases hh)
          | true =>
              cases hq : p == q with
              | false => exact absurd h (fun hh => by rw [hv, hq] at hh; cases hh)
              | true =>
                  have hu : u = v := natEqOfBeq u v hv
                  have hp : p = q := boolEqOfBeq p q hq
                  cases hu
                  cases hp
                  rfl

-- Explicit whole-number rearrangements (avoid List append lemmas entirely).
theorem addRearrange1 (A E t B P : Nat) (h1 : t + E = 1) :
    (A + E) + ((t + B) + (P + 1)) = (A + (B + P)) + 2 := by
  rw [Nat.add_assoc t B (P + 1), Nat.add_assoc A E (t + (B + (P + 1))),
    ← Nat.add_assoc E t (B + (P + 1)), Nat.add_comm E t, h1,
    Nat.add_comm 1 (B + (P + 1)), ← Nat.add_assoc A (B + (P + 1)) 1,
    ← Nat.add_assoc B P 1, ← Nat.add_assoc A (B + P) 1]

theorem addRearrange2 (L R : Nat) : (L + 1) + (R + 1) = (L + R) + 2 := by
  rw [Nat.add_assoc L 1 (R + 1), Nat.add_comm 1 (R + 1),
    ← Nat.add_assoc L (R + 1) 1, ← Nat.add_assoc L R 1]

theorem addRearrange3 (t S B P : Nat) : S + ((t + B) + P) = (t + S) + (B + P) := by
  rw [← Nat.add_assoc S (t + B) P, ← Nat.add_assoc S t B, Nat.add_comm S t,
    Nat.add_assoc (t + S) B P]

theorem addRearrange4 (L R : Nat) : L + (R + 1) = (L + 1) + R := by
  rw [← Nat.add_assoc L R 1, Nat.add_comm L R, Nat.add_assoc R L 1,
    Nat.add_comm R (L + 1)]

theorem addLtAddRightCancel : ∀ (a b c : Nat), a + c < b + c → a < b := by
  intro a b c
  induction c with
  | zero => intro h; exact h
  | succ n ih =>
      intro h
      have h2 : Nat.succ (Nat.succ (a + n)) ≤ Nat.succ (b + n) := h
      exact ih (Nat.le_of_succ_le_succ h2)

-- hasP / erase: first-occurrence removal over literal lists.
def hasP : List (Nat × Bool) → (Nat × Bool) → Bool
  | [], _ => false
  | y :: ys, a => if y == a then true else hasP ys a

def erase : (Nat × Bool) → List (Nat × Bool) → List (Nat × Bool)
  | _, [] => []
  | a, y :: ys => if y == a then ys else y :: erase a ys

theorem eraseLenSuc : ∀ (l : List (Nat × Bool)) (a : Nat × Bool),
    hasP l a = true → (erase a l).length + 1 = l.length := by
  intro l
  induction l with
  | nil => intro a h; exact absurd h (fun hh => by cases hh)
  | cons y ys ih =>
      intro a h
      change (if y == a then ys else y :: erase a ys).length + 1 = ys.length + 1
      cases hy : y == a with
      | true => rfl
      | false =>
          have hcongr : hasP (y :: ys) a = hasP ys a := by
            show (if (y == a) = true then true else hasP ys a) = hasP ys a
            rw [hy]
            rfl
          rw [hcongr] at h
          have htail := ih a h
          exact congrArg (fun k => k + 1) htail

theorem eraseSumSplit : ∀ (b : List (Nat × Bool)) (l : List (Nat × Bool)) (a : Nat × Bool),
    hasP l a = true →
      sumNat (List.map (termEval b) (erase a l)) + termEval b a
        = sumNat (List.map (termEval b) l) := by
  intro b l
  induction l with
  | nil => intro a h; exact absurd h (fun hh => by cases hh)
  | cons y ys ih =>
      intro a h
      cases hy : y == a with
      | true =>
          have hya : y = a := pairEqOfBeq y a hy
          have he : erase a (y :: ys) = ys := by
            show (if (y == a) = true then ys else y :: erase a ys) = ys
            rw [hy]
            rfl
          rw [he, hya]
          exact Nat.add_comm (sumNat (List.map (termEval b) ys)) (termEval b a)
      | false =>
          have hcongr : hasP (y :: ys) a = hasP ys a := by
            show (if (y == a) = true then true else hasP ys a) = hasP ys a
            rw [hy]
            rfl
          rw [hcongr] at h
          have he : erase a (y :: ys) = y :: erase a ys := by
            show (if (y == a) = true then ys else y :: erase a ys) = y :: erase a ys
            rw [hy]
            rfl
          have hrec := ih a h
          rw [he]
          show (termEval b y + sumNat (List.map (termEval b) (erase a ys)))
              + termEval b a = termEval b y + sumNat (List.map (termEval b) ys)
          rw [Nat.add_assoc, ← hrec]

-- Greedy complement-pair count against an accumulator.
def pairCount : List (Nat × Bool) → List (Nat × Bool) → Nat
  | _, [] => 0
  | seen, a :: r =>
      if hasP seen (flipLit a) then
        Nat.succ (pairCount (erase (flipLit a) seen) r)
      else
        pairCount (a :: seen) r

-- Main support bound: every Boolean reading of a support, with complement
-- pairs discounted greedily, pays at most length minus pairs.  Stated as a
-- split sum so no list-append lemma is needed anywhere.
theorem pairCountBound : ∀ (b : List (Nat × Bool)) (S : List (Nat × Bool)),
    ∀ (seen : List (Nat × Bool)),
      sumNat (List.map (termEval b) seen)
        + (sumNat (List.map (termEval b) S) + pairCount seen S)
        ≤ seen.length + S.length := by
  intro b S
  induction S with
  | nil =>
      intro seen
      show sumNat (List.map (termEval b) seen) ≤ seen.length
      exact sumNatLe b seen
  | cons a r ih =>
      intro seen
      cases h : hasP seen (flipLit a) with
      | true =>
          have hpc : pairCount seen (a :: r)
              = Nat.succ (pairCount (erase (flipLit a) seen) r) := by
            show (if hasP seen (flipLit a)
                then Nat.succ (pairCount (erase (flipLit a) seen) r)
                else pairCount (a :: seen) r) = _
            rw [h]
            rfl
          have hlen1 := eraseLenSuc seen (flipLit a) h
          have hsum1 := eraseSumSplit b seen (flipLit a) h
          have hpair := flipComplement b a
          have hi := ih (erase (flipLit a) seen)
          rw [hpc]
          show (sumNat (List.map (termEval b) seen))
              + ((termEval b a + sumNat (List.map (termEval b) r))
                + Nat.succ (pairCount (erase (flipLit a) seen) r))
              ≤ seen.length + (r.length + 1)
          rw [← hsum1]
          rw [addRearrange1 (sumNat (List.map (termEval b) (erase (flipLit a) seen)))
            (termEval b (flipLit a)) (termEval b a)
            (sumNat (List.map (termEval b) r))
            (pairCount (erase (flipLit a) seen) r) hpair]
          rw [← hlen1]
          rw [addRearrange2 ((erase (flipLit a) seen).length) r.length]
          exact Nat.add_le_add_right hi 2
      | false =>
          have hpc : pairCount seen (a :: r) = pairCount (a :: seen) r := by
            show (if hasP seen (flipLit a) then _ else pairCount (a :: seen) r) = _
            rw [h]
            rfl
          rw [hpc]
          show sumNat (List.map (termEval b) seen)
              + ((termEval b a + sumNat (List.map (termEval b) r))
                + pairCount (a :: seen) r)
              ≤ seen.length + (r.length + 1)
          have hie : (termEval b a + sumNat (List.map (termEval b) seen))
              + (sumNat (List.map (termEval b) r) + pairCount (a :: seen) r)
              ≤ (seen.length + 1) + r.length := ih (a :: seen)
          rw [addRearrange3 (termEval b a) (sumNat (List.map (termEval b) seen))
            (sumNat (List.map (termEval b) r)) (pairCount (a :: seen) r)]
          rw [addRearrange4 seen.length r.length]
          exact hie

-- Decidable syntactic deadness check for unit rows.
def DeadSyn (S : List (Nat × Bool)) (k : Nat) : Prop :=
  k + pairCount [] S > S.length

theorem suppBoundSumLt : ∀ (b : List (Nat × Bool)) (S : List (Nat × Bool)) (k : Nat),
    k + pairCount [] S > S.length → k > sumNat (List.map (termEval b) S) := by
  intro b S k h
  have hb : 0 + (sumNat (List.map (termEval b) S) + pairCount [] S) ≤ 0 + S.length :=
    pairCountBound b S []
  rw [Nat.zero_add, Nat.zero_add] at hb
  exact addLtAddRightCancel (sumNat (List.map (termEval b) S)) k (pairCount [] S)
    (Nat.lt_of_le_of_lt hb h)

theorem deadSynDeadCp :
    ∀ (cs : List (List (Nat × Bool))) (S : List (Nat × Bool)) (k : Nat),
      DerF cs (Fact.cp ⟨List.map (fun a => (a, 1)) S, k⟩)
        → DeadSyn S k → DeadCp cs := by
  intro cs S k d h
  exact ⟨_, _, d, fun b => by
    rw [lhsOnesEqSum b S]
    exact suppBoundSumLt b S k h⟩

-- The checker catches the SatCrux obstruction purely syntactically.
theorem unitPairDeadSyn (x : Nat) : DeadSyn [(x, true), (x, false)] 2 := by
  have hnil : hasP ([] : List (Nat × Bool)) (flipLit (x, true)) = false := rfl
  have htrue : ((x, true) == (x, true)) = true := by
    show ((x == x) && (true == true)) = true
    rw [natBeqSelf x]
    rfl
  have hmem : hasP [(x, true)] (flipLit (x, false)) = true := by
    rw [show flipLit (x, false) = (x, true) from rfl]
    show (if (x, true) == (x, true) then true else hasP [] (x, true)) = true
    rw [htrue]
    rfl
  have hpc : pairCount ([] : List (Nat × Bool)) [(x, true), (x, false)] = 1 := by
    show (if hasP ([] : List (Nat × Bool)) (flipLit (x, true))
        then Nat.succ (pairCount (erase (flipLit (x, true)) []) [(x, false)])
        else pairCount ((x, true) :: []) [(x, false)]) = 1
    rw [hnil]
    have hinner : pairCount ((x, true) :: []) [(x, false)] = 1 := by
      change (if hasP ((x, true) :: []) (flipLit (x, false))
          then Nat.succ (pairCount (erase (flipLit (x, false)) ((x, true) :: [])) [])
          else pairCount ((x, false) :: (x, true) :: []) []) = 1
      rw [hmem]
      show Nat.succ (pairCount (erase (flipLit (x, false)) ((x, true) :: [])) []) = 1
      have he : erase (flipLit (x, false)) ((x, true) :: [])
          = ([] : List (Nat × Bool)) := by
        rw [show flipLit (x, false) = (x, true) from rfl]
        show (if (x, true) == (x, true) then [] else (x, true) :: erase (x, true) []) = []
        rw [htrue]
        rfl
      rw [he]
      show Nat.succ (pairCount ([] : List (Nat × Bool)) []) = 1
      rfl
    rw [hinner]
    rfl
  show (2 : Nat) + pairCount ([] : List (Nat × Bool)) [(x, true), (x, false)] > 2
  rw [hpc]
  exact Nat.lt.base 2

theorem unitPairDeadSynCp (x : Nat) : DeadCp (unitPair x) :=
  deadSynDeadCp (unitPair x) [(x, true), (x, false)] 2
    (DerF.addC (unitPair x) (ineqOfClause [(x, true)]) (ineqOfClause [(x, false)])
      (DerF.initC (unitPair x) [(x, true)] (List.Mem.head _))
      (DerF.initC (unitPair x) [(x, false)] (List.Mem.tail _ (List.Mem.head _))))
    (unitPairDeadSyn x)

#print axioms pairCountBound
#print axioms suppBoundSumLt
#print axioms deadSynDeadCp
#print axioms unitPairDeadSynCp

end SFT.EchoContributions.SatSuppBound
