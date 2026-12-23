import SFT.Computation.DynamicProgrammingTrace
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.NatPrelude

namespace SFT.EchoContributions.SwitchRank
open SFT.EchoContributions.NatPrelude (listLength listMap listMap_length listLength_cons listLength_nil listAppend nat_le_add_right)

abbrev Literal := Nat × Bool
abbrev Clause := List Literal
abbrev Assignment := List (Nat × Bool)

def boolNot (b : Bool) : Bool := match b with
  | false => true
  | true => false

def boolAnd (a b : Bool) : Bool := match a with
  | false => false
  | true => b

def boolXor (a b : Bool) : Bool := match a with
  | false => b
  | true => boolNot b

theorem boolAndFalse (a : Bool) : (boolAnd a false) = false := by cases a <;> rfl
theorem boolAndTrue (a : Bool) : (boolAnd a true) = a := by cases a <;> rfl
theorem boolFalseAnd (b : Bool) : (boolAnd false b) = false := by cases b <;> rfl
theorem boolXorFalse (b : Bool) : (boolXor false b) = b := by cases b <;> rfl
theorem boolXorTrue (b : Bool) : (boolXor true b) = boolNot b := by cases b <;> rfl
theorem boolNotFalse : (boolNot false) = true := by rfl

def switchParity : List Bool → List Bool → Bool
  | a :: as, s :: ss => boolXor (boolAnd a s) (switchParity as ss)
  | [], _ => false
  | _ :: _, [] => false

theorem zeroSwitches (as : List Bool) :
    switchParity as (listMap (fun _ => false) as) = false := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    change (boolXor (boolAnd a false) (switchParity as (listMap (fun _ => false) as))) = false
    rw [boolAndFalse, boolXorFalse, ih]

theorem clauseSwitches (as : List Bool) :
    true ∈ as ↔ ∃ ss, listLength ss = listLength as ∧ switchParity as ss = true := by
  induction as with
  | nil =>
    constructor
    · intro h
      cases h
    · rintro ⟨ss, hlen, hpar⟩
      cases ss with
      | nil => cases hpar
      | cons s ss => cases hpar
  | cons a as ih =>
    constructor
    · intro h
      cases h with
      | head =>
        refine ⟨true :: listMap (fun _ => false) as, ?_, ?_⟩
        · rw [listLength_cons, listMap_length, listLength_cons]
        · rw [switchParity, zeroSwitches, boolAndTrue, boolXorTrue, boolNotFalse]
      | tail _ h =>
        obtain ⟨ss, hlen, hpar⟩ := ih.mp h
        refine ⟨false :: ss, ?_, ?_⟩
        · rw [listLength_cons, listLength_cons, hlen]
        · rw [switchParity, boolAndFalse, boolXorFalse, hpar]
    · rintro ⟨ss, hlen, hpar⟩
      cases a with
      | true => exact List.Mem.head _
      | false =>
        cases ss with
        | nil => cases hpar
        | cons s ss =>
          have hlen' : listLength ss = listLength as := by
            rw [listLength_cons, listLength_cons, Nat.add_comm, Nat.add_one, Nat.add_comm, Nat.add_one] at hlen
            exact Nat.succ.inj hlen
          have hpar' : switchParity as ss = true := by
            rw [switchParity, boolFalseAnd, boolXorFalse] at hpar
            exact hpar
          exact List.Mem.tail _ (ih.mpr ⟨ss, hlen', hpar'⟩)

open SFT.InformationScience.EncodingMaps (lookupFirst)

def assignmentValue (a : Assignment) (i : Nat) : Option Bool := lookupFirst a i

theorem assignmentValue_nil (i : Nat) : assignmentValue [] i = none := by
  unfold assignmentValue lookupFirst
  rfl

theorem assignmentValue_cons (a : Assignment) (i : Nat) (v : Bool) :
    assignmentValue ((i,v)::a) i = some v := by
  unfold assignmentValue lookupFirst
  rw [if_pos rfl]

abbrev BitVec := List Bool

def bitAt : Nat → BitVec → Bool
  | 0, b :: bs => b
  | n+1, _ :: bs => bitAt n bs
  | _, [] => false

def bitXorVec : BitVec → BitVec → BitVec
  | [], bs => bs
  | as, [] => as
  | a :: as, b :: bs => boolXor a b :: bitXorVec as bs

def singleBit : Nat → BitVec
  | 0 => [true]
  | n+1 => false :: singleBit n

def homogenizingBit : Nat → BitVec
  | 0 => [true]
  | n+1 => false :: homogenizingBit n

def operand (lit : Literal) (variables : Nat) : BitVec :=
  match lit with
  | (i, true) => singleBit i
  | (i, false) => bitXorVec (singleBit i) (homogenizingBit variables)

def rowsForClause : Clause → Nat → List BitVec
  | [], _ => [[]]
  | lit :: rest, variables =>
    let op := operand lit variables
    listAppend (listMap (fun v => bitXorVec v op) (rowsForClause rest variables))
      (rowsForClause rest variables)

def choices (clauses : List Clause) (variables : Nat) : List (List BitVec) :=
  listMap (fun c => rowsForClause c variables) clauses

def listFlatMap {α β : Type} (f : α → List β) : List α → List β
  | [] => []
  | x :: xs => listAppend (f x) (listFlatMap f xs)

def productChoices : List (List BitVec) → List (List BitVec)
  | [] => [[]]
  | c :: cs =>
    listFlatMap (fun rest => listMap (fun row => row :: rest) c) (productChoices cs)

def listFoldl {α β : Type} (f : β → α → β) (init : β) : List α → β
  | [] => init
  | x :: xs => listFoldl f (f init x) xs

def reduce (basis : List BitVec) (v : BitVec) : BitVec :=
  match basis with
  | [] => v
  | b :: bs =>
    if bitAt 0 b then
      if bitAt 0 v then reduce bs (bitXorVec v b)
      else reduce bs v
    else reduce bs v

def insertBasis (basis : List BitVec) (v : BitVec) : List BitVec :=
  match reduce basis v with
  | [] => basis
  | _ :: _ => reduce basis v :: basis

