import SFT.InformationScience.EncodingMaps
import SFT.EchoContributions.NatPrelude
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.CpSaturationBound

/-!
Fused polynomial schedule (P=NP programme).

A fused state over arbitrary CNF: cutting-planes rows (the sealed-semantics
`Ineq` carrier of `CpSaturationBound`), a pivot-gated Gaussian side with a
finite pivot budget, and a finite tracked support family. Every firing must
produce a row that is genuinely better than everything already carried on
its tracked support (or a fresh Gaussian pivot). The summed per-support
slack over the family plus the pivot budget is a single potential; every
firing drops it by at least one, so any fused firing sequence is bounded by
a polynomial in the input size via `fireCountBound` of `CpSaturationBound`.
-/

namespace SFT.EchoContributions.FusedPolySchedule

open SFT.EchoContributions.NatPrelude
open SFT.EchoContributions.CpSaturationBound

abbrev Lit := Nat × Bool
abbrev Sup := List Lit

/-- Fused row: the sealed-semantics inequality carrier. -/
def Row := Ineq

def suppOf (r : Row) : Sup :=
  List.map (fun p : (Nat × Bool) × Nat => p.1) r.1

def rowC (r : Row) : Nat := r.2

-- Structural zero-axiom deciders (first-argument recursion with body-local
-- match: the verified zero-axiom shape from SatEngineResolve).

def natLeB : Nat → Nat → Bool
  | Nat.zero, Nat.zero => true
  | Nat.zero, Nat.succ _ => true
  | Nat.succ _, Nat.zero => false
  | Nat.succ a, Nat.succ b => natLeB a b

def natEqB : Nat → Nat → Bool
  | Nat.zero, Nat.zero => true
  | Nat.zero, Nat.succ _ => false
  | Nat.succ _, Nat.zero => false
  | Nat.succ a, Nat.succ b => natEqB a b

def boolEqB : Bool → Bool → Bool
  | true, true => true
  | true, false => false
  | false, true => false
  | false, false => true

def litEqB (u v : Lit) : Bool :=
  match natEqB u.1 v.1 with
  | false => false
  | true => boolEqB u.2 v.2

/-- Support equality: recursion on the first list, body-local match. -/
def suppEq : Sup → Sup → Bool
  | [], [] => true
  | [], _ :: _ => false
  | _ :: _, [] => false
  | a :: as, b :: bs =>
      match litEqB a b with
      | false => false
      | true => suppEq as bs

theorem suppEqCons :
    ∀ (a b : Lit) (as bs : Sup),
      suppEq (a :: as) (b :: bs) =
        match litEqB a b with
        | false => false
        | true => suppEq as bs :=
  fun _ _ _ _ => rfl

theorem natEqBRefl : ∀ (x : Nat), natEqB x x = true := by
  intro x
  induction x with
  | zero => rfl
  | succ y ih =>
      unfold natEqB
      exact ih

theorem boolEqBRefl : ∀ (s : Bool), boolEqB s s = true := by
  intro s
  cases s <;> rfl

theorem natEqBSym : ∀ (x y : Nat), natEqB x y = natEqB y x := by
  intro x
  induction x with
  | zero => intro y; cases y <;> rfl
  | succ k ih =>
      intro y
      cases y with
      | zero => rfl
      | succ m => exact ih m

theorem boolEqBSym : ∀ (s t : Bool), boolEqB s t = boolEqB t s := by
  intro s t
  cases s <;> cases t <;> rfl

theorem litEqBRefl : ∀ (u : Lit), litEqB u u = true := by
  intro u
  cases u with
  | mk x s =>
      unfold litEqB
      rw [natEqBRefl]
      exact boolEqBRefl s

theorem litEqBSym : ∀ (u v : Lit), litEqB u v = litEqB v u := by
  intro u v
  unfold litEqB
  rw [natEqBSym]
  cases natEqB v.1 u.1 with
  | false => rfl
  | true => rw [boolEqBSym]

theorem suppEqRefl : ∀ (S : Sup), suppEq S S = true := by
  intro S
  induction S with
  | nil => rfl
  | cons a as ih =>
      unfold suppEq
      rw [litEqBRefl]
      exact ih

