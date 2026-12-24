import SFT.EchoContributions.SwitchRank
import SFT.EchoContributions.NatPrelude
import SFT.InformationScience.EncodingMaps

namespace SFT.EchoContributions.RankDimension
open SFT.EchoContributions.SwitchRank
open SFT.EchoContributions.NatPrelude (listLength listLength_cons listLength_nil nat_le_add_right listAppend listMap)

theorem listLength_bitXorVec_le_of_le (a b : BitVec) (N : Nat)
    (ha : listLength a ≤ N) (hb : listLength b ≤ N) :
    listLength (bitXorVec a b) ≤ N := by
  induction a generalizing b N with
  | nil =>
      exact hb
  | cons x xs ih =>
      cases b with
      | nil =>
          exact ha
      | cons y ys =>
          cases N with
          | zero =>
              rw [listLength_cons] at ha
              rw [Nat.add_comm 1 (listLength xs)] at ha
              exact (Nat.not_succ_le_zero _ ha).elim
          | succ N =>
              change 1 + listLength (bitXorVec xs ys) ≤ Nat.succ N
              rw [listLength_cons] at ha hb
              have ha' : listLength xs ≤ N := by
                rw [Nat.add_comm 1 (listLength xs)] at ha
                exact Nat.le_of_succ_le_succ ha
              have hb' : listLength ys ≤ N := by
                rw [Nat.add_comm 1 (listLength ys)] at hb
                exact Nat.le_of_succ_le_succ hb
              have hrec := ih ys N ha' hb'
              rw [Nat.add_comm 1 (listLength (bitXorVec xs ys))]
              exact Nat.add_le_add_right hrec 1

abbrev BasisGood (basis : List BitVec) (N : Nat) : Prop :=
  (∀ b ∈ basis, listLength b ≤ N) ∧ (∀ b ∈ basis, isZeroBitVec b = false)

theorem insertBasisCorrect_good (basis : List BitVec) (v : BitVec) (fuel N : Nat)
    (hgood : BasisGood basis N)
    (hvlen : listLength v ≤ N) (hvnz : isZeroBitVec v = false) :
    BasisGood (insertBasisCorrect basis v fuel) N := by
  induction fuel generalizing v with
  | zero => exact hgood
  | succ fuel ih =>
      unfold insertBasisCorrect
      cases hz : isZeroBitVec v with
      | true =>
          rw [hz] at hvnz
          cases hvnz
      | false =>
          change BasisGood (match findFirstOne basis (firstOne v) with
            | some b => insertBasisCorrect basis (bitXorVec v b) fuel
            | none => v :: basis) N
          cases hfind : findFirstOne basis (firstOne v) with
          | none =>
              dsimp only
              constructor
              · intro b hb
                cases hb with
                | head => exact hvlen
                | tail _ hb => exact hgood.1 b hb
              · intro b hb
                cases hb with
                | head => exact hvnz
                | tail _ hb => exact hgood.2 b hb
          | some b =>
              dsimp only
              have hbmem : b ∈ basis ∧ firstOne b = firstOne v :=
                findFirstOne_eq_some_imp basis (firstOne v) b hfind
              have hblen : listLength b ≤ N := hgood.1 b hbmem.1
              have hbnz : isZeroBitVec b = false := hgood.2 b hbmem.1
              have hxlen : listLength (bitXorVec v b) ≤ N :=
                listLength_bitXorVec_le_of_le v b N hvlen hblen
              cases hzx : isZeroBitVec (bitXorVec v b) with
              | true =>
                  rw [insertBasisCorrect_of_isZero basis (bitXorVec v b) fuel hzx]
                  exact hgood
              | false =>
                  exact ih (bitXorVec v b) hxlen hzx

theorem listFoldl_insertBasisCorrect_good (vectors : List BitVec) (fuel N : Nat)
    (basis : List BitVec) (hgood : BasisGood basis N)
    (hwidth : ∀ v ∈ vectors, listLength v ≤ N)
    (hnonzero : ∀ v ∈ vectors, isZeroBitVec v = false) :
    BasisGood (listFoldl (fun basis v => insertBasisCorrect basis v fuel) basis vectors) N := by
  induction vectors generalizing basis hgood with
  | nil => exact hgood
  | cons v vs ih =>
      have hvlen : listLength v ≤ N := hwidth v (List.Mem.head _)
      have hvnz : isZeroBitVec v = false := hnonzero v (List.Mem.head _)
      have hstep : BasisGood (insertBasisCorrect basis v fuel) N :=
        insertBasisCorrect_good basis v fuel N hgood hvlen hvnz
      have hwidth' : ∀ x ∈ vs, listLength x ≤ N := by
        intro x hx
        exact hwidth x (List.Mem.tail _ hx)
      have hnonzero' : ∀ x ∈ vs, isZeroBitVec x = false := by
        intro x hx
        exact hnonzero x (List.Mem.tail _ hx)
      dsimp only [listFoldl]
      exact ih (insertBasisCorrect basis v fuel) hstep hwidth' hnonzero'