def rank (vectors : List BitVec) : Nat :=
  listLength (listFoldl insertBasis [] vectors)

theorem rank_nil : rank [] = 0 := by rfl

theorem insertBasis_length_le (basis : List BitVec) (v : BitVec) :
    listLength (insertBasis basis v) ≤ listLength basis + 1 := by
  dsimp only [insertBasis, reduce] at *
  cases h : reduce basis v with
  | nil => exact nat_le_add_right _ _
  | cons b bs =>
    rw [listLength_cons, Nat.add_comm]
    exact Nat.le_refl _

theorem listFoldl_length_le (init : List BitVec) (xs : List BitVec) :
    listLength (listFoldl insertBasis init xs) ≤ listLength init + listLength xs := by
  induction xs generalizing init with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    have h1 := ih (insertBasis init x)
    have h2 := insertBasis_length_le init x
    calc
      listLength (listFoldl insertBasis init (x :: xs)) =
          listLength (listFoldl insertBasis (insertBasis init x) xs) := rfl
      _ ≤ listLength (insertBasis init x) + listLength xs := h1
      _ ≤ (listLength init + 1) + listLength xs := Nat.add_le_add_right h2 (listLength xs)
      _ = listLength init + listLength (x :: xs) := by rw [listLength_cons, Nat.add_assoc]

theorem rank_le_length (vectors : List BitVec) : rank vectors ≤ listLength vectors := by
  unfold rank
  have h := listFoldl_length_le [] vectors
  rw [listLength_nil, Nat.zero_add] at h
  exact h

-- Baseline checkpoint before constructor extension.
theorem insertBasis_length_ge (basis : List BitVec) (v : BitVec) :
    listLength basis ≤ listLength (insertBasis basis v) := by
  unfold insertBasis
  cases h : reduce basis v with
  | nil => exact Nat.le_refl _
  | cons b bs =>
      rw [listLength_cons, Nat.add_comm]
      exact nat_le_add_right _ _

theorem listFoldl_insertBasis_length_ge (init : List BitVec) (xs : List BitVec) :
    listLength init ≤ listLength (listFoldl insertBasis init xs) := by
  induction xs generalizing init with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
      have h1 := insertBasis_length_ge init x
      have h2 := ih (insertBasis init x)
      dsimp only [listFoldl]
      exact Nat.le_trans h1 h2

theorem listFoldl_insertBasis_append (init : List BitVec) (xs ys : List BitVec) :
    listFoldl insertBasis init (xs ++ ys) =
      listFoldl insertBasis (listFoldl insertBasis init xs) ys := by
  induction xs generalizing init with
  | nil => rfl
  | cons x xs ih =>
      dsimp only [listFoldl]
      exact ih (insertBasis init x)

theorem rank_append_ge (vectors more : List BitVec) :
    rank vectors ≤ rank (vectors ++ more) := by
  unfold rank
  rw [listFoldl_insertBasis_append]
  exact listFoldl_insertBasis_length_ge (listFoldl insertBasis [] vectors) more

def shiftClause (offset : Nat) (c : Clause) : Clause :=
  c.map (fun (i,b) => (i+offset,b))

def tripleClauses : List Clause :=
  [[(0,true),(1,true),(2,true)],
   [(0,true),(1,true),(2,false)],
   [(0,true),(1,false),(2,true)],
   [(0,true),(1,false),(2,false)],
   [(0,false),(1,true),(2,true)],
   [(0,false),(1,true),(2,false)],
   [(0,false),(1,false),(2,true)]]

def disjointTriples : Nat → List Clause
  | 0 => []
  | t+1 => disjointTriples t ++ (tripleClauses.map (shiftClause (3*t)))

theorem rank_disjointTriples_one_le_length :
    rank (listFlatMap (fun rows => rows) (choices (disjointTriples 1) 3)) ≤
      listLength (listFlatMap (fun rows => rows) (choices (disjointTriples 1) 3)) :=
  rank_le_length _

def firstOne : BitVec → Nat
  | [] => 0
  | b::bs => if b then 0 else 1 + firstOne bs

def isZeroBitVec : BitVec → Bool
  | [] => true
  | b::bs => boolAnd (!b) (isZeroBitVec bs)

theorem firstOne_nil : firstOne [] = 0 := rfl

theorem firstOne_cons_true (b : Bool) (bs : BitVec) (hb : b = true) :
    firstOne (b::bs) = 0 := by
  cases b with
  | true => rfl
  | false => cases hb

theorem firstOne_cons_false (b : Bool) (bs : BitVec) (hb : b = false) :
    firstOne (b::bs) = 1 + firstOne bs := by
  cases b with
  | false => rfl
  | true => cases hb

theorem isZeroBitVec_nil : isZeroBitVec [] = true := rfl

theorem isZeroBitVec_cons (b : Bool) (bs : BitVec) :
    isZeroBitVec (b::bs) = boolAnd (!b) (isZeroBitVec bs) := rfl