theorem suppEqSym : ∀ (S T : Sup), suppEq S T = suppEq T S := by
  intro S
  induction S with
  | nil =>
      intro T
      cases T <;> rfl
  | cons a as ih =>
      intro T
      cases T with
      | nil => rfl
      | cons b bs =>
          rw [suppEqCons, suppEqCons]
          cases h1 : litEqB a b with
          | false => rw [litEqBSym, h1]
          | true =>
              rw [litEqBSym, h1]
              exact ih bs

theorem natEqBTrans :
    ∀ (x y z : Nat),
      natEqB x y = true → natEqB y z = true → natEqB x z = true := by
  intro x
  induction x with
  | zero =>
      intro y z h1 h2
      cases y with
      | zero => exact h2
      | succ k => exact nomatch h1
  | succ k ih =>
      intro y z h1 h2
      cases y with
      | zero => exact nomatch h1
      | succ m =>
          unfold natEqB at h1
          cases z with
          | zero => exact nomatch h2
          | succ n =>
              unfold natEqB
              exact ih m n h1 h2

theorem boolEqBTrans :
    ∀ (x y z : Bool),
      boolEqB x y = true → boolEqB y z = true → boolEqB x z = true := by
  intro x y z h1 h2
  cases x with
  | true =>
      cases y with
      | true =>
          cases z with
          | true => rfl
          | false => exact nomatch h2
      | false => exact nomatch h1
  | false =>
      cases y with
      | true => exact nomatch h1
      | false =>
          cases z with
          | true => exact nomatch h2
          | false => rfl

theorem litEqBElim :
    ∀ (x : Nat) (s : Bool) (y : Nat) (t : Bool),
      litEqB (x, s) (y, t) = true →
        natEqB x y = true ∧ boolEqB s t = true := by
  intro x s y t h
  cases hn : natEqB x y with
  | false =>
      have hred : litEqB (x, s) (y, t) = false := by
        unfold litEqB
        rw [hn]
      rw [hred] at h
      exact nomatch h
  | true =>
      have hred : litEqB (x, s) (y, t) = boolEqB s t := by
        unfold litEqB
        rw [hn]
      rw [hred] at h
      exact ⟨rfl, h⟩

theorem litEqBIntro :
    ∀ (x : Nat) (s : Bool) (y : Nat) (t : Bool),
      natEqB x y = true → boolEqB s t = true →
        litEqB (x, s) (y, t) = true := by
  intro x s y t h1 h2
  unfold litEqB
  rw [h1]
  exact h2

theorem litEqBTrans :
    ∀ (u v w : Lit),
      litEqB u v = true → litEqB v w = true → litEqB u w = true := by
  intro u v w h1 h2
  cases u with
  | mk ux us =>
      cases v with
      | mk vx vs =>
          cases w with
          | mk wx ws =>
              have e1 := litEqBElim ux us vx vs h1
              have e2 := litEqBElim vx vs wx ws h2
              exact litEqBIntro ux us wx ws
                (natEqBTrans ux vx wx e1.1 e2.1)
                (boolEqBTrans us vs ws e1.2 e2.2)

theorem suppEqConsElim :
    ∀ (a b : Lit) (as bs : Sup),
      suppEq (a :: as) (b :: bs) = true →
        litEqB a b = true ∧ suppEq as bs = true := by
  intro a b as bs h
  cases hab : litEqB a b with
  | false =>
      have hred : suppEq (a :: as) (b :: bs) = false := by
        rw [suppEqCons, hab]
      rw [hred] at h
      exact nomatch h
  | true =>
      have hred : suppEq (a :: as) (b :: bs) = suppEq as bs := by
        rw [suppEqCons, hab]
      rw [hred] at h
      exact ⟨rfl, h⟩

theorem suppEqTrans :
    ∀ (S T U : Sup),
      suppEq S T = true → suppEq T U = true → suppEq S U = true := by
  intro S
  induction S with
  | nil =>
      intro T U h1 h2
      cases T with
      | nil => exact h2
      | cons c cs => exact nomatch h1
  | cons a as ih =>
      intro T U h1 h2
      cases T with
      | nil => exact nomatch h1
      | cons b bs =>
          have e1 := suppEqConsElim a b as bs h1
          cases U with
          | nil => exact nomatch h2
          | cons c cs =>
              have e2 := suppEqConsElim b c bs cs h2
              rw [suppEqCons]
              rw [litEqBTrans a b c e1.1 e2.1]
              exact ih bs cs e1.2 e2.2