theorem rankCorrect_dimension_bound_of_input (vectors : List BitVec) (fuel variables : Nat)
    (hwidth : ∀ v ∈ vectors, listLength v ≤ variables + 1)
    (hnonzero : ∀ v ∈ vectors, isZeroBitVec v = false) :
    rankCorrect vectors fuel ≤ variables + 1 := by
  have hempty : BasisGood [] (variables + 1) := by
    constructor
    · intro b hb
      cases hb
    · intro b hb
      cases hb
  have hgood := listFoldl_insertBasisCorrect_good vectors fuel (variables + 1) []
    hempty hwidth hnonzero
  exact rankCorrect_dimension_bound vectors fuel variables hgood.1 hgood.2

theorem insertBasisCorrect_good_of_width (basis : List BitVec) (v : BitVec) (fuel N : Nat)
    (hgood : BasisGood basis N) (hvlen : listLength v ≤ N) :
    BasisGood (insertBasisCorrect basis v fuel) N := by
  cases hz : isZeroBitVec v with
  | true =>
      rw [insertBasisCorrect_of_isZero basis v fuel hz]
      exact hgood
  | false =>
      exact insertBasisCorrect_good basis v fuel N hgood hvlen hz

theorem listFoldl_insertBasisCorrect_good_of_width (vectors : List BitVec) (fuel N : Nat)
    (basis : List BitVec) (hgood : BasisGood basis N)
    (hwidth : ∀ v ∈ vectors, listLength v ≤ N) :
    BasisGood (listFoldl (fun basis v => insertBasisCorrect basis v fuel) basis vectors) N := by
  induction vectors generalizing basis hgood with
  | nil => exact hgood
  | cons v vs ih =>
      have hvlen : listLength v ≤ N := hwidth v (List.Mem.head _)
      have hstep : BasisGood (insertBasisCorrect basis v fuel) N :=
        insertBasisCorrect_good_of_width basis v fuel N hgood hvlen
      have hwidth' : ∀ x ∈ vs, listLength x ≤ N := by
        intro x hx
        exact hwidth x (List.Mem.tail _ hx)
      dsimp only [listFoldl]
      exact ih (insertBasisCorrect basis v fuel) hstep hwidth'

theorem rankCorrect_dimension_bound_of_width (vectors : List BitVec) (fuel variables : Nat)
    (hwidth : ∀ v ∈ vectors, listLength v ≤ variables + 1) :
    rankCorrect vectors fuel ≤ variables + 1 := by
  have hempty : BasisGood [] (variables + 1) := by
    constructor
    · intro b hb
      cases hb
    · intro b hb
      cases hb
  have hgood := listFoldl_insertBasisCorrect_good_of_width vectors fuel (variables + 1) []
    hempty hwidth
  exact rankCorrect_dimension_bound vectors fuel variables hgood.1 hgood.2

theorem mem_listAppend_iff {α : Type} (xs ys : List α) (x : α) :
    x ∈ listAppend xs ys ↔ x ∈ xs ∨ x ∈ ys := by
  induction xs generalizing x with
  | nil =>
      dsimp only [listAppend]
      constructor
      · intro h
        exact Or.inr h
      · intro h
        cases h with
        | inl h => cases h
        | inr h => exact h
  | cons a xs ih =>
      dsimp only [listAppend]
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

theorem mem_listMap_iff {α β : Type} (f : α → β) (xs : List α) (y : β) :
    y ∈ listMap f xs ↔ ∃ x, x ∈ xs ∧ f x = y := by
  induction xs generalizing y with
  | nil =>
      dsimp only [listMap]
      constructor
      · intro h
        cases h
      · rintro ⟨x, hx, _⟩
        cases hx
  | cons a xs ih =>
      dsimp only [listMap]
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

theorem listLength_singleBit (n : Nat) : listLength (singleBit n) = n + 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
      change 1 + listLength (singleBit n) = (n + 1) + 1
      rw [ih, Nat.add_comm 1 (n + 1)]

theorem listLength_homogenizingBit (n : Nat) : listLength (homogenizingBit n) = n + 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
      change 1 + listLength (homogenizingBit n) = (n + 1) + 1
      rw [ih, Nat.add_comm 1 (n + 1)]

theorem operand_length_le (lit : Literal) (variables : Nat)
    (h : lit.1 < variables) : listLength (operand lit variables) ≤ variables + 1 := by
  cases lit with
  | mk i b =>
      cases b with
      | true =>
          change listLength (singleBit i) ≤ variables + 1
          rw [listLength_singleBit]
          exact Nat.add_le_add_right (Nat.le_of_lt h) 1
      | false =>
          change listLength (bitXorVec (singleBit i) (homogenizingBit variables)) ≤ variables + 1
          apply listLength_bitXorVec_le_of_le
          · rw [listLength_singleBit]
            exact Nat.add_le_add_right (Nat.le_of_lt h) 1
          · rw [listLength_homogenizingBit]
            exact Nat.le_refl _