theorem firstOne_le_length (v : BitVec) : firstOne v ≤ listLength v := by
  induction v with
  | nil => exact Nat.le_refl _
  | cons b bs ih =>
      by_cases hb : b = true
      · rw [firstOne_cons_true b bs hb, listLength_cons]
        exact Nat.zero_le _
      · have hb' : b = false := by
          cases b with
          | false => rfl
          | true => exact False.elim (hb rfl)
        rw [firstOne_cons_false b bs hb', listLength_cons]
        exact Nat.add_le_add_left ih 1

theorem firstOne_lt_length_of_isZero_false (v : BitVec)
    (hz : isZeroBitVec v = false) : firstOne v < listLength v := by
  induction v with
  | nil =>
      unfold isZeroBitVec at hz
      cases hz
  | cons b bs ih =>
      by_cases hb : b = true
      · rw [firstOne_cons_true b bs hb, listLength_cons]
        exact Nat.lt_of_lt_of_le (Nat.zero_lt_one)
          (SFT.EchoContributions.NatPrelude.nat_le_add_right 1 (listLength bs))
      · have hb' : b = false := by
          cases b with
          | false => rfl
          | true => exact False.elim (hb rfl)
        rw [firstOne_cons_false b bs hb', listLength_cons]
        have hzs : isZeroBitVec bs = false := by
          rw [isZeroBitVec_cons, hb'] at hz
          exact hz
        exact Nat.add_lt_add_left (ih hzs) 1

theorem firstOne_false_cons_pos (bs : BitVec) : 0 < firstOne (false::bs) := by
  rw [firstOne_cons_false false bs rfl]
  exact Nat.lt_of_lt_of_le (Nat.zero_lt_one)
    (SFT.EchoContributions.NatPrelude.nat_le_add_right 1 (firstOne bs))

theorem firstOne_xor_same (a b : BitVec) (h : firstOne a = firstOne b)
    (ha : isZeroBitVec a = false) (hb : isZeroBitVec b = false) :
    firstOne (bitXorVec a b) > firstOne a := by
  induction a generalizing b with
  | nil =>
      unfold isZeroBitVec at ha
      cases ha
  | cons x xs ih =>
      cases b with
      | nil =>
          unfold isZeroBitVec at hb
          cases hb
      | cons y ys =>
          cases x with
          | false =>
              cases y with
              | false =>
                  have h' : firstOne xs = firstOne ys := by
                    rw [firstOne_cons_false false xs rfl, firstOne_cons_false false ys rfl,
                      Nat.add_comm 1 (firstOne xs), Nat.add_comm 1 (firstOne ys)] at h
                    exact Nat.succ.inj h
                  have ha' : isZeroBitVec xs = false := by
                    rw [isZeroBitVec_cons] at ha
                    exact ha
                  have hb' : isZeroBitVec ys = false := by
                    rw [isZeroBitVec_cons] at hb
                    exact hb
                  have hxor := ih ys h' ha' hb'
                  change firstOne (false :: bitXorVec xs ys) > 1 + firstOne xs
                  rw [firstOne_cons_false false (bitXorVec xs ys) rfl]
                  exact Nat.add_lt_add_left hxor 1
              | true =>
                  have hpos := firstOne_false_cons_pos xs
                  rw [firstOne_cons_true true ys rfl] at h
                  rw [h] at hpos
                  exact (Nat.lt_irrefl 0 hpos).elim
          | true =>
              cases y with
              | false =>
                  have hpos := firstOne_false_cons_pos ys
                  rw [firstOne_cons_true true xs rfl] at h
                  rw [← h] at hpos
                  exact (Nat.lt_irrefl 0 hpos).elim
              | true =>
                  change firstOne (false :: bitXorVec xs ys) > 0
                  exact firstOne_false_cons_pos _

def findFirstOne : List BitVec → Nat → Option BitVec
  | [], _ => none
  | b::bs, pos => if firstOne b = pos then some b else findFirstOne bs pos

theorem findFirstOne_eq_some_imp (basis : List BitVec) (pos : Nat) (b : BitVec)
    (h : findFirstOne basis pos = some b) : b ∈ basis ∧ firstOne b = pos := by
  induction basis with
  | nil => cases h
  | cons x xs ih =>
      by_cases hx : firstOne x = pos
      · rw [findFirstOne, if_pos hx] at h
        have hxb : x = b := Option.some.inj h
        subst b
        exact ⟨List.Mem.head _, hx⟩
      · rw [findFirstOne, if_neg hx] at h
        have h' := ih h
        exact ⟨List.Mem.tail _ h'.1, h'.2⟩

def insertBasisCorrect (basis : List BitVec) (v : BitVec) (fuel : Nat) : List BitVec :=
  match fuel with
  | 0 => basis
  | fuel+1 =>
      if isZeroBitVec v then basis
      else
        match findFirstOne basis (firstOne v) with
        | some b => insertBasisCorrect basis (bitXorVec v b) fuel
        | none => v :: basis

theorem insertBasisCorrect_of_isZero (basis : List BitVec) (v : BitVec) (fuel : Nat)
    (hz : isZeroBitVec v = true) : insertBasisCorrect basis v fuel = basis := by
  cases fuel with
  | zero => rfl
  | succ fuel =>
      dsimp only [insertBasisCorrect]
      rw [hz, if_pos rfl]

def headVector : List BitVec → BitVec
  | [] => []
  | v::vs => v

theorem insertBasisCorrect_measure (basis : List BitVec) :
    ∀ (v : BitVec) (fuel : Nat),
      (∀ b ∈ basis, isZeroBitVec b = false) →
      isZeroBitVec v = false →
      (insertBasisCorrect basis v fuel = basis ∨
        insertBasisCorrect basis v fuel = v :: basis ∨
        firstOne (headVector (insertBasisCorrect basis v fuel)) > firstOne v) := by
  intro v fuel
  induction fuel generalizing v with
  | zero =>
      intro hbasis hz
      left
      rfl
  | succ fuel ih =>
      intro hbasis hz
      unfold insertBasisCorrect
      cases hz' : isZeroBitVec v with
      | true =>
          rw [hz'] at hz
          cases hz
      | false =>
          change (match findFirstOne basis (firstOne v) with
            | some b => insertBasisCorrect basis (bitXorVec v b) fuel
            | none => v :: basis) = basis ∨
          (match findFirstOne basis (firstOne v) with
            | some b => insertBasisCorrect basis (bitXorVec v b) fuel
            | none => v :: basis) = v :: basis ∨
          firstOne (headVector (match findFirstOne basis (firstOne v) with
            | some b => insertBasisCorrect basis (bitXorVec v b) fuel
            | none => v :: basis)) > firstOne v
          cases hfind : findFirstOne basis (firstOne v) with
          | none =>
              right
              left
              rfl
          | some b =>
              dsimp only
              have hbmem : b ∈ basis ∧ firstOne b = firstOne v :=
                findFirstOne_eq_some_imp basis (firstOne v) b hfind
              have hbz : isZeroBitVec b = false := hbasis b hbmem.1
              have hx := firstOne_xor_same v b hbmem.2.symm hz hbz
              cases hzxor : isZeroBitVec (bitXorVec v b) with
              | true =>
                  left
                  exact insertBasisCorrect_of_isZero basis (bitXorVec v b) fuel hzxor
              | false =>
                  have ih' := ih (bitXorVec v b) hbasis hzxor
                  cases ih' with
                  | inl hres => left; exact hres
                  | inr hres =>
                      cases hres with
                      | inl heq =>
                          right
                          right
                          rw [heq]
                          dsimp only [headVector]
                          exact hx
                      | inr hgt =>
                          right
                          right
                          exact Nat.lt_trans hx hgt

def FirstOneDistinct (basis : List BitVec) : Prop :=
  ∀ b ∈ basis, ∀ c ∈ basis, firstOne b = firstOne c → b = c

theorem findFirstOne_none_imp (basis : List BitVec) (pos : Nat)
    (h : findFirstOne basis pos = none) : ∀ b ∈ basis, firstOne b ≠ pos := by
  induction basis with
  | nil =>
      intro b hb
      cases hb
  | cons x xs ih =>
      by_cases hx : firstOne x = pos
      · rw [findFirstOne, if_pos hx] at h
        cases h
      · rw [findFirstOne, if_neg hx] at h
        intro b hb
        cases hb with
        | head => exact hx
        | tail _ hb => exact ih h b hb

theorem firstOneDistinct_cons_of_not_mem (basis : List BitVec) (v : BitVec)
    (hdistinct : FirstOneDistinct basis)
    (hfind : findFirstOne basis (firstOne v) = none) :
    FirstOneDistinct (v :: basis) := by
  intro b hb c hc hpos
  have hne := findFirstOne_none_imp basis (firstOne v) hfind
  cases hb with
  | head =>
      cases hc with
      | head => rfl
      | tail _ hc => exact False.elim (hne c hc hpos.symm)
  | tail _ hb =>
      cases hc with
      | head =>
          exact False.elim (hne b hb hpos)
      | tail _ hc => exact hdistinct b hb c hc hpos

theorem insertBasisCorrect_firstOneDistinct (basis : List BitVec) (v : BitVec) (fuel : Nat)
    (hdistinct : FirstOneDistinct basis)
    (hz : isZeroBitVec v = false) :
    FirstOneDistinct (insertBasisCorrect basis v fuel) := by
  induction fuel generalizing v with
  | zero => exact hdistinct
  | succ fuel ih =>
      unfold insertBasisCorrect
      cases hz' : isZeroBitVec v with
      | true =>
          rw [hz'] at hz
          cases hz
      | false =>
          change FirstOneDistinct (match findFirstOne basis (firstOne v) with
            | some b => insertBasisCorrect basis (bitXorVec v b) fuel
            | none => v :: basis)
          cases hfind : findFirstOne basis (firstOne v) with
          | none => exact firstOneDistinct_cons_of_not_mem basis v hdistinct hfind
          | some b =>
              dsimp only
              cases hzxor : isZeroBitVec (bitXorVec v b) with
              | true =>
                  rw [insertBasisCorrect_of_isZero basis (bitXorVec v b) fuel hzxor]
                  exact hdistinct
              | false => exact ih (bitXorVec v b) hzxor

def rankCorrect (vectors : List BitVec) (fuel : Nat) : Nat :=
  listLength (listFoldl (fun basis v => insertBasisCorrect basis v fuel) [] vectors)

theorem listFoldl_insertBasisCorrect_firstOneDistinct (vectors : List BitVec) (fuel : Nat)
    (basis : List BitVec) (hdistinct : FirstOneDistinct basis) :
    FirstOneDistinct (listFoldl (fun basis v => insertBasisCorrect basis v fuel) basis vectors) := by
  induction vectors generalizing basis with
  | nil => exact hdistinct
  | cons v vs ih =>
      dsimp only [listFoldl]
      cases hz : isZeroBitVec v with
      | true =>
          rw [insertBasisCorrect_of_isZero basis v fuel hz]
          exact ih basis hdistinct
      | false =>
          have h1 := insertBasisCorrect_firstOneDistinct basis v fuel hdistinct hz
          exact ih (insertBasisCorrect basis v fuel) h1

theorem rankCorrect_firstOneDistinct (vectors : List BitVec) (fuel : Nat) :
    FirstOneDistinct (listFoldl (fun basis v => insertBasisCorrect basis v fuel) [] vectors) := by
  apply listFoldl_insertBasisCorrect_firstOneDistinct vectors fuel []
  intro b hb
  cases hb

theorem rankCorrect_one : rankCorrect (listFlatMap (fun rows => rows) (choices (disjointTriples 1) 3)) 10 = 4 := by decide

theorem rankCorrect_two : rankCorrect (listFlatMap (fun rows => rows) (choices (disjointTriples 2) 6)) 20 = 7 := by decide

theorem rankCorrect_three : rankCorrect (listFlatMap (fun rows => rows) (choices (disjointTriples 3) 9)) 30 = 10 := by decide

theorem listFoldl_insertBasisCorrect_append (basis : List BitVec) (vectors more : List BitVec)
    (fuel : Nat) :
    listFoldl (fun basis v => insertBasisCorrect basis v fuel) basis (vectors ++ more) =
      listFoldl (fun basis v => insertBasisCorrect basis v fuel)
        (listFoldl (fun basis v => insertBasisCorrect basis v fuel) basis vectors) more := by
  induction vectors generalizing basis with
  | nil => rfl
  | cons v vs ih =>
      dsimp only [listFoldl]
      exact ih (insertBasisCorrect basis v fuel)

theorem insertBasisCorrect_length_le (basis : List BitVec) (v : BitVec) (fuel : Nat) :
    listLength (insertBasisCorrect basis v fuel) ≤ listLength basis + 1 := by
  induction fuel generalizing v with
  | zero => exact nat_le_add_right _ _
  | succ fuel ih =>
      unfold insertBasisCorrect
      cases hz' : isZeroBitVec v with
      | true =>
          change listLength basis ≤ listLength basis + 1
          exact nat_le_add_right _ _
      | false =>
          change listLength (match findFirstOne basis (firstOne v) with
            | some b => insertBasisCorrect basis (bitXorVec v b) fuel
            | none => v :: basis) ≤ listLength basis + 1
          cases hfind : findFirstOne basis (firstOne v) with
          | none =>
              change listLength (v :: basis) ≤ listLength basis + 1
              rw [listLength_cons, Nat.add_comm]
              exact Nat.le_refl _
          | some b =>
              change listLength (insertBasisCorrect basis (bitXorVec v b) fuel) ≤ listLength basis + 1
              exact ih (bitXorVec v b)

theorem listFoldl_insertBasisCorrect_length_le (vectors : List BitVec) (fuel : Nat)
    (basis : List BitVec) :
    listLength (listFoldl (fun basis v => insertBasisCorrect basis v fuel) basis vectors) ≤
      listLength basis + listLength vectors := by
  induction vectors generalizing basis with
  | nil => exact Nat.le_refl _
  | cons v vs ih =>
      dsimp only [listFoldl]
      have h1 := ih (insertBasisCorrect basis v fuel)
      have h2 := insertBasisCorrect_length_le basis v fuel
      calc
        _ ≤ listLength (insertBasisCorrect basis v fuel) + listLength vs := h1
        _ ≤ (listLength basis + 1) + listLength vs := Nat.add_le_add_right h2 _
        _ = listLength basis + (1 + listLength vs) := Nat.add_assoc _ _ _

theorem rankCorrect_le_length (vectors : List BitVec) (fuel : Nat) :
    rankCorrect vectors fuel ≤ listLength vectors := by
  unfold rankCorrect
  have h := listFoldl_insertBasisCorrect_length_le vectors fuel []
  rw [listLength_nil, Nat.zero_add] at h
  exact h

theorem insertBasisCorrect_length_ge (basis : List BitVec) (v : BitVec) (fuel : Nat) :
    listLength basis ≤ listLength (insertBasisCorrect basis v fuel) := by
  induction fuel generalizing v with
  | zero => exact Nat.le_refl _
  | succ fuel ih =>
      unfold insertBasisCorrect
      cases hz' : isZeroBitVec v with
      | true =>
          change listLength basis ≤ listLength basis
          exact Nat.le_refl _
      | false =>
          change listLength basis ≤ listLength (match findFirstOne basis (firstOne v) with
            | some b => insertBasisCorrect basis (bitXorVec v b) fuel
            | none => v :: basis)
          cases hfind : findFirstOne basis (firstOne v) with
          | none =>
              change listLength basis ≤ listLength (v :: basis)
              rw [listLength_cons, Nat.add_comm]
              exact nat_le_add_right _ _
          | some b =>
              change listLength basis ≤ listLength (insertBasisCorrect basis (bitXorVec v b) fuel)
              exact ih (bitXorVec v b)

theorem listFoldl_insertBasisCorrect_length_ge (init : List BitVec) (xs : List BitVec) (fuel : Nat) :
    listLength init ≤ listLength (listFoldl (fun basis v => insertBasisCorrect basis v fuel) init xs) := by
  induction xs generalizing init with
  | nil => exact Nat.le_refl _
  | cons v vs ih =>
      have h1 := insertBasisCorrect_length_ge init v fuel
      have h2 := ih (insertBasisCorrect init v fuel)
      dsimp only [listFoldl]
      exact Nat.le_trans h1 h2

theorem rankCorrect_append_ge (vectors more : List BitVec) (fuel : Nat) :
    rankCorrect vectors fuel ≤ rankCorrect (vectors ++ more) fuel := by
  unfold rankCorrect
  rw [listFoldl_insertBasisCorrect_append]
  exact listFoldl_insertBasisCorrect_length_ge _ _ fuel

theorem rankCorrect_append_upper (vectors more : List BitVec) (fuel : Nat) :
    rankCorrect (vectors ++ more) fuel ≤ rankCorrect vectors fuel + listLength more := by
  unfold rankCorrect
  rw [listFoldl_insertBasisCorrect_append]
  exact listFoldl_insertBasisCorrect_length_le more fuel _

theorem rankCorrect_append_bounds (vectors more : List BitVec) (fuel : Nat) :
    rankCorrect vectors fuel ≤ rankCorrect (vectors ++ more) fuel ∧
      rankCorrect (vectors ++ more) fuel ≤ rankCorrect vectors fuel + listLength more :=
  ⟨rankCorrect_append_ge vectors more fuel, rankCorrect_append_upper vectors more fuel⟩

theorem insertBasisCorrect_nodup (basis : List BitVec) (v : BitVec) (fuel : Nat)
    (hbasis : basis.Nodup) : (insertBasisCorrect basis v fuel).Nodup := by
  induction fuel generalizing v with
  | zero => exact hbasis
  | succ fuel ih =>
      unfold insertBasisCorrect
      cases hz' : isZeroBitVec v with
      | true =>
          change basis.Nodup
          exact hbasis
      | false =>
          change (match findFirstOne basis (firstOne v) with
            | some b => insertBasisCorrect basis (bitXorVec v b) fuel
            | none => v :: basis).Nodup
          cases hfind : findFirstOne basis (firstOne v) with
          | none =>
              change (v :: basis).Nodup
              apply List.Pairwise.cons
              · intro c hc hEq
                have hne := findFirstOne_none_imp basis (firstOne v) hfind c hc
                have hfirst : firstOne v = firstOne c := congrArg firstOne hEq
                exact hne hfirst.symm
              · exact hbasis
          | some b =>
              change (insertBasisCorrect basis (bitXorVec v b) fuel).Nodup
              exact ih (bitXorVec v b)

theorem listFoldl_insertBasisCorrect_nodup (vectors : List BitVec) (fuel : Nat)
    (basis : List BitVec) (hbasis : basis.Nodup) :
    (listFoldl (fun basis v => insertBasisCorrect basis v fuel) basis vectors).Nodup := by
  induction vectors generalizing basis with
  | nil => exact hbasis
  | cons v vs ih =>
      dsimp only [listFoldl]
      exact ih (insertBasisCorrect basis v fuel)
        (insertBasisCorrect_nodup basis v fuel hbasis)

theorem rankCorrect_nodup (vectors : List BitVec) (fuel : Nat) :
    (listFoldl (fun basis v => insertBasisCorrect basis v fuel) [] vectors).Nodup := by
  apply listFoldl_insertBasisCorrect_nodup vectors fuel []
  exact List.Pairwise.nil

theorem rankCorrect_invariants (vectors : List BitVec) (fuel : Nat) :
    FirstOneDistinct (listFoldl (fun basis v => insertBasisCorrect basis v fuel) [] vectors) ∧
      (listFoldl (fun basis v => insertBasisCorrect basis v fuel) [] vectors).Nodup :=
  ⟨rankCorrect_firstOneDistinct vectors fuel, rankCorrect_nodup vectors fuel⟩

open SFT.EchoContributions.NatPrelude

theorem nodup_tail {α : Type} {x : α} {xs : List α} (h : (x :: xs).Nodup) : xs.Nodup :=
  List.Pairwise.of_cons h

theorem nodup_not_mem {α : Type} {x : α} {xs : List α} (h : (x :: xs).Nodup) : x ∉ xs := by
  intro hx
  exact (List.rel_of_pairwise_cons h hx) rfl

def rangeList : Nat → List Nat
  | 0 => []
  | n+1 => rangeList n ++ [n]

theorem mem_append_iff {α : Type} (xs ys : List α) (x : α) :
    x ∈ xs ++ ys ↔ x ∈ xs ∨ x ∈ ys := by
  induction xs generalizing x with
  | nil =>
      constructor
      · intro h; exact Or.inr h
      · intro h
        cases h with
        | inl h => cases h
        | inr h => exact h
  | cons a xs ih =>
      constructor
      · intro h
        cases h with
        | head => exact Or.inl (List.Mem.head _)
        | tail _ h =>
            cases (ih x).mp h with
            | inl h' => exact Or.inl (List.Mem.tail _ h')
            | inr h' => exact Or.inr h'
      · intro h
        cases h with
        | inl h =>
            cases h with
            | head => exact List.Mem.head _
            | tail _ h => exact List.Mem.tail _ ((ih x).mpr (Or.inl h))
        | inr h => exact List.Mem.tail _ ((ih x).mpr (Or.inr h))

theorem mem_singleton_iff {α : Type} (x a : α) : x ∈ [a] ↔ x = a := by
  constructor
  · intro h
    cases h with
    | head => rfl
    | tail _ h => cases h
  · intro h
    rw [h]
    exact List.Mem.head _

theorem mem_cons_iff {α : Type} (x a : α) (xs : List α) :
    x ∈ a :: xs ↔ x = a ∨ x ∈ xs := by
  constructor
  · intro h
    cases h with
    | head => exact Or.inl rfl
    | tail _ h => exact Or.inr h
  · intro h
    cases h with
    | inl h => rw [h]; exact List.Mem.head _
    | inr h => exact List.Mem.tail _ h

theorem listLength_append {α : Type} (xs ys : List α) :
    listLength (xs ++ ys) = listLength xs + listLength ys := by
  induction xs with
  | nil =>
      change listLength ys = 0 + listLength ys
      rw [Nat.zero_add]
  | cons x xs ih =>
      change 1 + listLength (xs ++ ys) = (1 + listLength xs) + listLength ys
      rw [ih, Nat.add_assoc]

theorem rangeList_length (N : Nat) : listLength (rangeList N) = N := by
  induction N with
  | zero => rfl
  | succ N ih =>
      change listLength (rangeList N ++ [N]) = N + 1
      rw [listLength_append, ih]
      rfl

theorem rangeList_mem_iff (N x : Nat) : x ∈ rangeList N ↔ x < N := by
  induction N generalizing x with
  | zero =>
      constructor
      · intro h; cases h
      · intro h; exact False.elim (Nat.not_lt_zero x h)
  | succ N ih =>
      change x ∈ rangeList N ++ [N] ↔ x < N + 1
      have hmem := (mem_append_iff (rangeList N) [N] x).mp
      have hs := (mem_singleton_iff x N).mp
      constructor
      · intro h
        have hc := hmem h
        cases hc with
        | inl h =>
            have hlt := (ih x).mp h
            exact Nat.lt_trans hlt (Nat.lt_succ_self N)
        | inr h =>
            have hN : x = N := hs h
            rw [hN]
            exact Nat.lt_succ_self N
      · intro h
        have hle := Nat.lt_succ_iff.mp h
        cases Nat.eq_or_lt_of_le hle with
        | inl heq =>
            apply (mem_append_iff (rangeList N) [N] x).mpr
            exact Or.inr ((mem_singleton_iff x N).mpr heq)
        | inr hlt =>
            apply (mem_append_iff (rangeList N) [N] x).mpr
            exact Or.inl ((ih x).mpr hlt)

theorem nodup_append {xs ys : List Nat} (hx : xs.Nodup) (hy : ys.Nodup)
    (hcross : ∀ x ∈ xs, ∀ y ∈ ys, x ≠ y) : (xs ++ ys).Nodup := by
  induction xs with
  | nil => exact hy
  | cons x xs ih =>
      apply List.Pairwise.cons
      · intro y hy
        have hc := (mem_append_iff xs ys y).mp hy
        cases hc with
        | inl hyxs =>
            have hne := nodup_not_mem hx
            intro hxy
            apply hne
            rw [hxy]
            exact hyxs
        | inr hys => exact hcross x (List.Mem.head _) y hys
      · apply ih (nodup_tail hx)
        intro x' hx' y hy
        exact hcross x' (List.Mem.tail _ hx') y hy

theorem rangeList_nodup (N : Nat) : (rangeList N).Nodup := by
  induction N with
  | zero => exact List.Pairwise.nil
  | succ N ih =>
      apply nodup_append ih
      · apply List.Pairwise.cons
        · intro x hx
          cases hx
        · exact List.Pairwise.nil
      · intro x hx y hy
        have hxlt : x < N := (rangeList_mem_iff N x).mp hx
        have hyN : y = N := (mem_singleton_iff y N).mp hy
        intro hxy
        rw [hxy] at hxlt
        rw [hyN] at hxlt
        exact (Nat.lt_irrefl N) hxlt

def memBool (x : Nat) : List Nat → Bool
  | [] => false
  | y :: ys => if y = x then true else memBool x ys

theorem memBool_iff (x : Nat) (xs : List Nat) : memBool x xs = true ↔ x ∈ xs := by
  induction xs with
  | nil =>
      constructor
      · intro h; cases h
      · intro h; cases h
  | cons y ys ih =>
      change (if y = x then true else memBool x ys) = true ↔ x ∈ y :: ys
      by_cases hy : y = x
      · rw [if_pos hy, hy]
        constructor
        · intro _
          exact (mem_cons_iff x x ys).mpr (Or.inl rfl)
        · intro _; rfl
      · rw [if_neg hy]
        constructor
        · intro h
          exact (mem_cons_iff x y ys).mpr (Or.inr (ih.mp h))
        · intro h
          have hc := (mem_cons_iff x y ys).mp h
          cases hc with
          | inl hxy => exact False.elim (hy hxy.symm)
          | inr hys => exact ih.mpr hys

def removeOne (x : Nat) : List Nat → List Nat
  | [] => []
  | y :: ys => if y = x then ys else y :: removeOne x ys

theorem mem_removeOne_iff_of_nodup (x z : Nat) (xs : List Nat) (hx : xs.Nodup) :
    z ∈ removeOne x xs ↔ z ∈ xs ∧ z ≠ x := by
  induction xs with
  | nil =>
      constructor
      · intro h; cases h
      · intro h; cases h.1
  | cons y ys ih =>
      have htail : ys.Nodup := nodup_tail hx
      change z ∈ (if y = x then ys else y :: removeOne x ys) ↔ z ∈ y :: ys ∧ z ≠ x
      by_cases hy : y = x
      · subst y
        rw [if_pos rfl]
        constructor
        · intro h
          have hzy : z ∈ ys := h
          have hzx : z ≠ x := by
            intro hzx
            subst z
            exact nodup_not_mem hx hzy
          exact ⟨List.Mem.tail _ hzy, hzx⟩
        · intro h
          cases h.1 with
          | head => exact False.elim (h.2 rfl)
          | tail _ hzy => exact hzy
      · rw [if_neg hy]
        constructor
        · intro h
          cases h with
          | head => exact ⟨List.Mem.head _, hy⟩
          | tail _ h =>
              have hi := (ih htail).mp h
              exact ⟨List.Mem.tail _ hi.1, hi.2⟩
        · intro h
          cases h.1 with
          | head => exact List.Mem.head _
          | tail _ hmem =>
              have hi := (ih htail).mpr ⟨hmem, h.2⟩
              exact List.Mem.tail _ hi

theorem nodup_removeOne (x : Nat) (xs : List Nat) (hx : xs.Nodup) :
    (removeOne x xs).Nodup := by
  induction xs with
  | nil => exact List.Pairwise.nil
  | cons y ys ih =>
      have htail : ys.Nodup := nodup_tail hx
      by_cases hy : y = x
      · subst y
        rw [removeOne, if_pos rfl]
        exact htail
      · rw [removeOne, if_neg hy]
        apply List.Pairwise.cons
        · intro z hz hEq
          have hzmem := (mem_removeOne_iff_of_nodup x z ys htail).mp hz
          apply nodup_not_mem hx
          rw [hEq]
          exact hzmem.1
        · exact ih htail

theorem nodup_filter (p : Nat → Bool) (xs : List Nat) (hx : xs.Nodup) :
    (listFilter p xs).Nodup := by
  induction xs with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
      cases hxp : p x with
      | true =>
          rw [listFilter, hxp]
          apply List.Pairwise.cons
          · intro y hy hxy
            have hy' := (listFilter_mem_iff p xs y).mp hy
            apply nodup_not_mem hx
            rw [hxy]
            exact hy'.1
          · exact ih (nodup_tail hx)
      | false =>
          rw [listFilter, hxp]
          exact ih (nodup_tail hx)

theorem perm_append_singleton_cons (x : Nat) (ys : List Nat) :
    List.Perm (ys ++ [x]) (x :: ys) := by
  induction ys with
  | nil => exact List.Perm.refl _
  | cons z zs ih =>
      change List.Perm (z :: (zs ++ [x])) (x :: z :: zs)
      exact (ih.cons z).trans ((List.Perm.swap z x zs).symm)

theorem perm_removeOne_append (x : Nat) (xs : List Nat) (h : x ∈ xs) :
    List.Perm (removeOne x xs ++ [x]) xs := by
  induction xs with
  | nil => cases h
  | cons y ys ih =>
      by_cases hy : y = x
      · subst y
        rw [removeOne, if_pos rfl]
        exact perm_append_singleton_cons x ys
      · have htail : x ∈ ys := by
          cases h with
          | head => exact False.elim (hy rfl)
          | tail _ h => exact h
        rw [removeOne, if_neg hy]
        change List.Perm (y :: (removeOne x ys ++ [x])) (y :: ys)
        exact (ih htail).cons y

theorem perm_of_nodup (xs ys : List Nat) (hx : xs.Nodup) (hy : ys.Nodup)
    (hm : ∀ x, x ∈ xs ↔ x ∈ ys) : List.Perm xs ys := by
  revert hx hy hm
  induction xs generalizing ys with
  | nil =>
      intro hx hy hm
      have hyNil : ys = [] := by
        cases ys with
        | nil => rfl
        | cons y ys =>
            have hxy : y ∈ ([] : List Nat) := (hm y).mpr (List.Mem.head _)
            cases hxy
      rw [hyNil]
  | cons x xs ih =>
      intro hx hy hm
      have hxmem : x ∈ ys := (hm x).mp (List.Mem.head _)
      have hxs : xs.Nodup := nodup_tail hx
      have herase : (removeOne x ys).Nodup := nodup_removeOne x ys hy
      have hmem' : ∀ z, z ∈ xs ↔ z ∈ removeOne x ys := by
        intro z
        constructor
        · intro hz
          have hzy : z ∈ ys := (hm z).mp (List.Mem.tail _ hz)
          have hzx : z ≠ x := by
            intro hzx
            subst z
            exact nodup_not_mem hx hz
          exact (mem_removeOne_iff_of_nodup x z ys hy).mpr ⟨hzy, hzx⟩
        · intro hz
          have hzmem := (mem_removeOne_iff_of_nodup x z ys hy).mp hz
          have hz' := (hm z).mpr hzmem.1
          cases (mem_cons_iff z x xs).mp hz' with
          | inl hzx => exact False.elim (hzmem.2 hzx)
          | inr hzs => exact hzs
      have ih' := ih (removeOne x ys) hxs (nodup_removeOne x ys hy) hmem'
      exact ((ih'.cons x).trans (perm_append_singleton_cons x (removeOne x ys)).symm).trans
        (perm_removeOne_append x ys hxmem)

theorem perm_length {xs ys : List Nat} (h : List.Perm xs ys) : xs.length = ys.length := by
  induction h with
  | nil => rfl
  | cons x h ih => rw [List.length_cons, List.length_cons, ih]
  | swap x y xs => rfl
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem listLength_eq_length {α : Type} (xs : List α) : listLength xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [listLength_cons, List.length_cons, ih, Nat.add_comm]

theorem length_le_of_nodup_bounded (N : Nat) (xs : List Nat) (hx : xs.Nodup)
    (hm : ∀ x ∈ xs, x < N) : xs.length ≤ N := by
  let ys := listFilter (fun x => memBool x xs) (rangeList N)
  have hysNodup : ys.Nodup := nodup_filter _ _ (rangeList_nodup N)
  have hmem : ∀ x, x ∈ xs ↔ x ∈ ys := by
    intro x
    constructor
    · intro hxs
      have hxN : x ∈ rangeList N := (rangeList_mem_iff N x).mpr (hm x hxs)
      apply (listFilter_mem_iff _ _ x).mpr
      exact ⟨hxN, (memBool_iff x xs).mpr hxs⟩
    · intro hys
      have h := (listFilter_mem_iff _ _ x).mp hys
      exact (memBool_iff x xs).mp h.2
  have hperm : List.Perm xs ys := perm_of_nodup xs ys hx hysNodup hmem
  have hlenEq : xs.length = ys.length := perm_length hperm
  have hfilterLen : listLength ys ≤ N := by
    have h := listFilter_length_le (fun x => memBool x xs) (rangeList N)
    rw [rangeList_length] at h
    exact h
  have hlengthEq : listLength ys = ys.length := listLength_eq_length ys
  calc
    xs.length = ys.length := hlenEq
    _ = listLength ys := hlengthEq.symm
    _ ≤ N := hfilterLen

theorem mem_map_iff {α β : Type} (f : α → β) (xs : List α) (y : β) :
    y ∈ xs.map f ↔ ∃ x, x ∈ xs ∧ f x = y := by
  induction xs generalizing y with
  | nil =>
      constructor
      · intro h; cases h
      · rintro ⟨x, hx, _⟩; cases hx
  | cons a xs ih =>
      constructor
      · intro h
        cases h with
        | head => exact ⟨a, List.Mem.head _, rfl⟩
        | tail _ h =>
            obtain ⟨x, hx, heq⟩ := (ih y).mp h
            exact ⟨x, List.Mem.tail _ hx, heq⟩
      · rintro ⟨x, hx, heq⟩
        cases hx with
        | head =>
            rw [← heq]
            exact List.Mem.head _
        | tail _ hx =>
            exact List.Mem.tail _ ((ih y).mpr ⟨x, hx, heq⟩)

theorem nodup_map_firstOne (basis : List BitVec) (hN : basis.Nodup)
    (hD : FirstOneDistinct basis) : (basis.map firstOne).Nodup := by
  induction basis with
  | nil => exact List.Pairwise.nil
  | cons b bs ih =>
      apply List.Pairwise.cons
      · intro c hc hEq
        obtain ⟨c', hc', hc'eq⟩ := (mem_map_iff firstOne bs c).mp hc
        have hfirst : firstOne b = firstOne c' := by
          rw [hc'eq]
          exact hEq
        have hvec : b = c' := hD b (List.Mem.head _) c' (List.Mem.tail _ hc') hfirst
        apply nodup_not_mem (x := b) (xs := bs) hN
        rw [hvec]
        exact hc'
      · apply ih (nodup_tail (x := b) (xs := bs) hN)
        intro b' hb' c' hc' hpos
        exact hD b' (List.Mem.tail _ hb') c' (List.Mem.tail _ hc') hpos

theorem listLength_map_core {α β : Type} (f : α → β) (xs : List α) :
    listLength (xs.map f) = listLength xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      change 1 + listLength (xs.map f) = 1 + listLength xs
      rw [ih]

theorem rankCorrect_dimension_bound (vectors : List BitVec) (fuel variables : Nat)
    (hwidth : ∀ v ∈ listFoldl (fun basis v => insertBasisCorrect basis v fuel) [] vectors,
      listLength v ≤ variables + 1)
    (hnonzero : ∀ v ∈ listFoldl (fun basis v => insertBasisCorrect basis v fuel) [] vectors,
      isZeroBitVec v = false) :
    rankCorrect vectors fuel ≤ variables + 1 := by
  let basis := listFoldl (fun basis v => insertBasisCorrect basis v fuel) [] vectors
  have hinv := rankCorrect_invariants vectors fuel
  have hmapNodup : (basis.map firstOne).Nodup :=
    nodup_map_firstOne basis hinv.2 hinv.1
  have hmapBound : ∀ p ∈ basis.map firstOne, p < variables + 1 := by
    intro p hp
    obtain ⟨v, hv, hpv⟩ := (mem_map_iff firstOne basis p).mp hp
    have hlt := firstOne_lt_length_of_isZero_false v (hnonzero v hv)
    have hlen := hwidth v hv
    rw [← hpv]
    exact Nat.lt_of_lt_of_le hlt hlen
  have hlen := length_le_of_nodup_bounded (variables + 1) (basis.map firstOne) hmapNodup hmapBound
  have hmapLen : listLength (basis.map firstOne) = listLength basis :=
    listLength_map_core firstOne basis
  have hlen' : listLength (basis.map firstOne) ≤ variables + 1 := by
    rw [listLength_eq_length]
    exact hlen
  change listLength basis ≤ variables + 1
  rw [← hmapLen]
  exact hlen'

end SFT.EchoContributions.SwitchRank