-- Decider soundness for the structural order.

theorem natLeBTrue : ∀ (a b : Nat), natLeB a b = true → a ≤ b := by
  intro a
  induction a with
  | zero => intro b _; exact Nat.zero_le b
  | succ k ih =>
      intro b h
      cases b with
      | zero => exact nomatch h
      | succ m => exact Nat.succ_le_succ (ih m h)

theorem natLeBFalse : ∀ (a b : Nat), natLeB a b = false → b + 1 ≤ a := by
  intro a
  induction a with
  | zero =>
      intro b h
      cases b <;> exact nomatch h
  | succ k ih =>
      intro b h
      cases b with
      | zero => exact Nat.succ_le_succ (Nat.zero_le k)
      | succ m => exact Nat.succ_le_succ (ih m h)

/-- Structural minimum. -/
def minNatB (a b : Nat) : Nat :=
  match natLeB a b with
  | true => a
  | false => b

theorem minNatBLeftright : ∀ (a b : Nat), minNatB a b ≤ b := by
  intro a b
  unfold minNatB
  cases h1 : natLeB a b with
  | true => exact natLeBTrue a b h1
  | false => exact Nat.le_refl b

theorem minNatBStrict :
    ∀ (a b : Nat), a + 1 ≤ b → minNatB a b + 1 ≤ b := by
  intro a b h
  unfold minNatB
  cases h1 : natLeB a b with
  | false =>
      exact absurd
        (Nat.le_trans h (Nat.le_of_succ_le (natLeBFalse a b h1)))
        (Nat.not_succ_le_self a)
  | true => exact h

theorem notLeFlip : ∀ (a b : Nat), a ≤ b → b + 1 ≤ a → False := by
  intro a b h1 h2
  exact Nat.not_succ_le_self b (Nat.le_trans h2 h1)

-- Bool membership helpers over lists (structural, zero axiom; note the
-- Lean 4.35 argument order: list first, predicate second).

theorem listAnyCons :
    ∀ (as : List α) (f : α → Bool) (a : α),
      List.any (a :: as) f = (f a || List.any as f) := by
  intro as f a
  rfl

theorem anyConsFalse :
    ∀ (as : List α) (f : α → Bool) (a : α),
      List.any (a :: as) f = false → f a = false ∧ List.any as f = false := by
  intro as f a h
  have hred : (f a || List.any as f) = false := List.any_cons.symm.trans h
  cases hfa : f a with
  | true =>
      rw [hfa] at hred
      exact nomatch hred
  | false =>
      rw [hfa] at hred
      exact ⟨rfl, hred⟩