theorem rowsForClause_width (clause : Clause) (variables : Nat) :
    (∀ lit ∈ clause, lit.1 < variables) →
    ∀ v ∈ rowsForClause clause variables, listLength v ≤ variables + 1 := by
  induction clause with
  | nil =>
      intro h v hv
      dsimp only [rowsForClause] at hv
      cases hv with
      | head => exact Nat.zero_le _
      | tail _ hv => cases hv
  | cons lit rest ih =>
      intro h v hv
      have hlit : lit.1 < variables := h lit (List.Mem.head _)
      have hrest : ∀ x ∈ rest, x.1 < variables := by
        intro x hx
        exact h x (List.Mem.tail _ hx)
      have hop : listLength (operand lit variables) ≤ variables + 1 :=
        operand_length_le lit variables hlit
      have hrows := ih hrest
      dsimp only [rowsForClause] at hv
      cases (mem_listAppend_iff _ _ v).mp hv with
      | inl hvmap =>
          obtain ⟨w, hw, hvw⟩ := (mem_listMap_iff _ _ v).mp hvmap
          have hwlen : listLength w ≤ variables + 1 := hrows w hw
          have hxlen := listLength_bitXorVec_le_of_le w (operand lit variables) (variables + 1) hwlen hop
          rw [← hvw]
          exact hxlen
      | inr hvrest =>
          exact hrows v hvrest

theorem choices_width (clauses : List Clause) (variables : Nat) :
    (∀ c ∈ clauses, ∀ lit ∈ c, lit.1 < variables) →
    ∀ rows ∈ choices clauses variables, ∀ v ∈ rows, listLength v ≤ variables + 1 := by
  induction clauses with
  | nil =>
      intro h rows hv
      dsimp only [choices, listMap] at hv
      cases hv
  | cons c cs ih =>
      intro h rows hv
      dsimp only [choices] at hv
      obtain ⟨c', hc', hrows⟩ := (mem_listMap_iff _ _ rows).mp hv
      cases hc' with
      | head =>
          rw [← hrows]
          exact rowsForClause_width c variables (h c (List.Mem.head _))
      | tail _ hc' =>
          have hcs : ∀ c' ∈ cs, ∀ lit ∈ c', lit.1 < variables := by
            intro c'' hc'' lit hlit
            exact h c'' (List.Mem.tail _ hc'') lit hlit
          have hmem : rows ∈ choices cs variables :=
            (mem_listMap_iff _ _ rows).mpr ⟨c', hc', hrows⟩
          exact ih hcs rows hmem

theorem listFlatMap_width {α : Type} (f : α → List BitVec) (xs : List α) (N : Nat) :
    (∀ x ∈ xs, ∀ v ∈ f x, listLength v ≤ N) →
    ∀ v ∈ listFlatMap f xs, listLength v ≤ N := by
  induction xs with
  | nil =>
      intro h v hv
      cases hv
  | cons x xs ih =>
      intro h v hv
      dsimp only [listFlatMap] at hv
      cases (mem_listAppend_iff _ _ v).mp hv with
      | inl hvf => exact h x (List.Mem.head _) v hvf
      | inr hvxs =>
          have hxs : ∀ y ∈ xs, ∀ w ∈ f y, listLength w ≤ N := by
            intro y hy w hw
            exact h y (List.Mem.tail _ hy) w hw
          exact ih hxs v hvxs

theorem cnf_vectors_width (clauses : List Clause) (variables : Nat)
    (h : ∀ c ∈ clauses, ∀ lit ∈ c, lit.1 < variables) :
    ∀ v ∈ listFlatMap (fun rows => rows) (choices clauses variables),
      listLength v ≤ variables + 1 := by
  apply listFlatMap_width (fun rows => rows) (choices clauses variables) (variables + 1)
  exact choices_width clauses variables h

theorem rankCorrect_cnf_dimension_bound (clauses : List Clause) (variables fuel : Nat)
    (h : ∀ c ∈ clauses, ∀ lit ∈ c, lit.1 < variables) :
    rankCorrect (listFlatMap (fun rows => rows) (choices clauses variables)) fuel ≤ variables + 1 := by
  apply rankCorrect_dimension_bound_of_width
  exact cnf_vectors_width clauses variables h

theorem lookupFirst_cons_of_ne (a : List (Nat × Bool)) (i j : Nat) (v : Bool) (h : i ≠ j) :
    SFT.InformationScience.EncodingMaps.lookupFirst ((i,v)::a) j =
    SFT.InformationScience.EncodingMaps.lookupFirst a j := by
  cases a with
  | nil =>
      change (if i = j then some v else none) = none
      rw [if_neg h]
  | cons p rest =>
      cases p with
      | mk x w =>
          change (if i = j then some v else
            (if x = j then some w else SFT.InformationScience.EncodingMaps.lookupFirst rest j)) =
            (if x = j then some w else SFT.InformationScience.EncodingMaps.lookupFirst rest j)
          by_cases hij : i = j
          · exact False.elim (h hij)
          · rw [if_neg hij]

end SFT.EchoContributions.RankDimension