/-- `rs` already carries a row on the same support with a no-worse bound. -/
def covered (rs : List Row) (r : Row) : Bool :=
  List.any rs (fun r' => suppEq (suppOf r') (suppOf r) && natLeB (rowC r') (rowC r))

/-- The new row's support is in the tracked family. -/
def inFam (fam : List Sup) (r : Row) : Bool :=
  List.any fam (fun S => suppEq (suppOf r) S)

/-- Firing gate for one derived row: genuinely new bound, within budget,
tracked support. -/
def addGate (fam : List Sup) (bnd : Nat) (rs : List Row) (r : Row) : Bool :=
  match covered rs r with
  | true => false
  | false =>
      match natLeB (rowC r) bnd with
      | false => false
      | true => inFam fam r

theorem gateSplit :
    ∀ (fam : List Sup) (bnd : Nat) (rs : List Row) (r : Row),
      addGate fam bnd rs r = true →
        covered rs r = false ∧ rowC r ≤ bnd ∧ inFam fam r = true := by
  intro fam bnd rs r h
  cases hc : covered rs r with
  | true =>
      have hred : addGate fam bnd rs r = false := by
        unfold addGate
        rw [hc]
      rw [hred] at h
      exact nomatch h
  | false =>
      cases hb : natLeB (rowC r) bnd with
      | false =>
          have hred : addGate fam bnd rs r = false := by
            unfold addGate
            rw [hc, hb]
          rw [hred] at h
          exact nomatch h
      | true =>
          have hred : addGate fam bnd rs r = inFam fam r := by
            unfold addGate
            rw [hc, hb]
          rw [hred] at h
          exact ⟨rfl, natLeBTrue (rowC r) bnd hb, h⟩

/-- Best (least) bound carried on a tracked support, starting from `lim`. -/
def bestBound (S : Sup) : List Row → Nat → Nat
  | [], acc => acc
  | r :: rest, acc =>
      match suppEq (suppOf r) S with
      | true => bestBound S rest (minNatB (rowC r) acc)
      | false => bestBound S rest acc

theorem bestBoundLe :
    ∀ (S : Sup) (rs : List Row) (acc : Nat), bestBound S rs acc ≤ acc := by
  intro S rs
  induction rs with
  | nil => intro acc; exact Nat.le_refl acc
  | cons q qs ih =>
      intro acc
      unfold bestBound
      cases suppEq (suppOf q) S with
      | true =>
          exact Nat.le_trans (ih (minNatB (rowC q) acc))
            (minNatBLeftright (rowC q) acc)
      | false => exact ih acc

/-- Appending a row of the same support lowers the tracked best bound to
the structural minimum of the new bound and the old best. -/
theorem bestBoundAppendSame :
    ∀ (S : Sup) (rs : List Row) (r : Row) (acc : Nat),
      suppEq (suppOf r) S = true →
      bestBound S (rs ++ [r]) acc = minNatB (rowC r) (bestBound S rs acc) := by
  intro S rs
  induction rs with
  | nil =>
      intro r acc h
      show bestBound S [r] acc = minNatB (rowC r) acc
      unfold bestBound
      rw [h]
      rfl
  | cons q qs ih =>
      intro r acc h
      rw [appendCons]
      unfold bestBound
      cases hq : suppEq (suppOf q) S with
      | true => rw [ih r (minNatB (rowC q) acc) h]
      | false => rw [ih r acc h]

/-- Appending a row of a different support changes nothing. -/
theorem bestBoundAppendOther :
    ∀ (S : Sup) (rs : List Row) (r : Row) (acc : Nat),
      suppEq (suppOf r) S = false →
      bestBound S (rs ++ [r]) acc = bestBound S rs acc := by
  intro S rs
  induction rs with
  | nil =>
      intro r acc h
      show bestBound S [r] acc = acc
      unfold bestBound
      rw [h]
      rfl
  | cons q qs ih =>
      intro r acc h
      rw [appendCons]
      unfold bestBound
      cases hq : suppEq (suppOf q) S with
      | true => rw [ih r (minNatB (rowC q) acc) h]
      | false => rw [ih r acc h]

/-- Appending never raises the tracked best bound. -/
theorem bestBoundAppendLE :
    ∀ (S : Sup) (rs : List Row) (r : Row) (acc : Nat),
      bestBound S (rs ++ [r]) acc ≤ bestBound S rs acc := by
  intro S rs
  induction rs with
  | nil =>
      intro r acc
      show bestBound S [r] acc ≤ acc
      unfold bestBound
      cases suppEq (suppOf r) S with
      | true => exact minNatBLeftright (rowC r) acc
      | false => exact Nat.le_refl acc
  | cons q qs ih =>
      intro r acc
      rw [appendCons]
      unfold bestBound
      cases hq : suppEq (suppOf q) S with
      | true => exact ih r (minNatB (rowC q) acc)
      | false => exact ih r acc

/-- If the row is uncovered, every same-support bound it could meet is
strictly worse than its own, so the tracked best stays above it. -/
theorem coveredFalseBest :
    ∀ (S : Sup) (rs : List Row) (r : Row) (lim acc : Nat),
      suppEq (suppOf r) S = true →
      covered rs r = false →
      rowC r + 1 ≤ acc →
      rowC r + 1 ≤ lim →
      rowC r + 1 ≤ bestBound S rs acc := by
  intro S rs
  induction rs with
  | nil =>
      intro r lim acc _ _ hacc _
      unfold bestBound
      exact hacc
  | cons q qs ih =>
      intro r lim acc hS hcov hacc hlim
      unfold bestBound
      unfold covered at hcov
      have hstep :=
        anyConsFalse qs
          (fun r' => suppEq (suppOf r') (suppOf r) && natLeB (rowC r') (rowC r))
          q hcov
      cases hq : suppEq (suppOf q) S with
      | false => exact ih r lim acc hS hstep.2 hacc hlim
      | true =>
          have hq' : suppEq S (suppOf q) = true := by
            rw [suppEqSym]
            exact hq
          have hqr : suppEq (suppOf q) (suppOf r) = true := by
            rw [suppEqSym]
            exact suppEqTrans (suppOf r) S (suppOf q) hS hq'
          have h1p := hstep.1
          rw [hqr] at h1p
          have hge : rowC r + 1 ≤ rowC q :=
            natLeBFalse (rowC q) (rowC r) h1p
          have hacc' : rowC r + 1 ≤ minNatB (rowC q) acc := by
            unfold minNatB
            cases h3 : natLeB (rowC q) acc with
            | true => exact hge
            | false => exact hacc
          exact ih r acc (minNatB (rowC q) acc) hS hstep.2 hacc' hacc

-- Tracked support family built from the clause list: every clause support,
-- the whole-variable support and the empty support.

def appendAll : List Sup → Sup
  | [] => []
  | s :: rest => s ++ appendAll rest

def suppFam (cs : List Sup) : List Sup := cs ++ [[], appendAll cs]

theorem lenPairTail {α : Type} :
    ∀ (xs : List α) (a b : α), (xs ++ [a, b]).length = xs.length + 2 := by
  intro xs
  induction xs with
  | nil => intro a b; rfl
  | cons c ys ih =>
      intro a b
      show Nat.succ ((ys ++ [a, b]).length) =
        Nat.succ (Nat.succ (Nat.succ ys.length))
      rw [ih a b]

theorem suppFamLen : ∀ (cs : List Sup), (suppFam cs).length = cs.length + 2 := by
  intro cs
  unfold suppFam
  exact lenPairTail (α := Sup) cs [] (appendAll cs)

/-- Family slack: the summed best bounds over the tracked family. -/
def sumFam (fam : List Sup) (rs : List Row) (lim : Nat) : Nat :=
  List.foldr (fun S acc => bestBound S rs lim + acc) 0 fam

theorem sumFamMono :
    ∀ (fam : List Sup) (rs : List Row) (r : Row) (lim : Nat),
      sumFam fam (rs ++ [r]) lim ≤ sumFam fam rs lim := by
  intro fam rs r
  induction fam with
  | nil => intro lim; exact Nat.le_refl 0
  | cons S qs ih =>
      intro lim
      show bestBound S (rs ++ [r]) lim + sumFam qs (rs ++ [r]) lim
        ≤ bestBound S rs lim + sumFam qs rs lim
      exact nat_add_le_add (bestBoundAppendLE S rs r lim) (ih lim)

theorem sumFamAppendDrop :
    ∀ (fam : List Sup) (rs : List Row) (r : Row) (lim : Nat),
      covered rs r = false →
      inFam fam r = true →
      rowC r + 1 ≤ lim →
      sumFam fam (rs ++ [r]) lim + 1 ≤ sumFam fam rs lim := by
  intro fam rs r
  induction fam with
  | nil =>
      intro lim hcov hin _
      unfold inFam at hin
      exact nomatch hin
  | cons S qs ih =>
      intro lim hcov hin hlt
      unfold sumFam
      cases hS' : suppEq (suppOf r) S with
      | true =>
          have hbest : bestBound S (rs ++ [r]) lim + 1 ≤ bestBound S rs lim := by
            rw [bestBoundAppendSame S rs r lim hS']
            exact minNatBStrict (rowC r) (bestBound S rs lim)
              (coveredFalseBest S rs r lim lim hS' hcov hlt hlt)
          have hmono := sumFamMono qs rs r lim
          show bestBound S (rs ++ [r]) lim + sumFam qs (rs ++ [r]) lim + 1
            ≤ bestBound S rs lim + sumFam qs rs lim
          exact Nat.le_trans (Nat.le_of_eq (Nat.add_right_comm _ _ _))
            (nat_add_le_add hbest hmono)
      | false =>
          unfold inFam at hin
          have hin' :
              (suppEq (suppOf r) S ||
                List.any qs (fun S => suppEq (suppOf r) S)) = true :=
            (listAnyCons qs (fun S => suppEq (suppOf r) S) S).symm.trans hin
          rw [hS'] at hin'
          show bestBound S (rs ++ [r]) lim + sumFam qs (rs ++ [r]) lim + 1
            ≤ bestBound S rs lim + sumFam qs rs lim
          rw [bestBoundAppendOther S rs r lim hS']
          rw [Nat.add_assoc]
          exact nat_add_le_add_left (ih lim hcov hin' hlt) _

theorem sumFamBound :
    ∀ (fam : List Sup) (rs : List Row) (lim : Nat),
      sumFam fam rs lim ≤ fam.length * lim := by
  intro fam rs
  induction fam with
  | nil =>
      intro lim
      exact Nat.le_of_eq (Eq.symm (Nat.zero_mul lim))
  | cons S qs ih =>
      intro lim
      have hb := bestBoundLe S rs lim
      have hq := ih lim
      have hstep : bestBound S rs lim + sumFam qs rs lim ≤ lim + qs.length * lim :=
        nat_add_le_add hb hq
      show bestBound S rs lim + sumFam qs rs lim ≤ (S :: qs).length * lim
      have hgoal : (S :: qs).length * lim = lim + qs.length * lim := by
        show Nat.succ qs.length * lim = lim + qs.length * lim
        rw [Nat.succ_mul, nat_add_comm]
      rw [hgoal]
      exact hstep

-- Fused state and its potential.

set_option genInjectivity false in
structure FState where
  rows : List Row
  piv : List Nat
  slack : Nat

/-- Potential: family slack plus the remaining pivot budget. -/
def fusedP (fam : List Sup) (lim : Nat) (st : FState) : Nat :=
  sumFam fam st.rows lim + st.slack

/-- Quotient row by a positive divisor (division firing data). -/
def divCoeff (d : Nat) : ((Nat × Bool) × Nat) → ((Nat × Bool) × Nat) :=
  fun p => ((p.1.1, p.1.2), p.2 / d)

def divRow (r : Row) (d : Nat) : Row :=
  (List.map (divCoeff d) r.1, rowC r / d)

/-- Pivot gate: the pivot is new and the budget is positive. -/
def pivGate (st : FState) (p : Nat) : Bool :=
  match List.any st.piv (fun q => natEqB q p) with
  | true => false
  | false => natLeB 1 st.slack

/-- The fused firing relation: a gated derived row (certified addition or
gated division quotient) or a fresh Gaussian pivot. -/
inductive FFire (fam : List Sup) (bnd : Nat) : FState → FState → Prop where
  | addF : ∀ (st : FState) (r : Row),
      addGate fam bnd st.rows r = true →
      FFire fam bnd st ⟨st.rows ++ [r], st.piv, st.slack⟩
  | divF : ∀ (st : FState) (r : Row) (d : Nat),
      addGate fam bnd st.rows (divRow r d) = true →
      FFire fam bnd st ⟨st.rows ++ [divRow r d], st.piv, st.slack⟩
  | pivF : ∀ (st : FState) (p : Nat),
      pivGate st p = true →
      FFire fam bnd st ⟨st.rows, st.piv ++ [p], st.slack - 1⟩

/-- Truncated-subtraction step, zero axiom: a positive number minus one,
plus one, is at most the number. -/
theorem subOneAddOneLE : ∀ (n : Nat), 1 ≤ n → n - 1 + 1 ≤ n := by
  intro n hn
  cases n with
  | zero => exact nomatch hn
  | succ k => exact Nat.le_refl (k + 1)

/-- Every firing drops the fused potential by at least one. -/
theorem fusedPDrop :
    ∀ (fam : List Sup) (bnd : Nat) (st st' : FState),
      FFire fam bnd st st' →
      fusedP fam (bnd + 1) st' + 1 ≤ fusedP fam (bnd + 1) st := by
  intro fam bnd st st' hf
  cases hf with
  | addF r hg =>
      have hs := gateSplit fam bnd st.rows r hg
      have hdrop := sumFamAppendDrop fam st.rows r (bnd + 1) hs.1 hs.2.2
        (Nat.add_le_add_right hs.2.1 1)
      unfold fusedP
      show (sumFam fam (st.rows ++ [r]) (bnd + 1) + st.slack) + 1
        ≤ sumFam fam st.rows (bnd + 1) + st.slack
      exact Nat.le_trans (Nat.le_of_eq (Nat.add_right_comm _ _ _))
        (Nat.add_le_add_right hdrop st.slack)
  | divF r d hg =>
      have hs := gateSplit fam bnd st.rows (divRow r d) hg
      have hdrop := sumFamAppendDrop fam st.rows (divRow r d) (bnd + 1) hs.1
        hs.2.2 (Nat.add_le_add_right hs.2.1 1)
      unfold fusedP
      show (sumFam fam (st.rows ++ [divRow r d]) (bnd + 1) + st.slack) + 1
        ≤ sumFam fam st.rows (bnd + 1) + st.slack
      exact Nat.le_trans (Nat.le_of_eq (Nat.add_right_comm _ _ _))
        (Nat.add_le_add_right hdrop st.slack)
  | pivF p hg =>
      unfold fusedP
      cases h1 : List.any st.piv (fun q => natEqB q p) with
      | true =>
          have hred : pivGate st p = false := by
            unfold pivGate
            rw [h1]
          rw [hred] at hg
          exact nomatch hg
      | false =>
          cases h2 : natLeB 1 st.slack with
          | false =>
              have hred : pivGate st p = false := by
                unfold pivGate
                rw [h1, h2]
              rw [hred] at hg
              exact nomatch hg
          | true =>
              rw [Nat.add_assoc]
              exact Nat.add_le_add_left
                (subOneAddOneLE st.slack (natLeBTrue 1 st.slack h2)) _

/-- Schedule bound: any fused firing sequence is bounded by the initial
potential. -/
theorem fusedScheduleBound :
    ∀ (fam : List Sup) (bnd M₀ : Nat) (st₀ st₁ : FState) (K : Nat),
      StepSeq (fun a b => FFire fam bnd a b)
        (fun st => fusedP fam (bnd + 1) st) st₀ K st₁ →
      fusedP fam (bnd + 1) st₀ ≤ M₀ →
      K ≤ M₀ := by
  intro fam bnd M₀ st₀ st₁ K hseq hM
  exact fireCountBound (fun a b => FFire fam bnd a b)
    (fun st => fusedP fam (bnd + 1) st) st₀ st₁ K M₀ hseq hM

/-- Initial potential bound: polynomial capacity in the family size, the
budget and the initial pivot budget. -/
theorem fusedPBound :
    ∀ (fam : List Sup) (bnd : Nat) (st : FState),
      fusedP fam (bnd + 1) st ≤ fam.length * (bnd + 1) + st.slack := by
  intro fam bnd st
  unfold fusedP
  exact nat_add_le_add (sumFamBound fam st.rows (bnd + 1)) (Nat.le_refl st.slack)

-- Clash semantics over the sealed reading.

theorem emptyRowRefutes :
    ∀ (c : Nat) (b : List (Nat × Bool)), 1 ≤ c → ¬ (c ≤ lhsEval b []) := by
  intro c b hc h
  rw [lhsEvalNil b] at h
  cases c with
  | zero => exact nomatch hc
  | succ k => exact nomatch h

theorem coefClashRefutes :
    ∀ (ts : List ((Nat × Bool) × Nat)) (c : Nat) (b : List (Nat × Bool)),
      coefSum ts + 1 ≤ c → ¬ (c ≤ lhsEval b ts) := by
  intro ts c b hsum h
  have hb : lhsEval b ts ≤ coefSum ts := lhsBudget b ts
  exact notLeFlip c (coefSum ts) (Nat.le_trans h hb) hsum

/-- The closed-world reading underlying `valb` is the sealed lookup. -/
theorem sealedValbBridge :
    ∀ (b : List (Nat × Bool)) (x : Nat),
      valb b x = valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x) :=
  fun b x => rfl

/-- Sealed closed-world reading bounds every variable by one: the boolean
budget behind every row capacity in this module, stated directly over the
sealed lookup carrier. -/
theorem sealedValbAtMostOne :
    ∀ (b : List (Nat × Bool)) (x : Nat),
      valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x) ≤ 1 := by
  intro b x
  unfold valbOf
  cases SFT.InformationScience.EncodingMaps.lookupFirst b x with
  | none => exact Nat.zero_le 1
  | some v =>
      cases v with
      | true => exact Nat.le_refl 1
      | false => exact Nat.zero_le 1

/-- Hence the reading `valb` itself is bounded by one. -/
theorem valbAtMostOne :
    ∀ (b : List (Nat × Bool)) (x : Nat), valb b x ≤ 1 := by
  intro b x
  rw [sealedValbBridge]
  exact sealedValbAtMostOne b x

end SFT.EchoContributions.FusedPolySchedule
