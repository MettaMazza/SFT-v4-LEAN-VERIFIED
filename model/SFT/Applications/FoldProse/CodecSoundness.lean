import SFT.Applications.FoldProse.Soundness

/-!
# FoldProse Layer 12b: Universal Zero-Axiom Prefix-Free Bytecode Codec Round-Trip

Proves **universally** with **zero axioms** (`0 propext`, `0 Classical.choice`,
`0 Quot.sound`, `0 Lean.ofReduceBool`) that for EVERY well-formed `VMProgram` `p`
(arbitrary instruction nesting, arbitrary positive `Count`s, arbitrary reduced
`Part`s and `Ratio`s, arbitrary ASCII `Text` literals including escaped quotes,
backslashes, tabs, CR, and newlines, arbitrary `Record`/`Choice`/`If`/`While`/`Check`
blocks):

  `decodeLines (encodeLines p) = .ok p`

Together with `Soundness.compileProgram_sound` and `Bytecode.opcodeStreamUniqueParse`,
this closes the full formal compilation-serialization-execution loop without axioms.
-/

namespace SFT.Applications.FoldProse.CodecSoundness

open SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactOperations
open SFT.Foundation.FractionReduction
open SFT.Applications.FoldProse.Values
open SFT.Applications.FoldProse.Types
open SFT.Applications.FoldProse.Syntax
open SFT.Applications.FoldProse.Semantics
open SFT.Applications.FoldProse.Bytecode
open SFT.Applications.FoldProse.VM
open SFT.Applications.FoldProse.Compiler

/-! ### 1. Pure Constructive List & ByteArray Foundation (Zero Axioms) -/

private theorem appendNil {α : Type} (xs : List α) : xs ++ [] = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih => exact congrArg (List.cons x) ih

private theorem appendAssoc {α : Type} (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
  induction a with
  | nil => rfl
  | cons x rest ih => exact congrArg (List.cons x) ih

private theorem reverseAux_eq {α : Type} (xs acc : List α) :
    List.reverseAux xs acc = xs.reverse ++ acc := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x rest ih =>
    unfold List.reverse
    change List.reverseAux rest (x :: acc) = List.reverseAux rest [x] ++ acc
    rw [ih (x :: acc), ih [x], appendAssoc]
    rfl

private theorem reverse_cons {α : Type} (x : α) (xs : List α) :
    (x :: xs).reverse = xs.reverse ++ [x] := by
  unfold List.reverse
  change List.reverseAux xs [x] = xs.reverse ++ [x]
  exact reverseAux_eq xs [x]

private theorem reverse_append {α : Type} (xs ys : List α) :
    (xs ++ ys).reverse = ys.reverse ++ xs.reverse := by
  induction xs with
  | nil => exact (appendNil ys.reverse).symm
  | cons x rest ih =>
    change (x :: (rest ++ ys)).reverse = ys.reverse ++ (x :: rest).reverse
    rw [reverse_cons, reverse_cons, ih, appendAssoc]

private theorem reverse_reverse {α : Type} (xs : List α) : xs.reverse.reverse = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
    rw [reverse_cons, reverse_append, ih]
    rfl

private theorem lenAppend {α : Type} (xs ys : List α) :
    (xs ++ ys).length = xs.length + ys.length := by
  induction xs with
  | nil => exact (Nat.zero_add ys.length).symm
  | cons _ rest ih =>
    change (rest ++ ys).length + 1 = (rest.length + 1) + ys.length
    rw [ih, Nat.add_right_comm]

private theorem lenMap {α β : Type} (f : α → β) (xs : List α) :
    (xs.map f).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons _ rest ih => exact congrArg Nat.succ ih

private theorem flatMapAppend {α β : Type} (f : α → List β) (xs ys : List α) :
    (xs ++ ys).flatMap f = xs.flatMap f ++ ys.flatMap f := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
    change f x ++ (rest ++ ys).flatMap f = (f x ++ rest.flatMap f) ++ ys.flatMap f
    rw [ih, appendAssoc]

private theorem mapAppend {α β : Type} (f : α → β) (xs ys : List α) :
    (xs ++ ys).map f = xs.map f ++ ys.map f := by
  induction xs with
  | nil => rfl
  | cons x rest ih => exact congrArg (List.cons (f x)) ih

private theorem octetToNat (k : Nat) (hk : k < 256) : (UInt8.ofNat k).toNat = k := by
  change k % 256 = k
  cases k with
  | zero => rfl
  | succ k =>
    change (if 256 ≤ k + 1 then _ else k + 1) = k + 1
    exact ite_eq_right (Nat.not_le_of_gt hk)

private theorem reverse_singleton {α : Type} (x : α) : [x].reverse = [x] := rfl

private theorem singleton_append {α : Type} (x : α) (xs : List α) : [x] ++ xs = x :: xs := rfl

private theorem cons_append {α : Type} (x : α) (xs ys : List α) : (x :: xs) ++ ys = x :: (xs ++ ys) := rfl

private theorem nil_reverse_append {α : Type} (xs : List α) : [].reverse ++ xs = xs := rfl

private theorem listAppend_eq {α : Type} (a b : List α) : a.append b = a ++ b := rfl

private theorem cons_ne_nil {α : Type} (x : α) (xs : List α) : x :: xs ≠ [] := by
  intro h
  cases h

private theorem ite_true_eq {α : Sort u} (a b : α) : (if (true = true) then a else b) = a := rfl
private theorem ite_false_eq {α : Sort u} (a b : α) : (if (false = true) then a else b) = b := rfl

private theorem nat_beq_eq_false {a b : Nat} (h : a ≠ b) : (a == b) = false :=
  decide_eq_false h

private theorem nat_beq_eq_true {a b : Nat} (h : a = b) : (a == b) = true :=
  decide_eq_true h

private theorem nat_sub_self (n : Nat) : n - n = 0 := by
  induction n with
  | zero => rfl
  | succ k ih => rw [Nat.succ_sub_succ]; exact ih

private theorem nat_add_sub_cancel_left (a b : Nat) : a + b - a = b := by
  induction a with
  | zero => rw [Nat.zero_add]; rfl
  | succ k ih => rw [Nat.succ_add, Nat.succ_sub_succ]; exact ih

private theorem nat_le_sub_of_add_le_left {a b c : Nat} (h : a + b ≤ c) : b ≤ c - a := by
  induction a generalizing c with
  | zero => rw [Nat.zero_add] at h; exact h
  | succ k ih =>
    cases c with
    | zero => rw [Nat.succ_add] at h; exact False.elim (Nat.not_succ_le_zero _ h)
    | succ m =>
      rw [Nat.succ_add] at h
      rw [Nat.succ_sub_succ]
      exact ih (Nat.le_of_succ_le_succ h)

private theorem nat_lt_of_sub_succ {a b k : Nat} (h : a - b = k + 1) : b < a := by
  induction b generalizing a with
  | zero =>
    cases a with
    | zero => cases h
    | succ m => exact Nat.zero_lt_succ m
  | succ m ih =>
    cases a with
    | zero => rw [Nat.zero_sub] at h; cases h
    | succ n =>
      rw [Nat.succ_sub_succ] at h
      exact Nat.succ_lt_succ (ih h)

private theorem nat_sub_add_one (a b : Nat) : a - (b + 1) = a - b - 1 := rfl

private theorem nat_sub_lt_step {a b : Nat} (h : b < a) : a - b = (a - (b + 1)) + 1 := by
  induction b generalizing a with
  | zero =>
    cases a with
    | zero => exact False.elim (Nat.not_lt_zero 0 h)
    | succ n => rfl
  | succ m ih =>
    cases a with
    | zero => exact False.elim (Nat.not_lt_zero _ h)
    | succ n =>
      rw [Nat.succ_sub_succ, Nat.succ_sub_succ]
      exact ih (Nat.lt_of_succ_lt_succ h)

private theorem nat_ten_mul_gt {q : Nat} (hq : 0 < q) : q < 10 * q := by
  rw [Nat.mul_comm 10 q]
  change q < q * 9 + q
  rw [Nat.add_comm]
  exact Nat.lt_add_of_pos_right (Nat.mul_pos hq (by decide : 0 < 9))

private theorem charOfNat_eq (c : Char) (h : c.val.toNat ≤ 127) :
    Char.ofNat c.val.toNat = c := by
  have hv : c.val.toNat.isValidChar := Or.inl (Nat.lt_trans (Nat.lt_succ_of_le h) (by decide : 128 < 0xd800))
  unfold Char.ofNat
  rw [dite_eq_left hv]
  cases c with
  | mk cv hc =>
    cases cv with
    | ofBitVec bv =>
      cases bv with
      | ofFin f =>
        cases f with
        | mk n hn => rfl

private theorem bytesLoop (bs : List UInt8) (acc : ByteArray) :
    (List.toByteArray.loop bs acc).data.toList = acc.data.toList ++ bs := by
  have concatAppend (a : List UInt8) (x : UInt8) (xs : List UInt8) :
      a.concat x ++ xs = a ++ x :: xs := by
    induction a with
    | nil => rfl
    | cons y _ ih => exact congrArg (y :: ·) ih
  induction bs generalizing acc with
  | nil => exact (appendNil _).symm
  | cons x xs ih => exact (ih (acc.push x)).trans (concatAppend _ x xs)

private theorem ofList_toByteArray_list (cs : List Char) :
    (String.ofList cs).toByteArray.data.toList = cs.flatMap String.utf8EncodeChar :=
  bytesLoop _ ByteArray.empty

private theorem stringEqOfByteArray {a b : String} (h : a.toByteArray = b.toByteArray) : a = b := by
  cases a
  cases b
  cases h
  rfl

theorem strApp_ofList (a b : List Char) :
    strApp (String.ofList a) (String.ofList b) = String.ofList (a ++ b) := by
  have hba : (String.ofList a).toByteArray ++ (String.ofList b).toByteArray =
      (String.ofList (a ++ b)).toByteArray := by
    have hlist : ((String.ofList a).toByteArray ++ (String.ofList b).toByteArray).data.toList =
        (String.ofList (a ++ b)).toByteArray.data.toList := by
      change (String.ofList a).toByteArray.data.toList ++ (String.ofList b).toByteArray.data.toList = _
      rw [ofList_toByteArray_list a, ofList_toByteArray_list b, ofList_toByteArray_list (a ++ b), flatMapAppend]
    cases ha : (String.ofList a).toByteArray ++ (String.ofList b).toByteArray with
    | mk arrA =>
      cases arrA with
      | mk lsA =>
        cases hb : (String.ofList (a ++ b)).toByteArray with
        | mk arrB =>
          cases arrB with
          | mk lsB =>
            rw [ha, hb] at hlist
            change lsA = lsB at hlist
            cases hlist
            rfl
  exact stringEqOfByteArray hba

/-! ### 2. ASCII Character & Safe Identifier Predicates -/

abbrev IsAsciiChar (c : Char) : Prop := c.val.toNat ≤ 127

def AllAscii : List Char → Prop
  | [] => True
  | c :: cs => IsAsciiChar c ∧ AllAscii cs

def AllAsciiNoSpace : List Char → Prop
  | [] => True
  | c :: cs => IsAsciiChar c ∧ c.val.toNat ≠ 32 ∧ AllAsciiNoSpace cs

def IsAsciiText (s : String) : Prop :=
  ∃ cs : List Char, s = String.ofList cs ∧ AllAscii cs

def IsSafeWord (s : String) : Prop :=
  ∃ cs : List Char, s = String.ofList cs ∧ cs ≠ [] ∧ AllAsciiNoSpace cs

private theorem allAscii_of_noSpace {cs : List Char} (h : AllAsciiNoSpace cs) : AllAscii cs := by
  induction cs with
  | nil => trivial
  | cons c rest ih => exact ⟨h.1, ih h.2.2⟩

private theorem allAscii_append {a b : List Char} (ha : AllAscii a) (hb : AllAscii b) :
    AllAscii (a ++ b) := by
  induction a with
  | nil => exact hb
  | cons c rest ih => exact ⟨ha.1, ih ha.2⟩

private theorem utf8Encode_ascii (c : Char) (h : IsAsciiChar c) :
    String.utf8EncodeChar c = [UInt8.ofNat c.val.toNat] := by
  unfold String.utf8EncodeChar
  dsimp only
  rw [ite_eq_left h]

private theorem flatMap_ascii (cs : List Char) (h : AllAscii cs) :
    cs.flatMap String.utf8EncodeChar = cs.map (fun c => UInt8.ofNat c.val.toNat) := by
  induction cs with
  | nil => rfl
  | cons c rest ih =>
    change String.utf8EncodeChar c ++ rest.flatMap String.utf8EncodeChar =
           UInt8.ofNat c.val.toNat :: rest.map (fun x => UInt8.ofNat x.val.toNat)
    rw [utf8Encode_ascii c h.1, ih h.2]
    rfl

private theorem ascii_toByteArray_list (cs : List Char) (h : AllAscii cs) :
    (String.ofList cs).toByteArray.data.toList = cs.map (fun c => UInt8.ofNat c.val.toNat) := by
  rw [ofList_toByteArray_list cs, flatMap_ascii cs h]

private theorem byteArray_size_eq (ba : ByteArray) : ba.size = ba.data.toList.length := rfl

private theorem ascii_size (cs : List Char) (h : AllAscii cs) :
    (String.ofList cs).toByteArray.size = cs.length := by
  rw [byteArray_size_eq, ascii_toByteArray_list cs h, lenMap]

private theorem listGet_eq_map {α β : Type} (f : α → β) (xs : List α) (i : Nat)
    (hi : i < (xs.map f).length) (hi2 : i < xs.length) :
    (xs.map f).get ⟨i, hi⟩ = f (xs.get ⟨i, hi2⟩) := by
  induction xs generalizing i with
  | nil => exact False.elim (Nat.not_lt_zero i hi2)
  | cons x rest ih =>
    cases i with
    | zero => rfl
    | succ k => exact ih k (Nat.lt_of_succ_lt_succ hi) (Nat.lt_of_succ_lt_succ hi2)

private theorem byteArray_get_eq_listGet (ba : ByteArray) (i : Nat) (h : i < ba.size) :
    ba.get i h = ba.data.toList.get ⟨i, h⟩ := rfl

private theorem listGet_cast {α : Type} {xs ys : List α} (heq : xs = ys) (i : Nat)
    (hx : i < xs.length) (hy : i < ys.length) :
    xs.get ⟨i, hx⟩ = ys.get ⟨i, hy⟩ := by
  cases heq
  rfl

private theorem listGet_index_eq {α : Type} (xs : List α) {i j : Nat}
    (heq : i = j) (hi : i < xs.length) (hj : j < xs.length) :
    xs.get ⟨i, hi⟩ = xs.get ⟨j, hj⟩ := by
  cases heq
  rfl

private theorem listDrop_self {α : Type} (xs : List α) : xs.drop xs.length = [] := by
  induction xs with
  | nil => rfl
  | cons _ rest ih => exact ih

private theorem ascii_get (cs : List Char) (h : AllAscii cs) (i : Nat)
    (hi : i < (String.ofList cs).toByteArray.size) (hi2 : i < cs.length) :
    ((String.ofList cs).toByteArray.get i hi).toNat = (cs.get ⟨i, hi2⟩).val.toNat := by
  have hba := ascii_toByteArray_list cs h
  have h1 : (String.ofList cs).toByteArray.get i hi =
      (cs.map (fun c => UInt8.ofNat c.val.toNat)).get ⟨i, by rw [← hba]; exact hi⟩ := by
    rw [byteArray_get_eq_listGet]
    exact listGet_cast hba i hi (by rw [← hba]; exact hi)
  rw [h1, listGet_eq_map (fun c : Char => UInt8.ofNat c.val.toNat) cs i _ hi2]
  have hasc : ∀ (xs : List Char) (j : Nat) (hj : j < xs.length), AllAscii xs → IsAsciiChar (xs.get ⟨j, hj⟩) := by
    intro xs j hj ha
    induction xs generalizing j with
    | nil => exact False.elim (Nat.not_lt_zero j hj)
    | cons x rest ih =>
      cases j with
      | zero => exact ha.1
      | succ k => exact ih k (Nat.lt_of_succ_lt_succ hj) ha.2
  have hc := hasc cs i hi2 h
  exact octetToNat _ (Nat.lt_trans (Nat.lt_succ_of_le hc) (by decide : 128 < 256))

private theorem decode_ascii (cs : List Char) (h : AllAscii cs) (fuel : Nat) (hf : cs.length ≤ fuel) :
    SFT.Host.Text.decode fuel (cs.map (fun c => UInt8.ofNat c.val.toNat)) = cs := by
  induction cs generalizing fuel with
  | nil =>
    cases fuel <;> rfl
  | cons c rest ih =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hf)
    | succ k =>
      change (if (UInt8.ofNat c.val.toNat).toNat < 128 then
                Char.ofNat (UInt8.ofNat c.val.toNat).toNat ::
                  SFT.Host.Text.decode k (rest.map (fun x => UInt8.ofNat x.val.toNat))
              else _) = c :: rest
      have ho := octetToNat c.val.toNat (Nat.lt_trans (Nat.lt_succ_of_le h.1) (by decide : 128 < 256))
      have hlt : (UInt8.ofNat c.val.toNat).toNat < 128 := by
        rw [ho]
        exact Nat.lt_succ_of_le h.1
      rw [ite_eq_left hlt, ho, charOfNat_eq c h.1, ih h.2 k (Nat.le_of_succ_le_succ hf)]

private theorem chars_ofList_ascii (cs : List Char) (h : AllAscii cs) :
    SFT.Host.Text.chars (String.ofList cs) = cs := by
  unfold SFT.Host.Text.chars
  change SFT.Host.Text.decode (String.ofList cs).toByteArray.size (String.ofList cs).toByteArray.data.toList = cs
  rw [ascii_size cs h, ascii_toByteArray_list cs h]
  exact decode_ascii cs h cs.length (Nat.le_refl cs.length)

/-! ### 3. Universal Positive Decimal Count, Part, and Ratio Round-Trips -/

private def AllDigits : List Char → Prop
  | [] => True
  | c :: cs => (48 ≤ c.val.toNat ∧ c.val.toNat ≤ 57) ∧ AllDigits cs

private theorem allAscii_of_allDigits {cs : List Char} (h : AllDigits cs) : AllAscii cs := by
  induction cs with
  | nil => trivial
  | cons c rest ih => exact ⟨Nat.le_trans h.1.2 (by decide : 57 ≤ 127), ih h.2⟩

private theorem allNoSpace_of_allDigits {cs : List Char} (h : AllDigits cs) : AllAsciiNoSpace cs := by
  induction cs with
  | nil => trivial
  | cons c rest ih =>
    refine ⟨Nat.le_trans h.1.2 (by decide : 57 ≤ 127), ?_, ih h.2⟩
    intro heq
    have h48 := h.1.1
    rw [heq] at h48
    exact absurd h48 (by decide)

private def foldDigits : List Char → Nat → Nat
  | [], acc => acc
  | c :: cs, acc => foldDigits cs (acc * 10 + (c.val.toNat - 48))

private theorem digitChar_val (d : Nat) (hd : d < 10) :
    (Char.ofNat (48 + d)).val.toNat = 48 + d := by
  have hle : 48 + d < 58 := Nat.add_lt_add_left hd 48
  have hv : (48 + d).isValidChar := Or.inl (Nat.lt_trans hle (by decide : 58 < 0xd800))
  unfold Char.ofNat
  rw [dite_eq_left hv]
  rfl

private theorem natToDecimalAux_props (fuel n : Nat) (acc : List Char)
    (hpos : 0 < n) (hlt : n < fuel) (hacc : AllDigits acc) :
    AllDigits (natToDecimalAux fuel n acc) ∧
    natToDecimalAux fuel n acc ≠ [] ∧
    foldDigits (natToDecimalAux fuel n acc) 0 = foldDigits acc n := by
  induction fuel generalizing n acc with
  | zero => exact False.elim (Nat.not_lt_zero n hlt)
  | succ k ih =>
    unfold natToDecimalAux
    dsimp only
    have hmod : n % 10 < 10 := Nat.mod_lt n (by decide : 0 < 10)
    have hdval := digitChar_val (n % 10) hmod
    have hdok : 48 ≤ (Char.ofNat (48 + n % 10)).val.toNat ∧ (Char.ofNat (48 + n % 10)).val.toNat ≤ 57 := by
      rw [hdval]
      exact ⟨Nat.le_add_right 48 _, Nat.le_of_lt_succ (Nat.add_lt_add_left hmod 48)⟩
    cases hq : (n / 10 == 0) with
    | true =>
      rw [ite_true_eq]
      have hq0 : n / 10 = 0 := of_decide_eq_true hq
      have hrem : n % 10 = n := by
        have hdm := remainderQuotient n 10 (by decide : 0 < 10)
        rw [hq0, Nat.mul_zero, Nat.add_zero] at hdm
        exact hdm
      refine ⟨⟨hdok, hacc⟩, cons_ne_nil _ _, ?_⟩
      change foldDigits acc (0 * 10 + ((Char.ofNat (48 + n % 10)).val.toNat - 48)) = foldDigits acc n
      rw [hdval, Nat.zero_mul, Nat.zero_add, nat_add_sub_cancel_left, hrem]
    | false =>
      rw [ite_false_eq]
      have hqpos : 0 < n / 10 := by
        cases hq2 : n / 10 with
        | zero => rw [hq2] at hq; cases hq
        | succ m => exact Nat.zero_lt_succ m
      have hqlt : n / 10 < k := by
        have hlt1 : n / 10 < n := by
          have hrq := remainderQuotient n 10 (by decide : 0 < 10)
          have h10 : n / 10 < 10 * (n / 10) := nat_ten_mul_gt hqpos
          have hle : 10 * (n / 10) ≤ n := by
            have h := Nat.le_add_left (10 * (n / 10)) (n % 10)
            rw [hrq] at h
            exact h
          exact Nat.lt_of_lt_of_le h10 hle
        exact Nat.lt_of_lt_of_le hlt1 (Nat.le_of_lt_succ hlt)
      have hrec := ih (n / 10) (Char.ofNat (48 + n % 10) :: acc) hqpos hqlt ⟨hdok, hacc⟩
      refine ⟨hrec.1, hrec.2.1, ?_⟩
      rw [hrec.2.2]
      change foldDigits acc ((n / 10) * 10 + ((Char.ofNat (48 + n % 10)).val.toNat - 48)) = foldDigits acc n
      rw [hdval, nat_add_sub_cancel_left, Nat.mul_comm (n / 10) 10, Nat.add_comm, remainderQuotient n 10 (by decide : 0 < 10)]

private theorem parsePosCountTextAux_digits (ds : List Char) (hdig : AllDigits ds)
    (idx acc : Nat) (hle : idx ≤ ds.length) :
    parsePosCountTextAux (String.ofList ds).toByteArray (ds.length - idx) idx acc =
    .ok (foldDigits (ds.drop idx) acc) := by
  have hasc := allAscii_of_allDigits hdig
  have hsz := ascii_size ds hasc
  generalize hrem : ds.length - idx = rem
  induction rem generalizing idx acc with
  | zero =>
    have hge : ds.length ≤ idx := Nat.le_of_sub_eq_zero hrem
    have heq : idx = ds.length := Nat.le_antisymm hle hge
    cases heq
    rw [listDrop_self ds]
    rfl
  | succ r ih =>
    have hlt : idx < ds.length := nat_lt_of_sub_succ hrem
    have hltBa : idx < (String.ofList ds).toByteArray.size := by rw [hsz]; exact hlt
    change (if h : idx < (String.ofList ds).toByteArray.size then
              let b := ((String.ofList ds).toByteArray.get idx h).toNat
              if 48 ≤ b && b ≤ 57 then
                parsePosCountTextAux (String.ofList ds).toByteArray r (idx + 1) (acc * 10 + (b - 48))
              else Except.error "invalid digit in positive count"
            else Except.ok acc) = Except.ok (foldDigits (ds.drop idx) acc)
    rw [dite_eq_left hltBa, ascii_get ds hasc idx hltBa hlt]
    have hchDig : ∀ (xs : List Char) (j : Nat) (hj : j < xs.length), AllDigits xs →
        48 ≤ (xs.get ⟨j, hj⟩).val.toNat ∧ (xs.get ⟨j, hj⟩).val.toNat ≤ 57 := by
      intro xs j hj hd
      induction xs generalizing j with
      | nil => exact False.elim (Nat.not_lt_zero j hj)
      | cons x rest ihd =>
        cases j with
        | zero => exact hd.1
        | succ m => exact ihd m (Nat.lt_of_succ_lt_succ hj) hd.2
    have hcd := hchDig ds idx hlt hdig
    have hcond : (decide (48 ≤ (ds.get ⟨idx, hlt⟩).val.toNat) && decide ((ds.get ⟨idx, hlt⟩).val.toNat ≤ 57)) = true := by
      rw [decide_eq_true hcd.1, decide_eq_true hcd.2]
      rfl
    change (if (decide (48 ≤ (ds.get ⟨idx, hlt⟩).val.toNat) && decide ((ds.get ⟨idx, hlt⟩).val.toNat ≤ 57)) = true then
              parsePosCountTextAux (String.ofList ds).toByteArray r (idx + 1)
                (acc * 10 + ((ds.get ⟨idx, hlt⟩).val.toNat - 48))
            else _) = .ok (foldDigits (ds.drop idx) acc)
    rw [hcond]
    have hrem2 : ds.length - (idx + 1) = r := by
      rw [nat_sub_add_one, hrem]
      rfl
    have hdropCons : ∀ (xs : List Char) (j : Nat) (hj : j < xs.length),
        xs.drop j = xs.get ⟨j, hj⟩ :: xs.drop (j + 1) := by
      intro xs j hj
      induction xs generalizing j with
      | nil => exact False.elim (Nat.not_lt_zero j hj)
      | cons x rest ihd =>
        cases j with
        | zero => rfl
        | succ m => exact ihd m (Nat.lt_of_succ_lt_succ hj)
    rw [hdropCons ds idx hlt]
    exact ih (idx + 1) (acc * 10 + ((ds.get ⟨idx, hlt⟩).val.toNat - 48)) hlt hrem2

/-- **Universal Positive Decimal Codec Round-Trip**:
    For EVERY strictly positive `Count` `c`, parsing `natToText c.val` recovers `c` exactly. -/
theorem parsePosCountText_natToText (c : Count) :
    parsePosCountText (natToText c.val) = .ok c := by
  have hne : (c.val == 0) = false := by
    cases h : c.val with
    | zero => exact False.elim (Nat.lt_irrefl 0 (h ▸ c.pos))
    | succ _ => rfl
  unfold natToText parsePosCountText
  rw [hne, ite_false_eq]
  dsimp only
  have hprops := natToDecimalAux_props (c.val + 1) c.val [] c.pos (Nat.lt_succ_self c.val) trivial
  let ds := natToDecimalAux (c.val + 1) c.val []
  have hasc := allAscii_of_allDigits hprops.1
  have hsz : (String.ofList ds).toByteArray.size = ds.length := ascii_size ds hasc
  have hszNe : ((String.ofList ds).toByteArray.size == 0) = false := by
    rw [hsz]
    cases hd : ds with
    | nil => exact False.elim (hprops.2.1 hd)
    | cons _ _ => rfl
  rw [hszNe, ite_false_eq]
  rw [hsz]
  have haux := parsePosCountTextAux_digits ds hprops.1 0 0 (Nat.zero_le ds.length)
  rw [Nat.sub_zero] at haux
  rw [haux]
  dsimp only
  change (match mkCount? (foldDigits ds 0) with | none => _ | some c' => Except.ok c') = Except.ok c
  rw [hprops.2.2]
  change (match mkCount? c.val with | none => _ | some c' => Except.ok c') = Except.ok c
  rw [mkCount_pos_accepted c.val c.pos]

theorem natToText_isSafeWord (c : Count) : IsSafeWord (natToText c.val) := by
  have hne : (c.val == 0) = false := by
    cases h : c.val with
    | zero => exact False.elim (Nat.lt_irrefl 0 (h ▸ c.pos))
    | succ _ => rfl
  unfold natToText
  rw [hne, ite_false_eq]
  have hp := natToDecimalAux_props (c.val + 1) c.val [] c.pos (Nat.lt_succ_self c.val) trivial
  exact ⟨natToDecimalAux (c.val + 1) c.val [], rfl, hp.2.1, allNoSpace_of_allDigits hp.1⟩

theorem partFromCounts_exact (p : Part) :
    partFromCounts ⟨p.numerator, p.positive⟩ ⟨p.denominator, denominatorPositive p⟩ = .ok p := by
  unfold partFromCounts
  rw [dite_eq_left p.throughOne, normalizationStable p]

private theorem positiveFractionEquality {a b : PositiveFraction}
    (hn : a.numerator = b.numerator) (hd : a.denominator = b.denominator) : a = b := by
  cases a
  cases b
  cases hn
  cases hd
  rfl

theorem ratioFromCounts_exact (r : PositiveFraction) :
    ratioFromCounts ⟨r.numerator, r.positive⟩ ⟨r.denominator, Nat.pos_of_ne_zero r.denominatorNonzero⟩ = r := by
  unfold ratioFromCounts normalizePositive
  cases r with
  | mk n d hdn hred hpos =>
    have hnum : n / Nat.gcd n d = n := by
      have hg : Nat.gcd n d = 1 := hred
      rw [hg, divisionOne]
    have hden : d / Nat.gcd n d = d := by
      have hg : Nat.gcd n d = 1 := hred
      rw [hg, divisionOne]
    exact positiveFractionEquality hnum hden

/-! ### 4. Universal `splitSpaces` Theorem on Space-Delimited ASCII Words -/

private theorem extractBytesAux_spec (cs : List Char) (h : AllAscii cs)
    (len start : Nat) (acc : List UInt8) (hbnd : start + len ≤ cs.length) :
    extractBytesAux (String.ofList cs).toByteArray len start acc =
    acc.reverse ++ ((cs.drop start).take len).map (fun c => UInt8.ofNat c.val.toNat) := by
  have hsz := ascii_size cs h
  induction len generalizing start acc with
  | zero =>
    unfold extractBytesAux
    change acc.reverse = acc.reverse ++ []
    exact (appendNil acc.reverse).symm
  | succ k ih =>
    have hlt : start < cs.length := Nat.lt_of_lt_of_le (Nat.lt_add_of_pos_right (Nat.zero_lt_succ k)) hbnd
    have hltBa : start < (String.ofList cs).toByteArray.size := by rw [hsz]; exact hlt
    unfold extractBytesAux
    rw [dite_eq_left hltBa]
    have hbnd2 : (start + 1) + k ≤ cs.length := by
      rw [Nat.add_right_comm]
      exact hbnd
    rw [ih (start + 1) ((String.ofList cs).toByteArray.get start hltBa :: acc) hbnd2]
    rw [reverse_cons, appendAssoc]
    have hget : (String.ofList cs).toByteArray.get start hltBa = UInt8.ofNat (cs.get ⟨start, hlt⟩).val.toNat := by
      have hba := ascii_toByteArray_list cs h
      rw [byteArray_get_eq_listGet]
      have h1 := listGet_cast hba start hltBa (by rw [← hba]; exact hltBa)
      rw [h1]
      exact listGet_eq_map (fun c : Char => UInt8.ofNat c.val.toNat) cs start _ hlt
    have hdrop : (cs.drop start).take (k + 1) = cs.get ⟨start, hlt⟩ :: (cs.drop (start + 1)).take k := by
      have hd : ∀ (xs : List Char) (j : Nat) (hj : j < xs.length),
          xs.drop j = xs.get ⟨j, hj⟩ :: xs.drop (j + 1) := by
        intro xs j hj
        induction xs generalizing j with
        | nil => exact False.elim (Nat.not_lt_zero j hj)
        | cons x rest ihd =>
          cases j with
          | zero => rfl
          | succ m => exact ihd m (Nat.lt_of_succ_lt_succ hj)
      rw [hd cs start hlt]
      rfl
    rw [hdrop, hget]
    rfl

private theorem allAscii_drop {cs : List Char} (n : Nat) (h : AllAscii cs) : AllAscii (cs.drop n) := by
  induction n generalizing cs with
  | zero => exact h
  | succ k ih =>
    cases cs with
    | nil => trivial
    | cons _ rest => exact ih h.2

private theorem allAscii_take {cs : List Char} (n : Nat) (h : AllAscii cs) : AllAscii (cs.take n) := by
  induction n generalizing cs with
  | zero => trivial
  | succ k ih =>
    cases cs with
    | nil => trivial
    | cons _ rest => exact ⟨h.1, ih h.2⟩

private theorem lenDrop {α : Type} (n : Nat) (xs : List α) : (xs.drop n).length = xs.length - n := by
  induction n generalizing xs with
  | zero => rfl
  | succ k ih =>
    cases xs with
    | nil => exact (Nat.zero_sub (k + 1)).symm
    | cons _ rest =>
      change (rest.drop k).length = (rest.length + 1) - (k + 1)
      rw [ih, Nat.succ_sub_succ]

private theorem lenTake {α : Type} (n : Nat) (xs : List α) (h : n ≤ xs.length) : (xs.take n).length = n := by
  induction n generalizing xs with
  | zero => rfl
  | succ k ih =>
    cases xs with
    | nil => exact False.elim (Nat.not_succ_le_zero k h)
    | cons _ rest => exact congrArg Nat.succ (ih rest (Nat.le_of_succ_le_succ h))

private theorem decode_extract_slice (cs : List Char) (h : AllAscii cs) (start len : Nat)
    (hbnd : start + len ≤ cs.length) :
    String.ofList (SFT.Host.Text.decode len (extractBytesAux (String.ofList cs).toByteArray len start [])) =
    String.ofList ((cs.drop start).take len) := by
  rw [extractBytesAux_spec cs h len start [] hbnd]
  have hsub := allAscii_take len (allAscii_drop start h)
  have hle : ((cs.drop start).take len).length ≤ len := by
    have hd : len ≤ (cs.drop start).length := by
      rw [lenDrop]
      exact nat_le_sub_of_add_le_left hbnd
    rw [lenTake len (cs.drop start) hd]
    exact Nat.le_refl len
  change String.ofList (SFT.Host.Text.decode len (((cs.drop start).take len).map (fun c => UInt8.ofNat c.val.toNat))) = _
  rw [decode_ascii _ hsub len hle]

private theorem drop_append_left {α : Type} (a b : List α) : (a ++ b).drop a.length = b := by
  induction a with
  | nil => rfl
  | cons _ rest ih => exact ih

private theorem take_append_left {α : Type} (a b : List α) : (a ++ b).take a.length = a := by
  induction a with
  | nil => rfl
  | cons x rest ih => exact congrArg (List.cons x) ih

private theorem splitSpacesAux_zero (ba : ByteArray) (start cur : Nat) (acc : List String) :
    splitSpacesAux ba 0 start cur acc =
      (if cur - start == 0 then acc.reverse
       else (String.ofList (SFT.Host.Text.decode (cur - start) (extractBytesAux ba (cur - start) start [])) :: acc).reverse) := rfl

private theorem splitSpacesAux_succ (ba : ByteArray) (rem start cur : Nat) (acc : List String) :
    splitSpacesAux ba (rem + 1) start cur acc =
      (if h : cur < ba.size then
        if (ba.get cur h).toNat == 32 then
          if cur - start == 0 then splitSpacesAux ba rem (cur + 1) (cur + 1) acc
          else splitSpacesAux ba rem (cur + 1) (cur + 1)
                 (String.ofList (SFT.Host.Text.decode (cur - start) (extractBytesAux ba (cur - start) start [])) :: acc)
        else splitSpacesAux ba rem start (cur + 1) acc
      else
        if cur - start == 0 then acc.reverse
        else (String.ofList (SFT.Host.Text.decode (cur - start) (extractBytesAux ba (cur - start) start [])) :: acc).reverse) := rfl

private theorem splitSpacesAux_scan_word (pref word suf : List Char)
    (hp : AllAscii pref) (hw : AllAsciiNoSpace word) (hs : AllAscii suf)
    (step : Nat) (hle : step ≤ word.length) (acc : List String) :
    let full := pref ++ word ++ suf
    splitSpacesAux (String.ofList full).toByteArray (full.length - (pref.length + step))
      pref.length (pref.length + step) acc =
    splitSpacesAux (String.ofList full).toByteArray (full.length - (pref.length + word.length))
      pref.length (pref.length + word.length) acc := by
  intro full
  have hfull : AllAscii full := allAscii_append (allAscii_append hp (allAscii_of_noSpace hw)) hs
  have hsz := ascii_size full hfull
  have hflen : full.length = pref.length + word.length + suf.length := by
    change ((pref ++ word) ++ suf).length = _
    rw [lenAppend, lenAppend]
  generalize hdiff : word.length - step = d
  induction d generalizing step with
  | zero =>
    have heq : step = word.length := Nat.le_antisymm hle (Nat.le_of_sub_eq_zero hdiff)
    cases heq
    rfl
  | succ k ih =>
    have hltW : step < word.length := nat_lt_of_sub_succ hdiff
    have hcurLt : pref.length + step < full.length := by
      rw [hflen]
      have h1 : pref.length + step < pref.length + word.length := Nat.add_lt_add_left hltW pref.length
      exact Nat.lt_of_lt_of_le h1 (Nat.le_add_right _ _)
    have hremEq : full.length - (pref.length + step) = (full.length - (pref.length + (step + 1))) + 1 := by
      rw [← Nat.add_assoc]
      exact nat_sub_lt_step hcurLt
    rw [hremEq]
    have hltBa : pref.length + step < (String.ofList full).toByteArray.size := by rw [hsz]; exact hcurLt
    have hunf : splitSpacesAux (String.ofList full).toByteArray (full.length - (pref.length + (step + 1)) + 1)
          pref.length (pref.length + step) acc =
        if h : pref.length + step < (String.ofList full).toByteArray.size then
          if ((String.ofList full).toByteArray.get (pref.length + step) h).toNat == 32 then
            let len := pref.length + step - pref.length
            if len == 0 then
              splitSpacesAux (String.ofList full).toByteArray (full.length - (pref.length + (step + 1)))
                (pref.length + step + 1) (pref.length + step + 1) acc
            else
              let tok := String.ofList (SFT.Host.Text.decode len (extractBytesAux (String.ofList full).toByteArray len pref.length []))
              splitSpacesAux (String.ofList full).toByteArray (full.length - (pref.length + (step + 1)))
                (pref.length + step + 1) (pref.length + step + 1) (tok :: acc)
          else
            splitSpacesAux (String.ofList full).toByteArray (full.length - (pref.length + (step + 1)))
              pref.length (pref.length + step + 1) acc
        else
          let len := pref.length + step - pref.length
          if len == 0 then acc.reverse
          else
            let tok := String.ofList (SFT.Host.Text.decode len (extractBytesAux (String.ofList full).toByteArray len pref.length []))
            (tok :: acc).reverse := rfl
    rw [hunf, dite_eq_left hltBa, ascii_get full hfull (pref.length + step) hltBa hcurLt]
    have hcharEq : full.get ⟨pref.length + step, hcurLt⟩ = word.get ⟨step, hltW⟩ := by
      have hgetApp : ∀ (u v : List Char) (j : Nat) (hj1 : u.length + j < (u ++ v).length) (hj2 : j < v.length),
          (u ++ v).get ⟨u.length + j, hj1⟩ = v.get ⟨j, hj2⟩ := by
        intro u v j hj1 hj2
        induction u with
        | nil =>
          exact listGet_index_eq v (Nat.zero_add j) hj1 hj2
        | cons _ urst ihu =>
          have hsucc : (urst.length + 1) + j = (urst.length + j) + 1 := Nat.add_right_comm urst.length 1 j
          have hj' : urst.length + j < (urst ++ v).length := by
            rw [lenAppend]
            exact Nat.add_lt_add_left hj2 urst.length
          have h1 : (List.cons _ urst ++ v).get ⟨(urst.length + 1) + j, hj1⟩ =
              (List.cons _ urst ++ v).get ⟨(urst.length + j) + 1, by rw [← hsucc]; exact hj1⟩ :=
            listGet_index_eq (List.cons _ urst ++ v) hsucc hj1 (by rw [← hsucc]; exact hj1)
          exact h1.trans (ihu hj')
      have hgetLeft : ∀ (u v : List Char) (j : Nat) (hj1 : j < (u ++ v).length) (hj2 : j < u.length),
          (u ++ v).get ⟨j, hj1⟩ = u.get ⟨j, hj2⟩ := by
        intro u v j hj1 hj2
        induction u generalizing j with
        | nil => exact False.elim (Nat.not_lt_zero j hj2)
        | cons _ urst ihu =>
          cases j with
          | zero => rfl
          | succ m => exact ihu m (Nat.lt_of_succ_lt_succ hj1) (Nat.lt_of_succ_lt_succ hj2)
      have hpw : pref.length + step < (pref ++ word).length := by
        rw [lenAppend]
        exact Nat.add_lt_add_left hltW pref.length
      exact (hgetLeft (pref ++ word) suf (pref.length + step) hcurLt hpw).trans
            (hgetApp pref word step hpw hltW)
    rw [hcharEq]
    have hne32 : (word.get ⟨step, hltW⟩).val.toNat ≠ 32 := by
      have hfn : ∀ (xs : List Char) (j : Nat) (hj : j < xs.length), AllAsciiNoSpace xs → (xs.get ⟨j, hj⟩).val.toNat ≠ 32 := by
        intro xs j hj hns
        induction xs generalizing j with
        | nil => exact False.elim (Nat.not_lt_zero j hj)
        | cons _ rest ihn =>
          cases j with
          | zero => exact hns.2.1
          | succ m => exact ihn m (Nat.lt_of_succ_lt_succ hj) hns.2.2
      exact hfn word step hltW hw
    have hbeq : ((word.get ⟨step, hltW⟩).val.toNat == 32) = false := decide_eq_false hne32
    change (if ((word.get ⟨step, hltW⟩).val.toNat == 32) = true then _ else _) = _
    rw [hbeq, ite_false_eq]
    have hdiff2 : word.length - (step + 1) = k := by
      rw [nat_sub_add_one, hdiff]
      rfl
    have hstepEq : pref.length + step + 1 = pref.length + (step + 1) := Nat.add_assoc _ _ _
    rw [hstepEq]
    exact ih (step + 1) hltW hdiff2

private def joinSpaceChars : List (List Char) → List Char
  | [] => []
  | w :: ws =>
    match ws with
    | [] => w
    | _ :: _ => w ++ (' ' :: joinSpaceChars ws)

private def AllSafeCharWords : List (List Char) → Prop
  | [] => True
  | w :: ws => w ≠ [] ∧ AllAsciiNoSpace w ∧ AllSafeCharWords ws

private theorem allAscii_joinSpaceChars {ws : List (List Char)} (h : AllSafeCharWords ws) :
    AllAscii (joinSpaceChars ws) := by
  induction ws with
  | nil => trivial
  | cons w rest ih =>
    unfold joinSpaceChars
    cases rest with
    | nil => exact allAscii_of_noSpace h.2.1
    | cons w2 rest2 =>
      exact allAscii_append (allAscii_of_noSpace h.2.1) ⟨by decide, ih h.2.2⟩

private theorem splitSpacesAux_joinWords (pref : List Char) (ws : List (List Char))
    (hp : AllAscii pref) (hws : AllSafeCharWords ws) (hne : ws ≠ []) (acc : List String) :
    let full := pref ++ joinSpaceChars ws
    splitSpacesAux (String.ofList full).toByteArray (full.length - pref.length)
      pref.length pref.length acc =
    acc.reverse ++ ws.map String.ofList := by
  induction ws generalizing pref acc with
  | nil => exact False.elim (hne rfl)
  | cons w rest ih =>
    cases rest with
    | nil =>
      intro full
      have hfullEq : full = pref ++ w ++ [] := by
        change pref ++ w = (pref ++ w) ++ []
        exact (appendNil _).symm
      have hscan := splitSpacesAux_scan_word pref w [] hp hws.2.1 trivial 0 (Nat.zero_le w.length) acc
      rw [Nat.add_zero] at hscan
      have hfullEq2 : pref ++ w ++ [] = full := hfullEq.symm
      rw [hfullEq2] at hscan
      rw [hscan]
      have hflen : full.length = pref.length + w.length := by
        change (pref ++ w).length = _
        exact lenAppend pref w
      have hzero : full.length - (pref.length + w.length) = 0 := by rw [hflen, nat_sub_self]
      rw [hzero, splitSpacesAux_zero]
      have hwlen : pref.length + w.length - pref.length = w.length := nat_add_sub_cancel_left pref.length w.length
      rw [hwlen]
      have hwNe : (w.length == 0) = false := by
        cases hwc : w with
        | nil => exact False.elim (hws.1 hwc)
        | cons _ _ => rfl
      rw [hwNe, ite_false_eq]
      have hfullAsc : AllAscii full := allAscii_append hp (allAscii_of_noSpace hws.2.1)
      have hbnd : pref.length + w.length ≤ full.length := by rw [hflen]; exact Nat.le_refl _
      rw [decode_extract_slice full hfullAsc pref.length w.length hbnd]
      change ((String.ofList (((pref ++ w).drop pref.length).take w.length)) :: acc).reverse =
             acc.reverse ++ [String.ofList w]
      rw [drop_append_left, show w.take w.length = w from by
        have ht := take_append_left w []
        rw [appendNil] at ht
        exact ht]
      rw [reverse_cons]
    | cons w2 rest2 =>
      intro full
      let tailChars := joinSpaceChars (w2 :: rest2)
      have htailAsc : AllAscii tailChars := allAscii_joinSpaceChars hws.2.2
      have hfullEq : full = pref ++ w ++ (' ' :: tailChars) := by
        change pref ++ (w ++ (' ' :: tailChars)) = (pref ++ w) ++ (' ' :: tailChars)
        exact (appendAssoc pref w (' ' :: tailChars)).symm
      have hscan := splitSpacesAux_scan_word pref w (' ' :: tailChars) hp hws.2.1 ⟨by decide, htailAsc⟩ 0 (Nat.zero_le w.length) acc
      rw [Nat.add_zero, ← hfullEq] at hscan
      rw [hscan]
      have hflen : full.length = pref.length + w.length + (tailChars.length + 1) := by
        rw [hfullEq, lenAppend, lenAppend]
        rfl
      have hpos : full.length - (pref.length + w.length) = tailChars.length + 1 := by
        rw [hflen, nat_add_sub_cancel_left]
      rw [hpos, splitSpacesAux_succ]
      have hfullAsc : AllAscii full := by
        rw [hfullEq]
        exact allAscii_append (allAscii_append hp (allAscii_of_noSpace hws.2.1)) ⟨by decide, htailAsc⟩
      have hsz := ascii_size full hfullAsc
      have hlt : pref.length + w.length < full.length := by
        rw [hflen]
        exact Nat.lt_add_of_pos_right (Nat.zero_lt_succ _)
      have hltBa : pref.length + w.length < (String.ofList full).toByteArray.size := by rw [hsz]; exact hlt
      rw [dite_eq_left hltBa, ascii_get full hfullAsc (pref.length + w.length) hltBa hlt]
      have hsp : full.get ⟨pref.length + w.length, hlt⟩ = ' ' := by
        have hlenPW : (pref ++ w).length = pref.length + w.length := lenAppend pref w
        have hgetAt : ∀ (u v : List Char) (c : Char) (hj : u.length < (u ++ c :: v).length),
            (u ++ c :: v).get ⟨u.length, hj⟩ = c := by
          intro u v c hj
          induction u with
          | nil => rfl
          | cons _ urst ihu => exact ihu (Nat.lt_of_succ_lt_succ hj)
        have hlt2 : pref.length + w.length < (pref ++ w ++ ' ' :: tailChars).length := by rw [← hfullEq]; exact hlt
        have hlt3 : (pref ++ w).length < (pref ++ w ++ ' ' :: tailChars).length := by rw [hlenPW]; exact hlt2
        have h1 := listGet_cast hfullEq (pref.length + w.length) hlt hlt2
        have h2 := listGet_index_eq (pref ++ w ++ ' ' :: tailChars) hlenPW.symm hlt2 hlt3
        exact (h1.trans h2).trans (hgetAt (pref ++ w) tailChars ' ' hlt3)
      rw [hsp]
      change (if true = true then _ else _) = _
      rw [ite_true_eq]
      have hwlen : pref.length + w.length - pref.length = w.length := nat_add_sub_cancel_left pref.length w.length
      rw [hwlen]
      have hwNe : (w.length == 0) = false := by
        cases hwc : w with
        | nil => exact False.elim (hws.1 hwc)
        | cons _ _ => rfl
      rw [hwNe, ite_false_eq]
      have hbnd : pref.length + w.length ≤ full.length := Nat.le_of_lt hlt
      rw [decode_extract_slice full hfullAsc pref.length w.length hbnd]
      have hslice : ((full.drop pref.length).take w.length) = w := by
        change (((pref ++ (w ++ (' ' :: tailChars))).drop pref.length).take w.length) = w
        rw [drop_append_left, take_append_left]
      rw [hslice]
      let pref2 := pref ++ w ++ [' ']
      have hpref2Asc : AllAscii pref2 :=
        allAscii_append (allAscii_append hp (allAscii_of_noSpace hws.2.1)) ⟨by decide, trivial⟩
      have hfull2 : pref2 ++ tailChars = full := by
        rw [hfullEq]
        change ((pref ++ w) ++ [' ']) ++ tailChars = (pref ++ w) ++ (' ' :: tailChars)
        rw [appendAssoc]
        rfl
      have hpref2Len : pref2.length = pref.length + w.length + 1 := by
        change ((pref ++ w) ++ [' ']).length = _
        rw [lenAppend, lenAppend]
        rfl
      have hrem2 : (pref2 ++ tailChars).length - pref2.length = tailChars.length := by
        rw [lenAppend, nat_add_sub_cancel_left]
      have hrec := ih pref2 hpref2Asc hws.2.2 (cons_ne_nil _ _) (String.ofList w :: acc)
      dsimp only at hrec
      rw [hfull2, hpref2Len, hflen] at hrec
      have hstep : tailChars.length = (pref.length + w.length + (tailChars.length + 1)) - (pref.length + w.length + 1) := by
        have h1 : pref.length + w.length + (tailChars.length + 1) = (pref.length + w.length + 1) + tailChars.length := by
          rw [Nat.add_comm tailChars.length 1, ← Nat.add_assoc]
        rw [h1, nat_add_sub_cancel_left]
      rw [← hstep] at hrec
      change splitSpacesAux (String.ofList full).toByteArray tailChars.length
        (pref.length + w.length + 1) (pref.length + w.length + 1) (String.ofList w :: acc) = _
      rw [hrec, reverse_cons, appendAssoc]
      rfl

theorem splitSpaces_join (ws : List (List Char)) (hws : AllSafeCharWords ws) (hne : ws ≠ []) :
    splitSpaces (String.ofList (joinSpaceChars ws)) = ws.map String.ofList := by
  change splitSpacesAux (String.ofList (joinSpaceChars ws)).toByteArray
    (String.ofList (joinSpaceChars ws)).toByteArray.size 0 0 [] = _
  have hasc := allAscii_joinSpaceChars hws
  have hsz := ascii_size (joinSpaceChars ws) hasc
  rw [hsz]
  have h := splitSpacesAux_joinWords [] ws trivial hws hne []
  change splitSpacesAux (String.ofList (joinSpaceChars ws)).toByteArray ((joinSpaceChars ws).length - 0) 0 0 [] =
         ws.map String.ofList at h
  rw [Nat.sub_zero] at h
  exact h

private theorem splitSpaces_two (a b : String) (ha : IsSafeWord a) (hb : IsSafeWord b) :
    splitSpaces (strApp a (strApp " " b)) = [a, b] := by
  obtain ⟨ca, rfl, hneA, hnsA⟩ := ha
  obtain ⟨cb, rfl, hneB, hnsB⟩ := hb
  have hsp : strApp (String.ofList ca) (strApp " " (String.ofList cb)) =
      String.ofList (joinSpaceChars [ca, cb]) := by
    change strApp (String.ofList ca) (strApp (String.ofList [' ']) (String.ofList cb)) = _
    rw [strApp_ofList, strApp_ofList]
    rfl
  rw [hsp]
  exact splitSpaces_join [ca, cb] ⟨hneA, hnsA, hneB, hnsB, trivial⟩ (cons_ne_nil _ _)

private theorem splitSpaces_three (a b c : String) (ha : IsSafeWord a) (hb : IsSafeWord b) (hc : IsSafeWord c) :
    splitSpaces (strApp a (strApp " " (strApp b (strApp " " c)))) = [a, b, c] := by
  obtain ⟨ca, rfl, hneA, hnsA⟩ := ha
  obtain ⟨cb, rfl, hneB, hnsB⟩ := hb
  obtain ⟨cc, rfl, hneC, hnsC⟩ := hc
  have hsp : strApp (String.ofList ca) (strApp " " (strApp (String.ofList cb) (strApp " " (String.ofList cc)))) =
      String.ofList (joinSpaceChars [ca, cb, cc]) := by
    change strApp (String.ofList ca) (strApp (String.ofList [' '])
           (strApp (String.ofList cb) (strApp (String.ofList [' ']) (String.ofList cc)))) = _
    rw [strApp_ofList, strApp_ofList, strApp_ofList, strApp_ofList]
    rfl
  rw [hsp]
  exact splitSpaces_join [ca, cb, cc] ⟨hneA, hnsA, hneB, hnsB, hneC, hnsC, trivial⟩ (cons_ne_nil _ _)

private theorem splitSpaces_four (a b c d : String)
    (ha : IsSafeWord a) (hb : IsSafeWord b) (hc : IsSafeWord c) (hd : IsSafeWord d) :
    splitSpaces (strApp a (strApp " " (strApp b (strApp " " (strApp c (strApp " " d)))))) = [a, b, c, d] := by
  obtain ⟨ca, rfl, hneA, hnsA⟩ := ha
  obtain ⟨cb, rfl, hneB, hnsB⟩ := hb
  obtain ⟨cc, rfl, hneC, hnsC⟩ := hc
  obtain ⟨cd, rfl, hneD, hnsD⟩ := hd
  have hsp : strApp (String.ofList ca) (strApp " " (strApp (String.ofList cb) (strApp " "
      (strApp (String.ofList cc) (strApp " " (String.ofList cd)))))) =
      String.ofList (joinSpaceChars [ca, cb, cc, cd]) := by
    change strApp (String.ofList ca) (strApp (String.ofList [' '])
           (strApp (String.ofList cb) (strApp (String.ofList [' '])
           (strApp (String.ofList cc) (strApp (String.ofList [' ']) (String.ofList cd)))))) = _
    rw [strApp_ofList, strApp_ofList, strApp_ofList, strApp_ofList, strApp_ofList, strApp_ofList]
    rfl
  rw [hsp]
  exact splitSpaces_join [ca, cb, cc, cd]
    ⟨hneA, hnsA, hneB, hnsB, hneC, hnsC, hneD, hnsD, trivial⟩ (cons_ne_nil _ _)

private theorem splitSpaces_five (a b c d e : String)
    (ha : IsSafeWord a) (hb : IsSafeWord b) (hc : IsSafeWord c) (hd : IsSafeWord d) (he : IsSafeWord e) :
    splitSpaces (strApp a (strApp " " (strApp b (strApp " " (strApp c (strApp " " (strApp d (strApp " " e)))))))) = [a, b, c, d, e] := by
  obtain ⟨ca, rfl, hneA, hnsA⟩ := ha
  obtain ⟨cb, rfl, hneB, hnsB⟩ := hb
  obtain ⟨cc, rfl, hneC, hnsC⟩ := hc
  obtain ⟨cd, rfl, hneD, hnsD⟩ := hd
  obtain ⟨ce, rfl, hneE, hnsE⟩ := he
  have hsp : strApp (String.ofList ca) (strApp " " (strApp (String.ofList cb) (strApp " "
      (strApp (String.ofList cc) (strApp " " (strApp (String.ofList cd) (strApp " " (String.ofList ce)))))))) =
      String.ofList (joinSpaceChars [ca, cb, cc, cd, ce]) := by
    change strApp (String.ofList ca) (strApp (String.ofList [' '])
           (strApp (String.ofList cb) (strApp (String.ofList [' '])
           (strApp (String.ofList cc) (strApp (String.ofList [' '])
           (strApp (String.ofList cd) (strApp (String.ofList [' ']) (String.ofList ce)))))))) = _
    rw [strApp_ofList, strApp_ofList, strApp_ofList, strApp_ofList,
        strApp_ofList, strApp_ofList, strApp_ofList, strApp_ofList]
    rfl
  rw [hsp]
  exact splitSpaces_join [ca, cb, cc, cd, ce]
    ⟨hneA, hnsA, hneB, hnsB, hneC, hnsC, hneD, hnsD, hneE, hnsE, trivial⟩ (cons_ne_nil _ _)

/-! ### 5. Universal Escaped Text (`PT "..."`) Round-Trip Theorem -/

private def escapeTextChars : List Char → List Char
  | [] => []
  | c :: cs =>
    let n := c.toNat
    if n == 10 then Char.ofNat 92 :: Char.ofNat 110 :: escapeTextChars cs
    else if n == 9 then Char.ofNat 92 :: Char.ofNat 116 :: escapeTextChars cs
    else if n == 13 then Char.ofNat 92 :: Char.ofNat 114 :: escapeTextChars cs
    else if n == 34 then Char.ofNat 92 :: Char.ofNat 34 :: escapeTextChars cs
    else if n == 92 then Char.ofNat 92 :: Char.ofNat 92 :: escapeTextChars cs
    else c :: escapeTextChars cs

private theorem escapeTextCharsRev_eq (cs acc : List Char) :
    escapeTextCharsRev cs acc = acc.reverse ++ escapeTextChars cs := by
  induction cs generalizing acc with
  | nil => exact (appendNil acc.reverse).symm
  | cons c rest ih =>
    unfold escapeTextCharsRev escapeTextChars
    dsimp only
    cases (c.toNat == 10) with
    | true =>
      rw [ite_true_eq, ite_true_eq, ih, reverse_cons, reverse_cons, appendAssoc, appendAssoc]
      rfl
    | false =>
      rw [ite_false_eq, ite_false_eq]
      cases (c.toNat == 9) with
      | true =>
        rw [ite_true_eq, ite_true_eq, ih, reverse_cons, reverse_cons, appendAssoc, appendAssoc]
        rfl
      | false =>
        rw [ite_false_eq, ite_false_eq]
        cases (c.toNat == 13) with
        | true =>
          rw [ite_true_eq, ite_true_eq, ih, reverse_cons, reverse_cons, appendAssoc, appendAssoc]
          rfl
        | false =>
          rw [ite_false_eq, ite_false_eq]
          cases (c.toNat == 34) with
          | true =>
            rw [ite_true_eq, ite_true_eq, ih, reverse_cons, reverse_cons, appendAssoc, appendAssoc]
            rfl
          | false =>
            rw [ite_false_eq, ite_false_eq]
            cases (c.toNat == 92) with
            | true =>
              rw [ite_true_eq, ite_true_eq, ih, reverse_cons, reverse_cons, appendAssoc, appendAssoc]
              rfl
            | false =>
              rw [ite_false_eq, ite_false_eq, ih, reverse_cons, appendAssoc]
              rfl

private theorem allAscii_escapeTextChars (cs : List Char) (h : AllAscii cs) :
    AllAscii (escapeTextChars cs) := by
  induction cs with
  | nil => trivial
  | cons c rest ih =>
    unfold escapeTextChars
    dsimp only
    cases (c.toNat == 10) with
    | true => rw [ite_true_eq]; exact ⟨by decide, ⟨by decide, ih h.2⟩⟩
    | false =>
      rw [ite_false_eq]
      cases (c.toNat == 9) with
      | true => rw [ite_true_eq]; exact ⟨by decide, ⟨by decide, ih h.2⟩⟩
      | false =>
        rw [ite_false_eq]
        cases (c.toNat == 13) with
        | true => rw [ite_true_eq]; exact ⟨by decide, ⟨by decide, ih h.2⟩⟩
        | false =>
          rw [ite_false_eq]
          cases (c.toNat == 34) with
          | true => rw [ite_true_eq]; exact ⟨by decide, ⟨by decide, ih h.2⟩⟩
          | false =>
            rw [ite_false_eq]
            cases (c.toNat == 92) with
            | true => rw [ite_true_eq]; exact ⟨by decide, ⟨by decide, ih h.2⟩⟩
            | false => rw [ite_false_eq]; exact ⟨h.1, ih h.2⟩

private theorem unescapeLoop_succ (ba : ByteArray) (rem idx : Nat) (acc : List UInt8) :
    unescapeLoop ba (rem + 1) idx acc =
      (if h : idx < ba.size then
        if (ba.get idx h).toNat == 34 then
          if idx + 1 == ba.size then
            Except.ok (String.ofList (SFT.Host.Text.decode acc.reverse.length acc.reverse))
          else Except.error "trailing characters after closing quote in PT instruction"
        else if (ba.get idx h).toNat == 92 then
          if h2 : idx + 1 < ba.size then
            let outByte : UInt8 :=
              if (ba.get (idx + 1) h2).toNat == 110 then UInt8.ofNat 10
              else if (ba.get (idx + 1) h2).toNat == 116 then UInt8.ofNat 9
              else if (ba.get (idx + 1) h2).toNat == 114 then UInt8.ofNat 13
              else if (ba.get (idx + 1) h2).toNat == 34 then UInt8.ofNat 34
              else if (ba.get (idx + 1) h2).toNat == 92 then UInt8.ofNat 92
              else ba.get (idx + 1) h2
            unescapeLoop ba rem (idx + 1 + 1) (outByte :: acc)
          else Except.error "dangling escape in PT instruction"
        else unescapeLoop ba rem (idx + 1) (ba.get idx h :: acc)
      else Except.error "unterminated string literal in PT instruction") := rfl

private theorem unescapeLoop_step (pref cs : List Char) (hp : AllAscii pref) (hcs : AllAscii cs)
    (acc : List UInt8) (rem : Nat) (hrem : (escapeTextChars cs).length + 1 ≤ rem) :
    let full := pref ++ escapeTextChars cs ++ ['"']
    unescapeLoop (String.ofList full).toByteArray rem pref.length acc =
    .ok (String.ofList (SFT.Host.Text.decode (acc.reverse ++ cs.map (fun c => UInt8.ofNat c.val.toNat)).length
          (acc.reverse ++ cs.map (fun c => UInt8.ofNat c.val.toNat)))) := by
  induction cs generalizing pref acc rem with
  | nil =>
    intro full
    cases rem with
    | zero => exact False.elim (Nat.not_succ_le_zero 0 hrem)
    | succ r =>
      have hfullEq : full = pref ++ ['"'] := by
        change (pref ++ []) ++ ['"'] = pref ++ ['"']
        rw [appendNil]
      have hfullAsc : AllAscii full := by
        rw [hfullEq]
        exact allAscii_append hp ⟨by decide, trivial⟩
      have hsz := ascii_size full hfullAsc
      have hflen : full.length = pref.length + 1 := by
        rw [hfullEq, lenAppend]
        rfl
      have hlt : pref.length < full.length := by rw [hflen]; exact Nat.lt_succ_self _
      have hltBa : pref.length < (String.ofList full).toByteArray.size := by rw [hsz]; exact hlt
      rw [unescapeLoop_succ, dite_eq_left hltBa, ascii_get full hfullAsc pref.length hltBa hlt]
      have hq : full.get ⟨pref.length, hlt⟩ = '"' := by
        have hgetAt : ∀ (u : List Char) (c : Char) (hj : u.length < (u ++ [c]).length),
            (u ++ [c]).get ⟨u.length, hj⟩ = c := by
          intro u c hj
          induction u with
          | nil => rfl
          | cons _ urst ihu => exact ihu (Nat.lt_of_succ_lt_succ hj)
        have hcast := listGet_cast hfullEq pref.length hlt (by rw [← hfullEq]; exact hlt)
        rw [hcast]
        exact hgetAt pref '"' _
      rw [hq]
      change (if true = true then _ else _) = _
      rw [ite_true_eq]
      have hszEq : (pref.length + 1 == (String.ofList full).toByteArray.size) = true := by
        rw [hsz, hflen]
        exact decide_eq_true rfl
      rw [hszEq, ite_true_eq]
      change Except.ok (String.ofList (SFT.Host.Text.decode acc.reverse.length acc.reverse)) =
             Except.ok (String.ofList (SFT.Host.Text.decode (acc.reverse ++ []).length (acc.reverse ++ [])))
      rw [appendNil]
  | cons c rest ih =>
    intro full
    have hfullAsc : AllAscii full :=
      allAscii_append (allAscii_append hp (allAscii_escapeTextChars (c :: rest) hcs)) ⟨by decide, trivial⟩
    have hsz := ascii_size full hfullAsc
    have hgetPrefix : ∀ (u : List Char) (x : Char) (v : List Char) (hj : u.length < (u ++ x :: v).length),
        (u ++ x :: v).get ⟨u.length, hj⟩ = x := by
      intro u x v hj
      induction u with
      | nil => rfl
      | cons _ urst ihu => exact ihu (Nat.lt_of_succ_lt_succ hj)
    have hgetPrefix2 : ∀ (u : List Char) (x y : Char) (v : List Char) (hj : u.length + 1 < (u ++ x :: y :: v).length),
        (u ++ x :: y :: v).get ⟨u.length + 1, hj⟩ = y := by
      intro u x y v hj
      induction u with
      | nil => rfl
      | cons _ urst ihu => exact ihu (Nat.lt_of_succ_lt_succ hj)
    -- Helper for 2-char escape cases (`\n`, `\t`, `\r`, `\"`, `\\`)
    have twoCharStep : ∀ (escChar : Char) (outByte : UInt8)
        (hescAsc : IsAsciiChar escChar)
        (hescEq : escapeTextChars (c :: rest) = Char.ofNat 92 :: escChar :: escapeTextChars rest)
        (hbyteEq : UInt8.ofNat c.val.toNat = outByte)
        (houtMatch : (if escChar.val.toNat == 110 then UInt8.ofNat 10
                      else if escChar.val.toNat == 116 then UInt8.ofNat 9
                      else if escChar.val.toNat == 114 then UInt8.ofNat 13
                      else if escChar.val.toNat == 34 then UInt8.ofNat 34
                      else if escChar.val.toNat == 92 then UInt8.ofNat 92
                      else UInt8.ofNat escChar.val.toNat) = outByte),
        unescapeLoop (String.ofList full).toByteArray rem pref.length acc =
        .ok (String.ofList (SFT.Host.Text.decode
              (acc.reverse ++ (c :: rest).map (fun x => UInt8.ofNat x.val.toNat)).length
              (acc.reverse ++ (c :: rest).map (fun x => UInt8.ofNat x.val.toNat)))) := by
      intro escChar outByte hescAsc hescEq hbyteEq houtMatch
      rw [hescEq] at hrem
      cases rem with
      | zero => exact False.elim (Nat.not_succ_le_zero _ hrem)
      | succ r =>
        have hfullEq : full = pref ++ Char.ofNat 92 :: escChar :: (escapeTextChars rest ++ ['"']) := by
          change (pref ++ escapeTextChars (c :: rest)) ++ ['"'] = _
          rw [hescEq, appendAssoc]
          rfl
        have hlt1 : pref.length < full.length := by
          rw [hfullEq, lenAppend]
          exact Nat.lt_add_of_pos_right (Nat.zero_lt_succ _)
        have hlt2 : pref.length + 1 < full.length := by
          rw [hfullEq, lenAppend]
          exact Nat.add_lt_add_left (Nat.succ_lt_succ (Nat.zero_lt_succ _)) pref.length
        have hltBa1 : pref.length < (String.ofList full).toByteArray.size := by rw [hsz]; exact hlt1
        have hltBa2 : pref.length + 1 < (String.ofList full).toByteArray.size := by rw [hsz]; exact hlt2
        rw [unescapeLoop_succ, dite_eq_left hltBa1, ascii_get full hfullAsc pref.length hltBa1 hlt1]
        have hb1 : full.get ⟨pref.length, hlt1⟩ = Char.ofNat 92 := by
          have hcast := listGet_cast hfullEq pref.length hlt1 (by rw [← hfullEq]; exact hlt1)
          rw [hcast]
          exact hgetPrefix pref (Char.ofNat 92) (escChar :: (escapeTextChars rest ++ ['"'])) _
        rw [hb1]
        change (if false = true then _ else if true = true then _ else _) = _
        rw [ite_false_eq, ite_true_eq]
        rw [dite_eq_left hltBa2]
        rw [ascii_get full hfullAsc (pref.length + 1) hltBa2 hlt2]
        have hb2 : full.get ⟨pref.length + 1, hlt2⟩ = escChar := by
          have hcast := listGet_cast hfullEq (pref.length + 1) hlt2 (by rw [← hfullEq]; exact hlt2)
          rw [hcast]
          exact hgetPrefix2 pref (Char.ofNat 92) escChar (escapeTextChars rest ++ ['"']) _
        have hbyte2 : (String.ofList full).toByteArray.get (pref.length + 1) hltBa2 = UInt8.ofNat escChar.val.toNat := by
          have hba := ascii_toByteArray_list full hfullAsc
          rw [byteArray_get_eq_listGet]
          have h1 := listGet_cast hba (pref.length + 1) hltBa2 (by rw [← hba]; exact hltBa2)
          rw [h1, listGet_eq_map (fun ch : Char => UInt8.ofNat ch.val.toNat) full (pref.length + 1) _ hlt2, hb2]
        rw [hb2, hbyte2]
        rw [houtMatch]
        let pref2 := pref ++ [Char.ofNat 92, escChar]
        have hpref2Asc : AllAscii pref2 := allAscii_append hp ⟨by decide, ⟨hescAsc, trivial⟩⟩
        have hpref2Len : pref2.length = pref.length + 1 + 1 := by
          change (pref ++ [Char.ofNat 92, escChar]).length = _
          rw [lenAppend]
          rfl
        have hfull2 : pref2 ++ escapeTextChars rest ++ ['"'] = full := by
          rw [hfullEq]
          change ((pref ++ [Char.ofNat 92, escChar]) ++ escapeTextChars rest) ++ ['"'] = _
          rw [appendAssoc, appendAssoc]
          rfl
        have hrem2 : (escapeTextChars rest).length + 1 ≤ r := by
          have h1 : (escapeTextChars rest).length + 1 + 1 + 1 ≤ r + 1 := hrem
          exact Nat.le_trans (Nat.le_succ _) (Nat.le_of_succ_le_succ h1)
        have hrec := ih pref2 hpref2Asc hcs.2 (outByte :: acc) r hrem2
        dsimp only at hrec
        rw [hfull2, hpref2Len] at hrec
        rw [hrec, reverse_cons, appendAssoc, ← hbyteEq]
        rfl
    cases h10 : (c.toNat == 10) with
    | true =>
      have hc10 : c.val.toNat = 10 := of_decide_eq_true h10
      exact twoCharStep (Char.ofNat 110) (UInt8.ofNat 10) (by decide)
        (by
          change (if (c.toNat == 10) = true then Char.ofNat 92 :: Char.ofNat 110 :: escapeTextChars rest else _) = _
          rw [h10, ite_true_eq])
        (by rw [hc10]) rfl
    | false =>
      cases h9 : (c.toNat == 9) with
      | true =>
        have hc9 : c.val.toNat = 9 := of_decide_eq_true h9
        exact twoCharStep (Char.ofNat 116) (UInt8.ofNat 9) (by decide)
          (by
            change (if (c.toNat == 10) = true then _ else if (c.toNat == 9) = true then Char.ofNat 92 :: Char.ofNat 116 :: escapeTextChars rest else _) = _
            rw [h10, ite_false_eq, h9, ite_true_eq])
          (by rw [hc9]) rfl
      | false =>
        cases h13 : (c.toNat == 13) with
        | true =>
          have hc13 : c.val.toNat = 13 := of_decide_eq_true h13
          exact twoCharStep (Char.ofNat 114) (UInt8.ofNat 13) (by decide)
            (by
              change (if (c.toNat == 10) = true then _ else if (c.toNat == 9) = true then _ else if (c.toNat == 13) = true then Char.ofNat 92 :: Char.ofNat 114 :: escapeTextChars rest else _) = _
              rw [h10, ite_false_eq, h9, ite_false_eq, h13, ite_true_eq])
            (by rw [hc13]) rfl
        | false =>
          cases h34 : (c.toNat == 34) with
          | true =>
            have hc34 : c.val.toNat = 34 := of_decide_eq_true h34
            exact twoCharStep (Char.ofNat 34) (UInt8.ofNat 34) (by decide)
              (by
                change (if (c.toNat == 10) = true then _ else if (c.toNat == 9) = true then _ else if (c.toNat == 13) = true then _ else if (c.toNat == 34) = true then Char.ofNat 92 :: Char.ofNat 34 :: escapeTextChars rest else _) = _
                rw [h10, ite_false_eq, h9, ite_false_eq, h13, ite_false_eq, h34, ite_true_eq])
              (by rw [hc34]) rfl
          | false =>
            cases h92 : (c.toNat == 92) with
            | true =>
              have hc92 : c.val.toNat = 92 := of_decide_eq_true h92
              exact twoCharStep (Char.ofNat 92) (UInt8.ofNat 92) (by decide)
                (by
                  change (if (c.toNat == 10) = true then _ else if (c.toNat == 9) = true then _ else if (c.toNat == 13) = true then _ else if (c.toNat == 34) = true then _ else if (c.toNat == 92) = true then Char.ofNat 92 :: Char.ofNat 92 :: escapeTextChars rest else _) = _
                  rw [h10, ite_false_eq, h9, ite_false_eq, h13, ite_false_eq, h34, ite_false_eq, h92, ite_true_eq])
                (by rw [hc92]) rfl
            | false =>
              have hescEq : escapeTextChars (c :: rest) = c :: escapeTextChars rest := by
                change (if (c.toNat == 10) = true then _ else if (c.toNat == 9) = true then _ else if (c.toNat == 13) = true then _ else if (c.toNat == 34) = true then _ else if (c.toNat == 92) = true then _ else c :: escapeTextChars rest) = _
                rw [h10, ite_false_eq, h9, ite_false_eq, h13, ite_false_eq, h34, ite_false_eq, h92, ite_false_eq]
              rw [hescEq] at hrem
              cases rem with
              | zero => exact False.elim (Nat.not_succ_le_zero _ hrem)
              | succ r =>
                have hfullEq : full = pref ++ c :: (escapeTextChars rest ++ ['"']) := by
                  change (pref ++ escapeTextChars (c :: rest)) ++ ['"'] = _
                  rw [hescEq, appendAssoc]
                  rfl
                have hlt1 : pref.length < full.length := by
                  rw [hfullEq, lenAppend]
                  exact Nat.lt_add_of_pos_right (Nat.zero_lt_succ _)
                have hltBa1 : pref.length < (String.ofList full).toByteArray.size := by rw [hsz]; exact hlt1
                rw [unescapeLoop_succ, dite_eq_left hltBa1, ascii_get full hfullAsc pref.length hltBa1 hlt1]
                have hb1 : full.get ⟨pref.length, hlt1⟩ = c := by
                  have hcast := listGet_cast hfullEq pref.length hlt1 (by rw [← hfullEq]; exact hlt1)
                  rw [hcast]
                  exact hgetPrefix pref c (escapeTextChars rest ++ ['"']) _
                have hbyte1 : (String.ofList full).toByteArray.get pref.length hltBa1 = UInt8.ofNat c.val.toNat := by
                  have hba := ascii_toByteArray_list full hfullAsc
                  rw [byteArray_get_eq_listGet]
                  have h1 := listGet_cast hba pref.length hltBa1 (by rw [← hba]; exact hltBa1)
                  rw [h1, listGet_eq_map (fun ch : Char => UInt8.ofNat ch.val.toNat) full pref.length _ hlt1, hb1]
                rw [hb1, hbyte1]
                change (if (c.toNat == 34) = true then _ else if (c.toNat == 92) = true then _ else _) = _
                rw [h34, ite_false_eq, h92, ite_false_eq]
                let pref2 := pref ++ [c]
                have hpref2Asc : AllAscii pref2 := allAscii_append hp ⟨hcs.1, trivial⟩
                have hpref2Len : pref2.length = pref.length + 1 := by
                  change (pref ++ [c]).length = _
                  rw [lenAppend]
                  rfl
                have hfull2 : pref2 ++ escapeTextChars rest ++ ['"'] = full := by
                  rw [hfullEq]
                  change ((pref ++ [c]) ++ escapeTextChars rest) ++ ['"'] = _
                  rw [appendAssoc, appendAssoc]
                  rfl
                have hrem2 : (escapeTextChars rest).length + 1 ≤ r := Nat.le_of_succ_le_succ hrem
                have hrec := ih pref2 hpref2Asc hcs.2 (UInt8.ofNat c.val.toNat :: acc) r hrem2
                dsimp only at hrec
                rw [hfull2, hpref2Len] at hrec
                rw [hrec, reverse_cons, appendAssoc]
                rfl

/-- **Universal Escaped Text Codec Round-Trip**:
    For EVERY ASCII text literal `s` (including arbitrary escapes `\n`, `\t`, `\r`, `\"`, `\\`),
    encoding `s` as `PT "<escaped>"` and decoding via `parsePTLine` recovers `s` identically. -/
theorem parsePTLine_encodeEscapedText (s : String) (hs : IsAsciiText s) :
    parsePTLine (strApp "PT " (encodeEscapedText s)) = .ok s := by
  obtain ⟨cs, rfl, hasc⟩ := hs
  have hline : strApp "PT " (encodeEscapedText (String.ofList cs)) =
      String.ofList (['P', 'T', ' ', '"'] ++ escapeTextChars cs ++ ['"']) := by
    unfold encodeEscapedText
    rw [chars_ofList_ascii cs hasc, escapeTextCharsRev_eq]
    change strApp (String.ofList ['P', 'T', ' '])
           (strApp (String.ofList ['"']) (strApp (String.ofList (escapeTextChars cs)) (String.ofList ['"']))) = _
    rw [strApp_ofList, strApp_ofList, strApp_ofList, appendAssoc]
    rfl
  rw [hline]
  let full := ['P', 'T', ' ', '"'] ++ escapeTextChars cs ++ ['"']
  have hfullAsc : AllAscii full :=
    allAscii_append (allAscii_append ⟨by decide, ⟨by decide, ⟨by decide, ⟨by decide, trivial⟩⟩⟩⟩
      (allAscii_escapeTextChars cs hasc)) ⟨by decide, trivial⟩
  have hsz := ascii_size full hfullAsc
  have hflen : full.length = 4 + (escapeTextChars cs).length + 1 := by
    change ((['P', 'T', ' ', '"'] ++ escapeTextChars cs) ++ ['"']).length = _
    rw [lenAppend, lenAppend]
    rfl
  have h3lt : 3 < (String.ofList full).toByteArray.size := by
    rw [hsz, hflen]
    exact Nat.lt_of_lt_of_le (by decide : 3 < 4) (Nat.le_trans (Nat.le_add_right 4 _) (Nat.le_add_right _ 1))
  unfold parsePTLine
  rw [dite_eq_left h3lt]
  dsimp only
  have h0lt : 0 < full.length := by rw [← hsz]; exact Nat.lt_trans (by decide : 0 < 3) h3lt
  have h1lt : 1 < full.length := by rw [← hsz]; exact Nat.lt_trans (by decide : 1 < 3) h3lt
  have h2lt : 2 < full.length := by rw [← hsz]; exact Nat.lt_trans (by decide : 2 < 3) h3lt
  have h3ltF : 3 < full.length := by rw [← hsz]; exact h3lt
  rw [ascii_get full hfullAsc 0 _ h0lt,
      ascii_get full hfullAsc 1 _ h1lt,
      ascii_get full hfullAsc 2 _ h2lt,
      ascii_get full hfullAsc 3 _ h3ltF]
  have hg0 : full.get ⟨0, h0lt⟩ = 'P' := rfl
  have hg1 : full.get ⟨1, h1lt⟩ = 'T' := rfl
  have hg2 : full.get ⟨2, h2lt⟩ = ' ' := rfl
  have hg3 : full.get ⟨3, h3ltF⟩ = '"' := rfl
  rw [hg0, hg1, hg2, hg3]
  change (if true = true then unescapeLoop (String.ofList full).toByteArray ((String.ofList full).toByteArray.size + 1) 4 [] else _) = _
  rw [ite_true_eq]
  have hremLe : (escapeTextChars cs).length + 1 ≤ (String.ofList full).toByteArray.size + 1 := by
    rw [hsz, hflen]
    exact Nat.le_trans (Nat.le_add_left _ 4) (Nat.le_succ _)
  have hstep := unescapeLoop_step ['P', 'T', ' ', '"'] cs
    ⟨by decide, ⟨by decide, ⟨by decide, ⟨by decide, trivial⟩⟩⟩⟩ hasc []
    ((String.ofList full).toByteArray.size + 1) hremLe
  change unescapeLoop (String.ofList full).toByteArray ((String.ofList full).toByteArray.size + 1) 4 [] = _ at hstep
  rw [hstep]
  change Except.ok (String.ofList (SFT.Host.Text.decode (cs.map (fun c => UInt8.ofNat c.val.toNat)).length
          (cs.map (fun c => UInt8.ofNat c.val.toNat)))) = Except.ok (String.ofList cs)
  rw [lenMap, decode_ascii cs hasc cs.length (Nat.le_refl cs.length)]

/-! ### 6. Forward-Order Bytecode Encoding & Universal Well-Formedness -/

def encFields : List String → List String
  | [] => []
  | f :: fs => strApp "F " f :: encFields fs

def encBinders : List String → List String
  | [] => []
  | b :: bs => strApp "B " b :: encBinders bs

def encParams : List String → List String
  | [] => []
  | p :: ps => strApp "P " p :: encParams ps

mutual
  def encInstr : Instr → List String
    | .iPushCount c => [strApp "PC " (natToText c.val)]
    | .iPushPart p => [strApp "PP " (strApp (natToText p.numerator) (strApp " " (natToText p.denominator)))]
    | .iPushRatio r => [strApp "PR " (strApp (natToText r.numerator) (strApp " " (natToText r.denominator)))]
    | .iPushEmptyOne => ["PE"]
    | .iPushBool true => ["PB T"]
    | .iPushBool false => ["PB F"]
    | .iPushText s => [strApp "PT " (encodeEscapedText s)]
    | .iPushEmptyList => ["PL"]
    | .iLoadVar v => [strApp "LV " v]
    | .iUnOp op => [strApp "UO " (unOpTag op)]
    | .iBinOp op => [strApp "BO " (binOpTag op)]
    | .iListSet => ["LS"]
    | .iTextSlice => ["TS"]
    | .iMakeRecord rname fields => strApp "MR " rname :: encFields fields ++ ["END"]
    | .iGetField fname => [strApp "GF " fname]
    | .iMakeChoice cname vname arity =>
      [strApp "MC " (strApp cname (strApp " " (strApp vname (strApp " " (encodeArity arity)))))]
    | .iCall fname arity => [strApp "CL " (strApp fname (strApp " " (encodeArity arity)))]
    | .iReadLine => ["RL"]
    | .iReadSource => ["RS"]
    | .iLetVar v => [strApp "LT " v]
    | .iSetVar v => [strApp "ST " v]
    | .iSay => ["SY"]
    | .iReturn => ["RT"]
    | .iIf tb eb => "IF" :: encInstrs tb ++ ("ELSE" :: encInstrs eb ++ ["END"])
    | .iWhile cb bb => "WH" :: encInstrs cb ++ ("DO" :: encInstrs bb ++ ["END"])
    | .iCheck arms => "CK" :: encArms arms ++ ["END"]

  def encInstrs : List Instr → List String
    | [] => []
    | i :: rest => encInstr i ++ encInstrs rest

  def encArms : List (String × List String × List Instr) → List String
    | [] => []
    | (vname, binders, body) :: rest =>
      (strApp "ARM " vname :: encBinders binders ++ ("DO" :: encInstrs body ++ ["END"])) ++ encArms rest
end

def encVMFn (f : VMFn) : List String :=
  strApp "FN " f.name :: encParams f.params ++ ("DO" :: encInstrs f.body ++ ["END"])

def encVMFns : List VMFn → List String
  | [] => []
  | f :: fs => encVMFn f ++ encVMFns fs

private theorem encodeFieldsRev_eq (fs acc : List String) :
    encodeFieldsRev fs acc = (encFields fs).reverse ++ acc := by
  induction fs generalizing acc with
  | nil => rfl
  | cons f rest ih =>
    unfold encodeFieldsRev encFields
    rw [ih, reverse_cons, appendAssoc]
    rfl

private theorem encodeBindersRev_eq (bs acc : List String) :
    encodeBindersRev bs acc = (encBinders bs).reverse ++ acc := by
  induction bs generalizing acc with
  | nil => rfl
  | cons b rest ih =>
    unfold encodeBindersRev encBinders
    rw [ih, reverse_cons, appendAssoc]
    rfl

private theorem encodeParamsRev_eq (ps acc : List String) :
    encodeParamsRev ps acc = (encParams ps).reverse ++ acc := by
  induction ps generalizing acc with
  | nil => rfl
  | cons p rest ih =>
    unfold encodeParamsRev encParams
    rw [ih, reverse_cons, appendAssoc]
    rfl

mutual
  private theorem encodeInstrRev_eq (ins : Instr) (acc : List String) :
      encodeInstrRev ins acc = (encInstr ins).reverse ++ acc := by
    match ins with
    | .iPushCount _ => rfl
    | .iPushPart _ => rfl
    | .iPushRatio _ => rfl
    | .iPushEmptyOne => rfl
    | .iPushBool true => rfl
    | .iPushBool false => rfl
    | .iPushText _ => rfl
    | .iPushEmptyList => rfl
    | .iLoadVar _ => rfl
    | .iUnOp _ => rfl
    | .iBinOp _ => rfl
    | .iListSet => rfl
    | .iTextSlice => rfl
    | .iMakeRecord rname fields =>
      unfold encodeInstrRev encInstr
      dsimp only
      rw [encodeFieldsRev_eq, reverse_append, reverse_singleton, reverse_cons, appendAssoc, appendAssoc]
      rfl
    | .iGetField _ => rfl
    | .iMakeChoice _ _ _ => rfl
    | .iCall _ _ => rfl
    | .iReadLine => rfl
    | .iReadSource => rfl
    | .iLetVar _ => rfl
    | .iSetVar _ => rfl
    | .iSay => rfl
    | .iReturn => rfl
    | .iIf tb eb =>
      unfold encodeInstrRev encInstr
      dsimp only
      rw [encodeInstrsRev_eq eb, encodeInstrsRev_eq tb]
      rw [reverse_append, reverse_append, reverse_singleton, reverse_cons, reverse_cons]
      rw [appendAssoc, appendAssoc, appendAssoc, appendAssoc]
      rfl
    | .iWhile cb bb =>
      unfold encodeInstrRev encInstr
      dsimp only
      rw [encodeInstrsRev_eq bb, encodeInstrsRev_eq cb]
      rw [reverse_append, reverse_append, reverse_singleton, reverse_cons, reverse_cons]
      rw [appendAssoc, appendAssoc, appendAssoc, appendAssoc]
      rfl
    | .iCheck arms =>
      unfold encodeInstrRev encInstr
      dsimp only
      rw [encodeCheckArmsRev_eq arms, reverse_append, reverse_singleton, reverse_cons, appendAssoc, appendAssoc]
      rfl

  private theorem encodeInstrsRev_eq (is : List Instr) (acc : List String) :
      encodeInstrsRev is acc = (encInstrs is).reverse ++ acc := by
    match is with
    | [] => rfl
    | ins :: rest =>
      unfold encodeInstrsRev encInstrs
      rw [encodeInstrsRev_eq rest, encodeInstrRev_eq ins, reverse_append, appendAssoc]

  private theorem encodeCheckArmsRev_eq (arms : List (String × List String × List Instr)) (acc : List String) :
      encodeCheckArmsRev arms acc = (encArms arms).reverse ++ acc := by
    match arms with
    | [] => rfl
    | (vname, binders, body) :: rest =>
      unfold encodeCheckArmsRev encArms
      dsimp only
      rw [encodeCheckArmsRev_eq rest, encodeInstrsRev_eq body, encodeBindersRev_eq binders]
      rw [reverse_append, reverse_append, reverse_append, reverse_singleton, reverse_cons, reverse_cons]
      rw [appendAssoc, appendAssoc, appendAssoc, appendAssoc, appendAssoc]
      rfl
end

private theorem encodeVMFnRev_eq (f : VMFn) (acc : List String) :
    encodeVMFnRev f acc = (encVMFn f).reverse ++ acc := by
  unfold encodeVMFnRev encVMFn
  dsimp only
  rw [encodeInstrsRev_eq f.body, encodeParamsRev_eq f.params]
  rw [reverse_append, reverse_append, reverse_singleton, reverse_cons, reverse_cons]
  rw [appendAssoc, appendAssoc, appendAssoc, appendAssoc]
  rfl

private theorem encodeVMFnsRev_eq (fns : List VMFn) (acc : List String) :
    encodeVMFnsRev fns acc = (encVMFns fns).reverse ++ acc := by
  induction fns generalizing acc with
  | nil => rfl
  | cons f rest ih =>
    unfold encodeVMFnsRev encVMFns
    rw [ih, encodeVMFnRev_eq f, reverse_append, appendAssoc]

theorem encodeLines_eq (p : VMProgram) :
    encodeLines p = "SFTBC 1" :: (encVMFns p.functions ++ ["HALT"]) := by
  unfold encodeLines
  dsimp only
  rw [encodeVMFnsRev_eq, reverse_cons, reverse_append, reverse_reverse]
  rfl

/-! ### 7. Tag Non-Collision & Well-Formedness Predicates -/

def AllSafeWords : List String → Prop
  | [] => True
  | s :: rest => IsSafeWord s ∧ AllSafeWords rest

mutual
  def WellFormedInstr : Instr → Prop
    | .iPushCount _ => True
    | .iPushPart _ => True
    | .iPushRatio _ => True
    | .iPushEmptyOne => True
    | .iPushBool _ => True
    | .iPushText s => IsAsciiText s
    | .iPushEmptyList => True
    | .iLoadVar v => IsSafeWord v
    | .iUnOp _ => True
    | .iBinOp _ => True
    | .iListSet => True
    | .iTextSlice => True
    | .iMakeRecord rname fields => IsSafeWord rname ∧ AllSafeWords fields
    | .iGetField fname => IsSafeWord fname
    | .iMakeChoice cname vname _ => IsSafeWord cname ∧ IsSafeWord vname
    | .iCall fname _ => IsSafeWord fname
    | .iReadLine => True
    | .iReadSource => True
    | .iLetVar v => IsSafeWord v
    | .iSetVar v => IsSafeWord v
    | .iSay => True
    | .iReturn => True
    | .iIf tb eb => WellFormedInstrs tb ∧ WellFormedInstrs eb
    | .iWhile cb bb => WellFormedInstrs cb ∧ WellFormedInstrs bb
    | .iCheck arms => WellFormedArms arms

  def WellFormedInstrs : List Instr → Prop
    | [] => True
    | i :: rest => WellFormedInstr i ∧ WellFormedInstrs rest

  def WellFormedArms : List (String × List String × List Instr) → Prop
    | [] => True
    | (vname, binders, body) :: rest =>
      IsSafeWord vname ∧ AllSafeWords binders ∧ WellFormedInstrs body ∧ WellFormedArms rest
end

def WellFormedVMFn (f : VMFn) : Prop :=
  IsSafeWord f.name ∧ AllSafeWords f.params ∧ WellFormedInstrs f.body

def WellFormedVMFns : List VMFn → Prop
  | [] => True
  | f :: rest => WellFormedVMFn f ∧ WellFormedVMFns rest

def WellFormedVMProgram (p : VMProgram) : Prop :=
  WellFormedVMFns p.functions

private theorem strEq_ne_size (a b : String) (hne : a.toByteArray.size ≠ b.toByteArray.size) :
    strEq a b = false := by
  unfold strEq
  dsimp only
  rw [nat_beq_eq_false hne, ite_false_eq]

private theorem strEq_ne_byte0 (a b : String)
    (ha : 0 < a.toByteArray.size) (hb : 0 < b.toByteArray.size)
    (hne : (a.toByteArray.get 0 ha).toNat ≠ (b.toByteArray.get 0 hb).toNat) :
    strEq a b = false := by
  unfold strEq
  dsimp only
  cases hsz : (a.toByteArray.size == b.toByteArray.size) with
  | false => rw [ite_false_eq]
  | true =>
    rw [ite_true_eq]
    cases hszA : a.toByteArray.size with
    | zero => rw [hszA] at ha; exact False.elim (Nat.lt_irrefl 0 ha)
    | succ k =>
      unfold byteArrayEqLoop
      rw [dite_eq_left ha, dite_eq_left hb, nat_beq_eq_false hne, ite_false_eq]

private theorem strEq_ne_byte1 (a b : String)
    (ha0 : 0 < a.toByteArray.size) (hb0 : 0 < b.toByteArray.size)
    (ha1 : 1 < a.toByteArray.size) (hb1 : 1 < b.toByteArray.size)
    (hne : (a.toByteArray.get 1 ha1).toNat ≠ (b.toByteArray.get 1 hb1).toNat) :
    strEq a b = false := by
  unfold strEq
  dsimp only
  cases hsz : (a.toByteArray.size == b.toByteArray.size) with
  | false => rw [ite_false_eq]
  | true =>
    rw [ite_true_eq]
    cases hszA : a.toByteArray.size with
    | zero => rw [hszA] at ha0; exact False.elim (Nat.lt_irrefl 0 ha0)
    | succ k1 =>
      cases k1 with
      | zero => rw [hszA] at ha1; exact False.elim (Nat.lt_irrefl 1 ha1)
      | succ k2 =>
        unfold byteArrayEqLoop
        rw [dite_eq_left ha0, dite_eq_left hb0]
        cases ((a.toByteArray.get 0 ha0).toNat == (b.toByteArray.get 0 hb0).toNat) with
        | false => rw [ite_false_eq]
        | true =>
          rw [ite_true_eq]
          unfold byteArrayEqLoop
          rw [dite_eq_left ha1, dite_eq_left hb1]
          change (if ((a.toByteArray.get 1 ha1).toNat == (b.toByteArray.get 1 hb1).toNat) = true then _ else false) = false
          rw [nat_beq_eq_false hne, ite_false_eq]

private theorem strApp_size (a b : String) :
    (strApp a b).toByteArray.size = a.toByteArray.size + b.toByteArray.size := by
  unfold strApp SFT.Host.Utf8Append.append
  change (a.toByteArray.data.toList ++ b.toByteArray.data.toList).length = _
  exact lenAppend _ _

private theorem strApp_byte0 (a b : String) (ha : 0 < a.toByteArray.size)
    (hab : 0 < (strApp a b).toByteArray.size) :
    ((strApp a b).toByteArray.get 0 hab).toNat = (a.toByteArray.get 0 ha).toNat := by
  unfold strApp SFT.Host.Utf8Append.append at hab ⊢
  cases hba : a.toByteArray.data.toList with
  | nil =>
    have h0 : a.toByteArray.size = 0 := by rw [byteArray_size_eq, hba]; rfl
    rw [h0] at ha
    exact False.elim (Nat.lt_irrefl 0 ha)
  | cons x rest =>
    have h1 : (a.toByteArray ++ b.toByteArray).data.toList = x :: (rest ++ b.toByteArray.data.toList) := by
      change a.toByteArray.data.toList ++ b.toByteArray.data.toList = _
      rw [hba]
      rfl
    have hgetL : (a.toByteArray ++ b.toByteArray).get 0 hab = x := by
      rw [byteArray_get_eq_listGet]
      exact listGet_cast h1 0 hab (Nat.zero_lt_succ _)
    have hgetR : a.toByteArray.get 0 ha = x := by
      rw [byteArray_get_eq_listGet]
      exact listGet_cast hba 0 ha (Nat.zero_lt_succ _)
    rw [hgetL, hgetR]

private theorem strApp_byte1 (a b : String) (ha : 1 < a.toByteArray.size)
    (hab : 1 < (strApp a b).toByteArray.size) :
    ((strApp a b).toByteArray.get 1 hab).toNat = (a.toByteArray.get 1 ha).toNat := by
  unfold strApp SFT.Host.Utf8Append.append at hab ⊢
  cases hba : a.toByteArray.data.toList with
  | nil =>
    have h0 : a.toByteArray.size = 0 := by rw [byteArray_size_eq, hba]; rfl
    rw [h0] at ha; exact False.elim (Nat.not_lt_zero 1 ha)
  | cons x rest =>
    cases rest with
    | nil =>
      have h1 : a.toByteArray.size = 1 := by rw [byteArray_size_eq, hba]; rfl
      rw [h1] at ha; exact False.elim (Nat.lt_irrefl 1 ha)
    | cons y rest2 =>
      have h2 : (a.toByteArray ++ b.toByteArray).data.toList = x :: y :: (rest2 ++ b.toByteArray.data.toList) := by
        change a.toByteArray.data.toList ++ b.toByteArray.data.toList = _
        rw [hba]
        rfl
      have hgetL : (a.toByteArray ++ b.toByteArray).get 1 hab = y := by
        rw [byteArray_get_eq_listGet]
        exact listGet_cast h2 1 hab (Nat.succ_lt_succ (Nat.zero_lt_succ _))
      have hgetR : a.toByteArray.get 1 ha = y := by
        rw [byteArray_get_eq_listGet]
        exact listGet_cast hba 1 ha (Nat.succ_lt_succ (Nat.zero_lt_succ _))
      rw [hgetL, hgetR]

/-- Any prefixed line `strApp pfx tail` whose 2-byte prefix `pfx` differs in byte 0 or byte 1 from
    a fixed tag `tag` (of size ≥ 2) has `strEq (strApp pfx tail) tag = false`. -/
private theorem prefix_ne_tag (pfx tail tag : String)
    (hp1 : 1 < pfx.toByteArray.size) (ht1 : 1 < tag.toByteArray.size)
    (hdiff : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠
             (tag.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) ht1)).toNat ∨
             (pfx.toByteArray.get 1 hp1).toNat ≠ (tag.toByteArray.get 1 ht1).toNat) :
    strEq (strApp pfx tail) tag = false := by
  have hab0 : 0 < (strApp pfx tail).toByteArray.size := by
    rw [strApp_size]
    exact Nat.lt_of_lt_of_le (Nat.lt_trans (by decide : 0 < 1) hp1) (Nat.le_add_right _ _)
  have hab1 : 1 < (strApp pfx tail).toByteArray.size := by
    rw [strApp_size]
    exact Nat.lt_of_lt_of_le hp1 (Nat.le_add_right _ _)
  cases hdiff with
  | inl h0 =>
    apply strEq_ne_byte0 _ _ hab0 (Nat.lt_trans (by decide : 0 < 1) ht1)
    rw [strApp_byte0 pfx tail (Nat.lt_trans (by decide : 0 < 1) hp1) hab0]
    exact h0
  | inr h1 =>
    apply strEq_ne_byte1 _ _ hab0 (Nat.lt_trans (by decide : 0 < 1) ht1) hab1 ht1
    rw [strApp_byte1 pfx tail hp1 hab1]
    exact h1

private theorem unOpTag_isSafeWord (op : UnOp) : IsSafeWord (unOpTag op) := by
  cases op <;> exact ⟨_, rfl, cons_ne_nil _ _, by repeat' (first | decide | trivial | apply And.intro)⟩

private theorem binOpTag_isSafeWord (op : BinOp) : IsSafeWord (binOpTag op) := by
  cases op <;> exact ⟨_, rfl, cons_ne_nil _ _, by repeat' (first | decide | trivial | apply And.intro)⟩

private theorem literal_safeWord (cs : List Char) (hne : cs ≠ []) (hns : AllAsciiNoSpace cs) :
    IsSafeWord (String.ofList cs) := ⟨cs, rfl, hne, hns⟩

/-! ### 8. Universal Decoder Inversion Proofs (Fields, Binders, Params, Instrs, Fns) -/

private theorem decodeFields_encFields (fs rest acc : List String) (fuel : Nat)
    (hfuel : fs.length + 1 ≤ fuel) (hwf : AllSafeWords fs) :
    decodeFields fuel (encFields fs ++ ("END" :: rest)) acc = .ok (acc.reverse ++ fs, rest) := by
  induction fs generalizing acc fuel with
  | nil =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
    | succ k =>
      unfold encFields decodeFields
      change (if strEq "END" "END" = true then Except.ok (acc.reverse, rest) else _) = Except.ok (acc.reverse ++ [], rest)
      rw [strEq_refl_val, ite_true_eq, appendNil]
  | cons f tail ih =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
    | succ k =>
      unfold encFields decodeFields
      have hne : strEq (strApp "F " f) "END" = false :=
        prefix_ne_tag "F " f "END" (by decide) (by decide) (Or.inl (by decide))
      change (if strEq (strApp "F " f) "END" = true then _ else _) = _
      rw [hne, ite_false_eq]
      have hsp : splitSpaces (strApp "F " f) = ["F", f] := by
        have heq : strApp "F " f = strApp "F" (strApp " " f) := by
          obtain ⟨cf, rfl, _, _⟩ := hwf.1
          change strApp (String.ofList ['F', ' ']) (String.ofList cf) =
                 strApp (String.ofList ['F']) (strApp (String.ofList [' ']) (String.ofList cf))
          rw [strApp_ofList, strApp_ofList, strApp_ofList]
          rfl
        rw [heq]
        exact splitSpaces_two "F" f
          ⟨['F'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, trivial⟩⟩ hwf.1
      rw [hsp]
      dsimp only
      rw [strEq_refl_val, ite_true_eq, listAppend_eq]
      have hrec := ih (f :: acc) k (Nat.le_of_succ_le_succ hfuel) hwf.2
      rw [hrec, reverse_cons, appendAssoc]
      rfl

private theorem decodeBinders_encBinders (bs rest acc : List String) (fuel : Nat)
    (hfuel : bs.length + 1 ≤ fuel) (hwf : AllSafeWords bs) :
    decodeBinders fuel (encBinders bs ++ ("DO" :: rest)) acc = .ok (acc.reverse ++ bs, rest) := by
  induction bs generalizing acc fuel with
  | nil =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
    | succ k =>
      unfold encBinders decodeBinders
      change (if strEq "DO" "DO" = true then Except.ok (acc.reverse, rest) else _) = Except.ok (acc.reverse ++ [], rest)
      rw [strEq_refl_val, ite_true_eq, appendNil]
  | cons b tail ih =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
    | succ k =>
      unfold encBinders decodeBinders
      have hne : strEq (strApp "B " b) "DO" = false :=
        prefix_ne_tag "B " b "DO" (by decide) (by decide) (Or.inl (by decide))
      change (if strEq (strApp "B " b) "DO" = true then _ else _) = _
      rw [hne, ite_false_eq]
      have hsp : splitSpaces (strApp "B " b) = ["B", b] := by
        have heq : strApp "B " b = strApp "B" (strApp " " b) := by
          obtain ⟨cb, rfl, _, _⟩ := hwf.1
          change strApp (String.ofList ['B', ' ']) (String.ofList cb) =
                 strApp (String.ofList ['B']) (strApp (String.ofList [' ']) (String.ofList cb))
          rw [strApp_ofList, strApp_ofList, strApp_ofList]
          rfl
        rw [heq]
        exact splitSpaces_two "B" b
          ⟨['B'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, trivial⟩⟩ hwf.1
      rw [hsp]
      dsimp only
      rw [strEq_refl_val, ite_true_eq, listAppend_eq]
      have hrec := ih (b :: acc) k (Nat.le_of_succ_le_succ hfuel) hwf.2
      rw [hrec, reverse_cons, appendAssoc]
      rfl

private theorem decodeParams_encParams (ps rest acc : List String) (fuel : Nat)
    (hfuel : ps.length + 1 ≤ fuel) (hwf : AllSafeWords ps) :
    decodeParams fuel (encParams ps ++ ("DO" :: rest)) acc = .ok (acc.reverse ++ ps, rest) := by
  induction ps generalizing acc fuel with
  | nil =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
    | succ k =>
      unfold encParams decodeParams
      change (if strEq "DO" "DO" = true then Except.ok (acc.reverse, rest) else _) = Except.ok (acc.reverse ++ [], rest)
      rw [strEq_refl_val, ite_true_eq, appendNil]
  | cons p tail ih =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
    | succ k =>
      unfold encParams decodeParams
      have hne : strEq (strApp "P " p) "DO" = false :=
        prefix_ne_tag "P " p "DO" (by decide) (by decide) (Or.inl (by decide))
      change (if strEq (strApp "P " p) "DO" = true then _ else _) = _
      rw [hne, ite_false_eq]
      have hsp : splitSpaces (strApp "P " p) = ["P", p] := by
        have heq : strApp "P " p = strApp "P" (strApp " " p) := by
          obtain ⟨cp, rfl, _, _⟩ := hwf.1
          change strApp (String.ofList ['P', ' ']) (String.ofList cp) =
                 strApp (String.ofList ['P']) (strApp (String.ofList [' ']) (String.ofList cp))
          rw [strApp_ofList, strApp_ofList, strApp_ofList]
          rfl
        rw [heq]
        exact splitSpaces_two "P" p
          ⟨['P'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, trivial⟩⟩ hwf.1
      rw [hsp]
      dsimp only
      rw [strEq_refl_val, ite_true_eq, listAppend_eq]
      have hrec := ih (p :: acc) k (Nat.le_of_succ_le_succ hfuel) hwf.2
      rw [hrec, reverse_cons, appendAssoc]
      rfl

private def IsStopTag (s : String) : Prop :=
  s = "END" ∨ s = "ELSE" ∨ s = "DO"

private theorem stopTag_ne_prefix (pfx tail stop : String)
    (hp1 : 1 < pfx.toByteArray.size)
    (hstop : IsStopTag stop)
    (hE : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 69)
    (hD : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 68) :
    strEq (strApp pfx tail) stop = false := by
  cases hstop with
  | inl he => rw [he]; exact prefix_ne_tag pfx tail "END" hp1 (by decide) (Or.inl hE)
  | inr h2 =>
    cases h2 with
    | inl hel => rw [hel]; exact prefix_ne_tag pfx tail "ELSE" hp1 (by decide) (Or.inl hE)
    | inr hd => rw [hd]; exact prefix_ne_tag pfx tail "DO" hp1 (by decide) (Or.inl hD)

private theorem tag2_strApp (c1 c2 : Char) (rest : String)
    (_h1 : IsAsciiChar c1) (_h2 : IsAsciiChar c2) (hr : IsAsciiText rest) :
    strApp (String.ofList [c1, c2, ' ']) rest = strApp (String.ofList [c1, c2]) (strApp " " rest) := by
  obtain ⟨cr, rfl, _⟩ := hr
  change strApp (String.ofList [c1, c2, ' ']) (String.ofList cr) =
         strApp (String.ofList [c1, c2]) (strApp (String.ofList [' ']) (String.ofList cr))
  rw [strApp_ofList, strApp_ofList, strApp_ofList]
  rfl

private theorem isAscii_of_safeWord {s : String} (h : IsSafeWord s) : IsAsciiText s := by
  obtain ⟨cs, rfl, _, hns⟩ := h
  exact ⟨cs, rfl, allAscii_of_noSpace hns⟩

private theorem isAscii_strApp {a b : String} (ha : IsAsciiText a) (hb : IsAsciiText b) :
    IsAsciiText (strApp a b) := by
  obtain ⟨ca, rfl, haa⟩ := ha
  obtain ⟨cb, rfl, hbb⟩ := hb
  rw [strApp_ofList]
  exact ⟨ca ++ cb, rfl, allAscii_append haa hbb⟩

private theorem decodeOneInstr_prefix_dispatch (pfx tail : String) (rest : List String)
    (fuel : Nat) (hp1 : 1 < pfx.toByteArray.size)
    (hnePE : strEq (strApp pfx tail) "PE" = false)
    (hnePBT : strEq (strApp pfx tail) "PB T" = false)
    (hnePBF : strEq (strApp pfx tail) "PB F" = false)
    (hnePL : strEq (strApp pfx tail) "PL" = false)
    (hneLS : strEq (strApp pfx tail) "LS" = false)
    (hneTS : strEq (strApp pfx tail) "TS" = false)
    (hneRL : strEq (strApp pfx tail) "RL" = false)
    (hneRS : strEq (strApp pfx tail) "RS" = false)
    (hneSY : strEq (strApp pfx tail) "SY" = false)
    (hneRT : strEq (strApp pfx tail) "RT" = false)
    (hneIF : strEq (strApp pfx tail) "IF" = false)
    (hneWH : strEq (strApp pfx tail) "WH" = false)
    (hneCK : strEq (strApp pfx tail) "CK" = false) :
    decodeOneInstr (fuel + 1) (strApp pfx tail) rest =
      match splitSpaces (strApp pfx tail) with
      | [] => .error "blank line in instruction block"
      | tag :: args =>
        if strEq tag "PT" then
          match parsePTLine (strApp pfx tail) with
          | .error e => .error e
          | .ok txt => .ok (.iPushText txt, rest)
        else if strEq tag "PC" then
          match args with
          | [] => .error "PC requires a count"
          | a :: extra =>
            match extra with
            | [] =>
              match parsePosCountText a with
              | .error e => .error e
              | .ok c => .ok (.iPushCount c, rest)
            | _ :: _ => .error "PC takes exactly 1 argument"
        else if strEq tag "PP" then
          match args with
          | [] => .error "PP requires numerator and denominator"
          | a :: t1 =>
            match t1 with
            | [] => .error "PP requires denominator"
            | b :: t2 =>
              match t2 with
              | [] =>
                match parsePosCountText a with
                | .error e => .error e
                | .ok n =>
                  match parsePosCountText b with
                  | .error e => .error e
                  | .ok d =>
                    match partFromCounts n d with
                    | .error e => .error e
                    | .ok p => .ok (.iPushPart p, rest)
              | _ :: _ => .error "PP takes exactly 2 arguments"
        else if strEq tag "PR" then
          match args with
          | [] => .error "PR requires numerator and denominator"
          | a :: t1 =>
            match t1 with
            | [] => .error "PR requires denominator"
            | b :: t2 =>
              match t2 with
              | [] =>
                match parsePosCountText a with
                | .error e => .error e
                | .ok n =>
                  match parsePosCountText b with
                  | .error e => .error e
                  | .ok d => .ok (.iPushRatio (ratioFromCounts n d), rest)
              | _ :: _ => .error "PR takes exactly 2 arguments"
        else if strEq tag "LV" then
          match args with
          | [] => .error "LV requires variable name"
          | v :: extra =>
            match extra with
            | [] => .ok (.iLoadVar v, rest)
            | _ :: _ => .error "LV takes 1 argument"
        else if strEq tag "UO" then
          match args with
          | [] => .error "UO requires op tag"
          | opStr :: extra =>
            match extra with
            | [] =>
              match parseUnOpTag opStr with
              | .error e => .error e
              | .ok op => .ok (.iUnOp op, rest)
            | _ :: _ => .error "UO takes 1 argument"
        else if strEq tag "BO" then
          match args with
          | [] => .error "BO requires op tag"
          | opStr :: extra =>
            match extra with
            | [] =>
              match parseBinOpTag opStr with
              | .error e => .error e
              | .ok op => .ok (.iBinOp op, rest)
            | _ :: _ => .error "BO takes 1 argument"
        else if strEq tag "MR" then
          match args with
          | [] => .error "MR requires record name"
          | rname :: extra =>
            match extra with
            | [] =>
              match decodeFields (fuel + 1) rest [] with
              | .error e => .error e
              | .ok (fields, r1) => .ok (.iMakeRecord rname fields, r1)
            | _ :: _ => .error "MR takes 1 argument"
        else if strEq tag "GF" then
          match args with
          | [] => .error "GF requires field name"
          | fname :: extra =>
            match extra with
            | [] => .ok (.iGetField fname, rest)
            | _ :: _ => .error "GF takes 1 argument"
        else if strEq tag "MC" then
          match args with
          | [] => .error "MC requires choice name, variant name, arity"
          | cname :: t1 =>
            match t1 with
            | [] => .error "MC requires variant name and arity"
            | vname :: t2 =>
              match parseArityTokens t2 with
              | .error e => .error e
              | .ok ar => .ok (.iMakeChoice cname vname ar, rest)
        else if strEq tag "CL" then
          match args with
          | [] => .error "CL requires function name and arity"
          | fname :: t1 =>
            match parseArityTokens t1 with
            | .error e => .error e
            | .ok ar => .ok (.iCall fname ar, rest)
        else if strEq tag "LT" then
          match args with
          | [] => .error "LT requires variable name"
          | v :: extra =>
            match extra with
            | [] => .ok (.iLetVar v, rest)
            | _ :: _ => .error "LT takes 1 argument"
        else if strEq tag "ST" then
          match args with
          | [] => .error "ST requires variable name"
          | v :: extra =>
            match extra with
            | [] => .ok (.iSetVar v, rest)
            | _ :: _ => .error "ST takes 1 argument"
        else .error (strApp "unknown SFT-VM opcode: " (strApp pfx tail)) := by
  let _ := hp1
  unfold decodeOneInstr
  rw [hnePE, hnePBT, hnePBF, hnePL, hneLS, hneTS, hneRL, hneRS, hneSY, hneRT, hneIF, hneWH, hneCK]
  rfl

private theorem prefix3_ne_all_fixed (pfx tail : String)
    (hp1 : 1 < pfx.toByteArray.size)
    (hb0_ne_E : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 69)
    (hb0_ne_D : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 68)
    (h1 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 80 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 69)
    (h2 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 80 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 66)
    (h3 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 80 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 76)
    (h4 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 76 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 83)
    (h5 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 84 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 83)
    (h6 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 82 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 76)
    (h7 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 82 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 83)
    (h8 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 83 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 89)
    (h9 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 82 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 84)
    (h10 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 73 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 70)
    (h11 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 87 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 72)
    (h12 : (pfx.toByteArray.get 0 (Nat.lt_trans (by decide : 0 < 1) hp1)).toNat ≠ 67 ∨
          (pfx.toByteArray.get 1 hp1).toNat ≠ 75) :
    (∀ stop, IsStopTag stop → strEq (strApp pfx tail) stop = false) ∧
    strEq (strApp pfx tail) "PE" = false ∧
    strEq (strApp pfx tail) "PB T" = false ∧
    strEq (strApp pfx tail) "PB F" = false ∧
    strEq (strApp pfx tail) "PL" = false ∧
    strEq (strApp pfx tail) "LS" = false ∧
    strEq (strApp pfx tail) "TS" = false ∧
    strEq (strApp pfx tail) "RL" = false ∧
    strEq (strApp pfx tail) "RS" = false ∧
    strEq (strApp pfx tail) "SY" = false ∧
    strEq (strApp pfx tail) "RT" = false ∧
    strEq (strApp pfx tail) "IF" = false ∧
    strEq (strApp pfx tail) "WH" = false ∧
    strEq (strApp pfx tail) "CK" = false := by
  refine ⟨fun stop hs => stopTag_ne_prefix pfx tail stop hp1 hs hb0_ne_E hb0_ne_D,
    prefix_ne_tag pfx tail "PE" hp1 (by decide) h1,
    prefix_ne_tag pfx tail "PB T" hp1 (by decide) h2,
    prefix_ne_tag pfx tail "PB F" hp1 (by decide) h2,
    prefix_ne_tag pfx tail "PL" hp1 (by decide) h3,
    prefix_ne_tag pfx tail "LS" hp1 (by decide) h4,
    prefix_ne_tag pfx tail "TS" hp1 (by decide) h5,
    prefix_ne_tag pfx tail "RL" hp1 (by decide) h6,
    prefix_ne_tag pfx tail "RS" hp1 (by decide) h7,
    prefix_ne_tag pfx tail "SY" hp1 (by decide) h8,
    prefix_ne_tag pfx tail "RT" hp1 (by decide) h9,
    prefix_ne_tag pfx tail "IF" hp1 (by decide) h10,
    prefix_ne_tag pfx tail "WH" hp1 (by decide) h11,
    prefix_ne_tag pfx tail "CK" hp1 (by decide) h12⟩

private theorem fixedTag_ne_stop (t stop : String) (ht : IsStopTag stop)
    (h1 : strEq t "END" = false) (h2 : strEq t "ELSE" = false) (h3 : strEq t "DO" = false) :
    strEq t stop = false := by
  cases ht with
  | inl he => rw [he]; exact h1
  | inr hr => cases hr with | inl hel => rw [hel]; exact h2 | inr hd => rw [hd]; exact h3

private theorem encInstr_nonempty (ins : Instr) : 0 < (encInstr ins).length := by
  cases ins with
  | iPushBool b => cases b <;> exact Nat.zero_lt_succ _
  | _ => exact Nat.zero_lt_succ _

private theorem encFields_length (fs : List String) : (encFields fs).length = fs.length := by
  induction fs with
  | nil => rfl
  | cons _ rest ih => exact congrArg Nat.succ ih

private theorem encBinders_length (bs : List String) : (encBinders bs).length = bs.length := by
  induction bs with
  | nil => rfl
  | cons _ rest ih => exact congrArg Nat.succ ih

private theorem encParams_length (ps : List String) : (encParams ps).length = ps.length := by
  induction ps with
  | nil => rfl
  | cons _ rest ih => exact congrArg Nat.succ ih

private theorem splitSpaces_PT_head (s : String) (hs : IsAsciiText s) :
    ∃ args, splitSpaces (strApp "PT " (encodeEscapedText s)) = "PT" :: args := by
  obtain ⟨cs, rfl, hasc⟩ := hs
  have hline : strApp "PT " (encodeEscapedText (String.ofList cs)) =
      String.ofList (['P', 'T'] ++ (' ' :: (['"'] ++ escapeTextChars cs ++ ['"']))) := by
    unfold encodeEscapedText
    rw [chars_ofList_ascii cs hasc, escapeTextCharsRev_eq]
    change strApp (String.ofList ['P', 'T', ' '])
           (strApp (String.ofList ['"']) (strApp (String.ofList (escapeTextChars cs)) (String.ofList ['"']))) = _
    rw [strApp_ofList, strApp_ofList, strApp_ofList, appendAssoc]
    rfl
  rw [hline]
  let tail := ['"'] ++ escapeTextChars cs ++ ['"']
  have htailAsc : AllAscii tail :=
    allAscii_append ⟨by decide, allAscii_escapeTextChars cs hasc⟩ ⟨by decide, trivial⟩
  let full := ['P', 'T'] ++ (' ' :: tail)
  have hfullAsc : AllAscii full :=
    allAscii_append ⟨by decide, ⟨by decide, trivial⟩⟩ ⟨by decide, htailAsc⟩
  have hsz := ascii_size full hfullAsc
  have hflen : full.length = 2 + (tail.length + 1) := by
    change (['P', 'T'] ++ (' ' :: tail)).length = _
    rw [lenAppend]
    rfl
  change ∃ args, splitSpacesAux (String.ofList full).toByteArray (String.ofList full).toByteArray.size 0 0 [] = "PT" :: args
  rw [hsz]
  have hscan := splitSpacesAux_scan_word [] ['P', 'T'] (' ' :: tail) trivial
    ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩ ⟨by decide, htailAsc⟩ 0 (by decide) []
  change splitSpacesAux (String.ofList full).toByteArray (full.length - 0) 0 0 [] =
         splitSpacesAux (String.ofList full).toByteArray (full.length - 2) 0 2 [] at hscan
  rw [Nat.sub_zero] at hscan
  rw [hscan]
  have hrem2 : full.length - 2 = tail.length + 1 := by rw [hflen, nat_add_sub_cancel_left]
  rw [hrem2, splitSpacesAux_succ]
  have h2lt : 2 < full.length := by rw [hflen]; exact Nat.lt_add_of_pos_right (Nat.zero_lt_succ _)
  have h2ltBa : 2 < (String.ofList full).toByteArray.size := by rw [hsz]; exact h2lt
  rw [dite_eq_left h2ltBa, ascii_get full hfullAsc 2 h2ltBa h2lt]
  have hg2 : full.get ⟨2, h2lt⟩ = ' ' := rfl
  rw [hg2]
  change ∃ args, (if true = true then if false = true then _ else _ else _) = "PT" :: args
  rw [ite_true_eq, ite_false_eq]
  have hslice : String.ofList (SFT.Host.Text.decode 2 (extractBytesAux (String.ofList full).toByteArray 2 0 [])) = "PT" := by
    rw [decode_extract_slice full hfullAsc 0 2 (Nat.le_of_lt h2lt)]
    rfl
  rw [hslice]
  -- Now show splitSpacesAux ... ["PT"] starts with "PT"!
  have haccPres : ∀ (ba : ByteArray) (r st cu : Nat) (acc : List String),
      ∃ tailRes, splitSpacesAux ba r st cu acc = acc.reverse ++ tailRes := by
    intro ba r
    induction r with
    | zero =>
      intro st cu acc
      rw [splitSpacesAux_zero]
      cases (cu - st == 0) with
      | true => rw [ite_true_eq]; exact ⟨[], (appendNil _).symm⟩
      | false =>
        rw [ite_false_eq]
        refine ⟨[String.ofList (SFT.Host.Text.decode (cu - st) (extractBytesAux ba (cu - st) st []))], ?_⟩
        rw [reverse_cons]
    | succ k ih =>
      intro st cu acc
      rw [splitSpacesAux_succ]
      by_cases hlt : cu < ba.size
      · rw [dite_eq_left hlt]
        cases ((ba.get cu hlt).toNat == 32) with
        | true =>
          rw [ite_true_eq]
          cases (cu - st == 0) with
          | true => rw [ite_true_eq]; exact ih (cu + 1) (cu + 1) acc
          | false =>
            rw [ite_false_eq]
            obtain ⟨tr, htr⟩ := ih (cu + 1) (cu + 1)
              (String.ofList (SFT.Host.Text.decode (cu - st) (extractBytesAux ba (cu - st) st [])) :: acc)
            rw [htr, reverse_cons, appendAssoc]
            exact ⟨_ :: tr, rfl⟩
        | false => rw [ite_false_eq]; exact ih st (cu + 1) acc
      · rw [dite_eq_right hlt]
        cases (cu - st == 0) with
        | true => rw [ite_true_eq]; exact ⟨[], (appendNil _).symm⟩
        | false =>
          rw [ite_false_eq]
          refine ⟨[String.ofList (SFT.Host.Text.decode (cu - st) (extractBytesAux ba (cu - st) st []))], ?_⟩
          rw [reverse_cons]
  obtain ⟨tr, htr⟩ := haccPres (String.ofList full).toByteArray tail.length 3 3 ["PT"]
  exact ⟨tr, htr⟩

mutual
  private theorem decodeInstrBlock_encInstrs (is : List Instr) (stopTag : String)
      (rest : List String) (acc : List Instr) (fuel : Nat)
      (hstop : IsStopTag stopTag)
      (hwf : WellFormedInstrs is)
      (hfuel : (encInstrs is).length + 1 ≤ fuel) :
      decodeInstrBlock fuel stopTag (encInstrs is ++ (stopTag :: rest)) acc =
      .ok (acc.reverse ++ is, rest) := by
    match is with
    | [] =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstrs decodeInstrBlock
        change (if strEq stopTag stopTag = true then Except.ok (acc.reverse, rest) else _) = Except.ok (acc.reverse ++ [], rest)
        rw [strEq_refl_val, ite_true_eq, appendNil]
    | ins :: tail =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
      | succ k =>
        unfold encInstrs
        rw [appendAssoc]
        have hlenTotal : (encInstr ins ++ (encInstrs tail)).length = (encInstr ins).length + (encInstrs tail).length :=
          lenAppend (encInstr ins) (encInstrs tail)
        have hfuel1 : (encInstr ins).length ≤ k := by
          have h1 : (encInstr ins).length + (encInstrs tail).length + 1 ≤ k + 1 := by
            rw [← hlenTotal]; exact hfuel
          exact Nat.le_trans (Nat.le_add_right _ _) (Nat.le_of_succ_le_succ h1)
        have hfuel2 : (encInstrs tail).length + 1 ≤ k := by
          have h1 : (encInstr ins).length + (encInstrs tail).length ≤ k := by
            rw [← hlenTotal]; exact Nat.le_of_succ_le_succ hfuel
          have hpos : 1 ≤ (encInstr ins).length := encInstr_nonempty ins
          have h2 : 1 + (encInstrs tail).length ≤ (encInstr ins).length + (encInstrs tail).length :=
            Nat.add_le_add_right hpos (encInstrs tail).length
          rw [Nat.add_comm 1] at h2
          exact Nat.le_trans h2 h1
        have hone := decodeOneInstr_encInstr ins stopTag (encInstrs tail ++ (stopTag :: rest)) k hstop hwf.1 hfuel1
        -- Unfold `decodeInstrBlock (k+1)` on the head line of `encInstr ins`
        cases hinsLines : encInstr ins with
        | nil =>
          have hp := encInstr_nonempty ins
          rw [hinsLines] at hp
          exact False.elim (Nat.lt_irrefl 0 hp)
        | cons hd tl =>
          rw [hinsLines] at hone
          change decodeInstrBlock (k + 1) stopTag (hd :: (tl ++ (encInstrs tail ++ (stopTag :: rest)))) acc = _
          unfold decodeInstrBlock
          dsimp only
          rw [hone.1, ite_false_eq]
          rw [hone.2]
          dsimp only
          rw [decodeInstrBlock_encInstrs tail stopTag rest (ins :: acc) k hstop hwf.2 hfuel2]
          rw [reverse_cons, appendAssoc]
          rfl

  private theorem decodeOneInstr_encInstr (ins : Instr) (stopTag : String)
      (rest : List String) (fuel : Nat)
      (hstop : IsStopTag stopTag)
      (hwf : WellFormedInstr ins)
      (hfuel : (encInstr ins).length ≤ fuel) :
      match encInstr ins with
      | [] => True
      | hd :: tl =>
        strEq hd stopTag = false ∧
        decodeOneInstr fuel hd (tl ++ rest) = .ok (ins, rest) := by
    match ins with
    | .iPushCount c =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        have hne := prefix3_ne_all_fixed "PC " (natToText c.val) (by decide)
          (by decide) (by decide) (Or.inr (by decide)) (Or.inr (by decide)) (Or.inr (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "PC " (natToText c.val)) rest = _
        rw [decodeOneInstr_prefix_dispatch "PC " (natToText c.val) rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        rw [tag2_strApp 'P' 'C' (natToText c.val) (by decide) (by decide) (isAscii_of_safeWord (natToText_isSafeWord c))]
        rw [splitSpaces_two "PC" (natToText c.val)
            ⟨['P','C'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩
            (natToText_isSafeWord c)]
        change (match parsePosCountText (natToText c.val) with
                | Except.error e => Except.error e
                | Except.ok c' => Except.ok (Instr.iPushCount c', rest)) = _
        rw [parsePosCountText_natToText c]
    | .iPushPart p =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        let cN : Count := ⟨p.numerator, p.positive⟩
        let cD : Count := ⟨p.denominator, denominatorPositive p⟩
        let tail := strApp (natToText p.numerator) (strApp " " (natToText p.denominator))
        have hne := prefix3_ne_all_fixed "PP " tail (by decide)
          (by decide) (by decide) (Or.inr (by decide)) (Or.inr (by decide)) (Or.inr (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "PP " tail) rest = _
        rw [decodeOneInstr_prefix_dispatch "PP " tail rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        have htailAsc : IsAsciiText tail :=
          isAscii_strApp (isAscii_of_safeWord (natToText_isSafeWord cN))
            (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩ (isAscii_of_safeWord (natToText_isSafeWord cD)))
        rw [tag2_strApp 'P' 'P' tail (by decide) (by decide) htailAsc]
        rw [splitSpaces_three "PP" (natToText p.numerator) (natToText p.denominator)
            ⟨['P','P'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩
            (natToText_isSafeWord cN) (natToText_isSafeWord cD)]
        change (match parsePosCountText (natToText cN.val) with
                | Except.error e => Except.error e
                | Except.ok n =>
                  match parsePosCountText (natToText cD.val) with
                  | Except.error e => Except.error e
                  | Except.ok d =>
                    match partFromCounts n d with
                    | Except.error e => Except.error e
                    | Except.ok p' => Except.ok (Instr.iPushPart p', rest)) = _
        rw [parsePosCountText_natToText cN, parsePosCountText_natToText cD]
        dsimp only
        rw [partFromCounts_exact p]
    | .iPushRatio r =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        let cN : Count := ⟨r.numerator, r.positive⟩
        let cD : Count := ⟨r.denominator, Nat.pos_of_ne_zero r.denominatorNonzero⟩
        let tail := strApp (natToText r.numerator) (strApp " " (natToText r.denominator))
        have hne := prefix3_ne_all_fixed "PR " tail (by decide)
          (by decide) (by decide) (Or.inr (by decide)) (Or.inr (by decide)) (Or.inr (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "PR " tail) rest = _
        rw [decodeOneInstr_prefix_dispatch "PR " tail rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        have htailAsc : IsAsciiText tail :=
          isAscii_strApp (isAscii_of_safeWord (natToText_isSafeWord cN))
            (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩ (isAscii_of_safeWord (natToText_isSafeWord cD)))
        rw [tag2_strApp 'P' 'R' tail (by decide) (by decide) htailAsc]
        rw [splitSpaces_three "PR" (natToText r.numerator) (natToText r.denominator)
            ⟨['P','R'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩
            (natToText_isSafeWord cN) (natToText_isSafeWord cD)]
        change (match parsePosCountText (natToText cN.val) with
                | Except.error e => Except.error e
                | Except.ok n =>
                  match parsePosCountText (natToText cD.val) with
                  | Except.error e => Except.error e
                  | Except.ok d => Except.ok (Instr.iPushRatio (ratioFromCounts n d), rest)) = _
        rw [parsePosCountText_natToText cN, parsePosCountText_natToText cD]
        dsimp only
        rw [ratioFromCounts_exact r]
    | .iPushEmptyOne =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "PE" stopTag hstop rfl rfl rfl, rfl⟩
    | .iPushBool true =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "PB T" stopTag hstop rfl rfl rfl, rfl⟩
    | .iPushBool false =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "PB F" stopTag hstop rfl rfl rfl, rfl⟩
    | .iPushText s =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        have hne := prefix3_ne_all_fixed "PT " (encodeEscapedText s) (by decide)
          (by decide) (by decide) (Or.inr (by decide)) (Or.inr (by decide)) (Or.inr (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "PT " (encodeEscapedText s)) rest = _
        rw [decodeOneInstr_prefix_dispatch "PT " (encodeEscapedText s) rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        obtain ⟨args, hsp⟩ := splitSpaces_PT_head s hwf
        rw [hsp]
        change (match parsePTLine (strApp "PT " (encodeEscapedText s)) with
                | Except.error e => Except.error e
                | Except.ok txt => Except.ok (Instr.iPushText txt, rest)) = _
        rw [parsePTLine_encodeEscapedText s hwf]
    | .iPushEmptyList =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "PL" stopTag hstop rfl rfl rfl, rfl⟩
    | .iLoadVar v =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        have hne := prefix3_ne_all_fixed "LV " v (by decide)
          (by decide) (by decide) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inr (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "LV " v) rest = _
        rw [decodeOneInstr_prefix_dispatch "LV " v rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        rw [tag2_strApp 'L' 'V' v (by decide) (by decide) (isAscii_of_safeWord hwf)]
        rw [splitSpaces_two "LV" v
            ⟨['L','V'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩ hwf]
        rfl
    | .iUnOp op =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        have hne := prefix3_ne_all_fixed "UO " (unOpTag op) (by decide)
          (by decide) (by decide) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "UO " (unOpTag op)) rest = _
        rw [decodeOneInstr_prefix_dispatch "UO " (unOpTag op) rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        rw [tag2_strApp 'U' 'O' (unOpTag op) (by decide) (by decide) (isAscii_of_safeWord (unOpTag_isSafeWord op))]
        rw [splitSpaces_two "UO" (unOpTag op)
            ⟨['U','O'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩
            (unOpTag_isSafeWord op)]
        change (match parseUnOpTag (unOpTag op) with
                | Except.error e => Except.error e
                | Except.ok op' => Except.ok (Instr.iUnOp op', rest)) = _
        rw [unOpTag_roundtrip op]
    | .iBinOp op =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        have hne := prefix3_ne_all_fixed "BO " (binOpTag op) (by decide)
          (by decide) (by decide) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "BO " (binOpTag op)) rest = _
        rw [decodeOneInstr_prefix_dispatch "BO " (binOpTag op) rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        rw [tag2_strApp 'B' 'O' (binOpTag op) (by decide) (by decide) (isAscii_of_safeWord (binOpTag_isSafeWord op))]
        rw [splitSpaces_two "BO" (binOpTag op)
            ⟨['B','O'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩
            (binOpTag_isSafeWord op)]
        change (match parseBinOpTag (binOpTag op) with
                | Except.error e => Except.error e
                | Except.ok op' => Except.ok (Instr.iBinOp op', rest)) = _
        rw [binOpTag_roundtrip op]
    | .iListSet =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "LS" stopTag hstop rfl rfl rfl, rfl⟩
    | .iTextSlice =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "TS" stopTag hstop rfl rfl rfl, rfl⟩
    | .iMakeRecord rname fields =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
      | succ k =>
        unfold encInstr at hfuel
        unfold encInstr
        have hne := prefix3_ne_all_fixed "MR " rname (by decide)
          (by decide) (by decide) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        rw [listAppend_eq]
        rw [decodeOneInstr_prefix_dispatch "MR " rname ((encFields fields ++ ["END"]) ++ rest) k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        rw [tag2_strApp 'M' 'R' rname (by decide) (by decide) (isAscii_of_safeWord hwf.1)]
        rw [splitSpaces_two "MR" rname
            ⟨['M','R'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩ hwf.1]
        change (match decodeFields (k + 1) ((encFields fields ++ ["END"]) ++ rest) [] with
                | Except.error e => Except.error e
                | Except.ok (fs, r1) => Except.ok (Instr.iMakeRecord rname fs, r1)) = _
        rw [appendAssoc, singleton_append]
        have hfLe : fields.length + 1 ≤ k + 1 := by
          have h1 : (encFields fields ++ ["END"]).length + 1 ≤ k + 1 := hfuel
          rw [lenAppend, encFields_length] at h1
          exact Nat.le_trans (Nat.le_succ _) h1
        rw [decodeFields_encFields fields rest [] (k + 1) hfLe hwf.2]
        rfl
    | .iGetField fname =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        have hne := prefix3_ne_all_fixed "GF " fname (by decide)
          (by decide) (by decide) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "GF " fname) rest = _
        rw [decodeOneInstr_prefix_dispatch "GF " fname rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        rw [tag2_strApp 'G' 'F' fname (by decide) (by decide) (isAscii_of_safeWord hwf)]
        rw [splitSpaces_two "GF" fname
            ⟨['G','F'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩ hwf]
        rfl
    | .iMakeChoice cname vname arity =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        let tail := strApp cname (strApp " " (strApp vname (strApp " " (encodeArity arity))))
        have hne := prefix3_ne_all_fixed "MC " tail (by decide)
          (by decide) (by decide) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "MC " tail) rest = _
        rw [decodeOneInstr_prefix_dispatch "MC " tail rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        cases arity with
        | zero =>
          have htailAsc : IsAsciiText tail :=
            isAscii_strApp (isAscii_of_safeWord hwf.1)
              (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩
                (isAscii_strApp (isAscii_of_safeWord hwf.2)
                  (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩
                    ⟨['E','M','P','T','Y'], rfl, by repeat' (first | decide | trivial | apply And.intro)⟩)))
          rw [tag2_strApp 'M' 'C' tail (by decide) (by decide) htailAsc]
          have hsp4 : splitSpaces (strApp (String.ofList ['M', 'C']) (strApp " " tail)) = ["MC", cname, vname, "EMPTY"] :=
            splitSpaces_four "MC" cname vname "EMPTY"
              ⟨['M','C'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩
              hwf.1 hwf.2
              ⟨['E','M','P','T','Y'], rfl, cons_ne_nil _ _, by repeat' (first | decide | trivial | apply And.intro)⟩
          rw [hsp4]
          rfl
        | succ m =>
          let cnt : Count := ⟨m + 1, Nat.zero_lt_succ m⟩
          have harEq : encodeArity (m + 1) = strApp "N" (strApp " " (natToText (m + 1))) := by
            unfold encodeArity
            obtain ⟨cs, hcs, _, _⟩ := natToText_isSafeWord cnt
            change strApp (String.ofList ['N', ' ']) (natToText cnt.val) =
                   strApp (String.ofList ['N']) (strApp (String.ofList [' ']) (natToText cnt.val))
            rw [hcs, strApp_ofList, strApp_ofList, strApp_ofList]
            rfl
          have harAsc : IsAsciiText (encodeArity (m + 1)) := by
            rw [harEq]
            exact isAscii_strApp ⟨['N'], rfl, ⟨by decide, trivial⟩⟩
              (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩ (isAscii_of_safeWord (natToText_isSafeWord cnt)))
          have htailAsc : IsAsciiText tail :=
            isAscii_strApp (isAscii_of_safeWord hwf.1)
              (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩
                (isAscii_strApp (isAscii_of_safeWord hwf.2)
                  (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩ harAsc)))
          rw [tag2_strApp 'M' 'C' tail (by decide) (by decide) htailAsc]
          have hsp5 : splitSpaces (strApp (String.ofList ['M', 'C']) (strApp " " tail)) = ["MC", cname, vname, "N", natToText (m + 1)] := by
            change splitSpaces (strApp "MC" (strApp " " (strApp cname (strApp " " (strApp vname (strApp " " (encodeArity (m + 1)))))))) = _
            rw [harEq]
            exact splitSpaces_five "MC" cname vname "N" (natToText (m + 1))
              ⟨['M','C'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩
              hwf.1 hwf.2
              ⟨['N'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, trivial⟩⟩
              (natToText_isSafeWord cnt)
          rw [hsp5]
          change (match parseArityTokens ["N", natToText (m + 1)] with
                  | Except.error e => Except.error e
                  | Except.ok ar => Except.ok (Instr.iMakeChoice cname vname ar, rest)) = _
          have har : parseArityTokens ["N", natToText (m + 1)] = Except.ok (m + 1) := by
            change (match parsePosCountText (natToText cnt.val) with
                    | Except.error e => Except.error e
                    | Except.ok c' => Except.ok c'.val) = Except.ok (m + 1)
            rw [parsePosCountText_natToText cnt]
          rw [har]
    | .iCall fname arity =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        let tail := strApp fname (strApp " " (encodeArity arity))
        have hne := prefix3_ne_all_fixed "CL " tail (by decide)
          (by decide) (by decide) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inr (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "CL " tail) rest = _
        rw [decodeOneInstr_prefix_dispatch "CL " tail rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        cases arity with
        | zero =>
          have htailAsc : IsAsciiText tail :=
            isAscii_strApp (isAscii_of_safeWord hwf)
              (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩
                ⟨['E','M','P','T','Y'], rfl, by repeat' (first | decide | trivial | apply And.intro)⟩)
          rw [tag2_strApp 'C' 'L' tail (by decide) (by decide) htailAsc]
          have hsp3 : splitSpaces (strApp (String.ofList ['C', 'L']) (strApp " " tail)) = ["CL", fname, "EMPTY"] :=
            splitSpaces_three "CL" fname "EMPTY"
              ⟨['C','L'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩
              hwf
              ⟨['E','M','P','T','Y'], rfl, cons_ne_nil _ _, by repeat' (first | decide | trivial | apply And.intro)⟩
          rw [hsp3]
          rfl
        | succ m =>
          let cnt : Count := ⟨m + 1, Nat.zero_lt_succ m⟩
          have harEq : encodeArity (m + 1) = strApp "N" (strApp " " (natToText (m + 1))) := by
            unfold encodeArity
            obtain ⟨cs, hcs, _, _⟩ := natToText_isSafeWord cnt
            change strApp (String.ofList ['N', ' ']) (natToText cnt.val) =
                   strApp (String.ofList ['N']) (strApp (String.ofList [' ']) (natToText cnt.val))
            rw [hcs, strApp_ofList, strApp_ofList, strApp_ofList]
            rfl
          have harAsc : IsAsciiText (encodeArity (m + 1)) := by
            rw [harEq]
            exact isAscii_strApp ⟨['N'], rfl, ⟨by decide, trivial⟩⟩
              (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩ (isAscii_of_safeWord (natToText_isSafeWord cnt)))
          have htailAsc : IsAsciiText tail :=
            isAscii_strApp (isAscii_of_safeWord hwf)
              (isAscii_strApp ⟨[' '], rfl, ⟨by decide, trivial⟩⟩ harAsc)
          rw [tag2_strApp 'C' 'L' tail (by decide) (by decide) htailAsc]
          have hsp4 : splitSpaces (strApp (String.ofList ['C', 'L']) (strApp " " tail)) = ["CL", fname, "N", natToText (m + 1)] := by
            change splitSpaces (strApp "CL" (strApp " " (strApp fname (strApp " " (encodeArity (m + 1)))))) = _
            rw [harEq]
            exact splitSpaces_four "CL" fname "N" (natToText (m + 1))
              ⟨['C','L'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩
              hwf
              ⟨['N'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, trivial⟩⟩
              (natToText_isSafeWord cnt)
          rw [hsp4]
          change (match parseArityTokens ["N", natToText (m + 1)] with
                  | Except.error e => Except.error e
                  | Except.ok ar => Except.ok (Instr.iCall fname ar, rest)) = _
          have har : parseArityTokens ["N", natToText (m + 1)] = Except.ok (m + 1) := by
            change (match parsePosCountText (natToText cnt.val) with
                    | Except.error e => Except.error e
                    | Except.ok c' => Except.ok c'.val) = Except.ok (m + 1)
            rw [parsePosCountText_natToText cnt]
          rw [har]
    | .iReadLine =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "RL" stopTag hstop rfl rfl rfl, rfl⟩
    | .iReadSource =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "RS" stopTag hstop rfl rfl rfl, rfl⟩
    | .iLetVar v =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        have hne := prefix3_ne_all_fixed "LT " v (by decide)
          (by decide) (by decide) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inr (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "LT " v) rest = _
        rw [decodeOneInstr_prefix_dispatch "LT " v rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        rw [tag2_strApp 'L' 'T' v (by decide) (by decide) (isAscii_of_safeWord hwf)]
        rw [splitSpaces_two "LT" v
            ⟨['L','T'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩ hwf]
        rfl
    | .iSetVar v =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encInstr
        dsimp only
        have hne := prefix3_ne_all_fixed "ST " v (by decide)
          (by decide) (by decide) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
          (Or.inr (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide)) (Or.inl (by decide))
        refine ⟨hne.1 stopTag hstop, ?_⟩
        change decodeOneInstr (k + 1) (strApp "ST " v) rest = _
        rw [decodeOneInstr_prefix_dispatch "ST " v rest k (by decide)
            hne.2.1 hne.2.2.1 hne.2.2.2.1 hne.2.2.2.2.1 hne.2.2.2.2.2.1 hne.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.1
            hne.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.1 hne.2.2.2.2.2.2.2.2.2.2.2.2.2]
        rw [tag2_strApp 'S' 'T' v (by decide) (by decide) (isAscii_of_safeWord hwf)]
        rw [splitSpaces_two "ST" v
            ⟨['S','T'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩ hwf]
        rfl
    | .iSay =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "SY" stopTag hstop rfl rfl rfl, rfl⟩
    | .iReturn =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k => exact ⟨fixedTag_ne_stop "RT" stopTag hstop rfl rfl rfl, rfl⟩
    | .iIf tb eb =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
      | succ k =>
        unfold encInstr at hfuel
        unfold encInstr
        refine ⟨fixedTag_ne_stop "IF" stopTag hstop rfl rfl rfl, ?_⟩
        change (match decodeInstrBlock k "ELSE" ((encInstrs tb ++ ("ELSE" :: encInstrs eb ++ ["END"])) ++ rest) [] with
                | Except.error e => Except.error e
                | Except.ok (tb', r1) =>
                  match decodeInstrBlock k "END" r1 [] with
                  | Except.error e => Except.error e
                  | Except.ok (eb', r2) => Except.ok (Instr.iIf tb' eb', r2)) = _
        rw [appendAssoc, cons_append, cons_append]
        have hlenIf : ("IF" :: encInstrs tb ++ ("ELSE" :: encInstrs eb ++ ["END"])).length =
            (encInstrs tb).length + (encInstrs eb).length + 3 := by
          change (encInstrs tb ++ ("ELSE" :: encInstrs eb ++ ["END"])).length + 1 = _
          rw [lenAppend]
          change (encInstrs tb).length + ((encInstrs eb ++ ["END"]).length + 1) + 1 = _
          rw [lenAppend]
          change (encInstrs tb).length + ((encInstrs eb).length + 1 + 1) + 1 = _
          rw [Nat.add_assoc (encInstrs eb).length, ← Nat.add_assoc (encInstrs tb).length, Nat.add_assoc]
        rw [hlenIf] at hfuel
        have hftb : (encInstrs tb).length + 1 ≤ k := by
          have h1 : (encInstrs tb).length + 2 ≤ (encInstrs tb).length + (encInstrs eb).length + 2 :=
            Nat.add_le_add_right (Nat.le_add_right _ _) 2
          exact Nat.le_trans (Nat.le_succ _) (Nat.le_trans h1 (Nat.le_of_succ_le_succ hfuel))
        have hfeb : (encInstrs eb).length + 1 ≤ k := by
          have h1 : (encInstrs eb).length + 2 ≤ (encInstrs tb).length + (encInstrs eb).length + 2 :=
            Nat.add_le_add_right (Nat.le_add_left _ _) 2
          exact Nat.le_trans (Nat.le_succ _) (Nat.le_trans h1 (Nat.le_of_succ_le_succ hfuel))
        have hr1 := decodeInstrBlock_encInstrs tb "ELSE" ((encInstrs eb ++ ["END"]) ++ rest) [] k (Or.inr (Or.inl rfl)) hwf.1 hftb
        rw [hr1]
        dsimp only
        rw [appendAssoc, singleton_append]
        have hr2 := decodeInstrBlock_encInstrs eb "END" rest [] k (Or.inl rfl) hwf.2 hfeb
        rw [hr2]
        rfl
    | .iWhile cb bb =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
      | succ k =>
        unfold encInstr at hfuel
        unfold encInstr
        refine ⟨fixedTag_ne_stop "WH" stopTag hstop rfl rfl rfl, ?_⟩
        change (match decodeInstrBlock k "DO" ((encInstrs cb ++ ("DO" :: encInstrs bb ++ ["END"])) ++ rest) [] with
                | Except.error e => Except.error e
                | Except.ok (cb', r1) =>
                  match decodeInstrBlock k "END" r1 [] with
                  | Except.error e => Except.error e
                  | Except.ok (bb', r2) => Except.ok (Instr.iWhile cb' bb', r2)) = _
        rw [appendAssoc, cons_append, cons_append]
        have hlenWh : ("WH" :: encInstrs cb ++ ("DO" :: encInstrs bb ++ ["END"])).length =
            (encInstrs cb).length + (encInstrs bb).length + 3 := by
          change (encInstrs cb ++ ("DO" :: encInstrs bb ++ ["END"])).length + 1 = _
          rw [lenAppend]
          change (encInstrs cb).length + ((encInstrs bb ++ ["END"]).length + 1) + 1 = _
          rw [lenAppend]
          change (encInstrs cb).length + ((encInstrs bb).length + 1 + 1) + 1 = _
          rw [Nat.add_assoc (encInstrs bb).length, ← Nat.add_assoc (encInstrs cb).length, Nat.add_assoc]
        rw [hlenWh] at hfuel
        have hfcb : (encInstrs cb).length + 1 ≤ k := by
          have h1 : (encInstrs cb).length + 2 ≤ (encInstrs cb).length + (encInstrs bb).length + 2 :=
            Nat.add_le_add_right (Nat.le_add_right _ _) 2
          exact Nat.le_trans (Nat.le_succ _) (Nat.le_trans h1 (Nat.le_of_succ_le_succ hfuel))
        have hfbb : (encInstrs bb).length + 1 ≤ k := by
          have h1 : (encInstrs bb).length + 2 ≤ (encInstrs cb).length + (encInstrs bb).length + 2 :=
            Nat.add_le_add_right (Nat.le_add_left _ _) 2
          exact Nat.le_trans (Nat.le_succ _) (Nat.le_trans h1 (Nat.le_of_succ_le_succ hfuel))
        have hr1 := decodeInstrBlock_encInstrs cb "DO" ((encInstrs bb ++ ["END"]) ++ rest) [] k (Or.inr (Or.inr rfl)) hwf.1 hfcb
        rw [hr1]
        dsimp only
        rw [appendAssoc, singleton_append]
        have hr2 := decodeInstrBlock_encInstrs bb "END" rest [] k (Or.inl rfl) hwf.2 hfbb
        rw [hr2]
        rfl
    | .iCheck arms =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
      | succ k =>
        unfold encInstr at hfuel
        unfold encInstr
        refine ⟨fixedTag_ne_stop "CK" stopTag hstop rfl rfl rfl, ?_⟩
        change (match decodeCheckArms k ((encArms arms ++ ["END"]) ++ rest) [] with
                | Except.error e => Except.error e
                | Except.ok (arms', r1) => Except.ok (Instr.iCheck arms', r1)) = _
        rw [appendAssoc, singleton_append]
        have hfar : (encArms arms).length + 1 ≤ k := by
          have h1 : (encArms arms ++ ["END"]).length + 1 ≤ k + 1 := hfuel
          rw [lenAppend] at h1
          exact Nat.le_of_succ_le_succ h1
        rw [decodeCheckArms_encArms arms rest [] k hwf hfar]
        rfl

  private theorem decodeCheckArms_encArms (arms : List (String × List String × List Instr))
      (rest : List String) (acc : List (String × List String × List Instr)) (fuel : Nat)
      (hwf : WellFormedArms arms) (hfuel : (encArms arms).length + 1 ≤ fuel) :
      decodeCheckArms fuel (encArms arms ++ ("END" :: rest)) acc =
      .ok (acc.reverse ++ arms, rest) := by
    match arms with
    | [] =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
      | succ k =>
        unfold encArms decodeCheckArms
        change (if strEq "END" "END" = true then Except.ok (acc.reverse, rest) else _) = Except.ok (acc.reverse ++ [], rest)
        rw [strEq_refl_val, ite_true_eq, appendNil]
    | (vname, binders, body) :: tail =>
      cases fuel with
      | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
      | succ k =>
        unfold encArms at hfuel
        unfold encArms decodeCheckArms
        rw [appendAssoc]
        have hne : strEq (strApp "ARM " vname) "END" = false :=
          prefix_ne_tag "ARM " vname "END" (by decide) (by decide) (Or.inl (by decide))
        change (if strEq (strApp "ARM " vname) "END" = true then _ else _) = _
        rw [hne, ite_false_eq]
        have hsp : splitSpaces (strApp "ARM " vname) = ["ARM", vname] := by
          have heq : strApp "ARM " vname = strApp "ARM" (strApp " " vname) := by
            obtain ⟨cv, rfl, _, _⟩ := hwf.1
            change strApp (String.ofList ['A', 'R', 'M', ' ']) (String.ofList cv) =
                   strApp (String.ofList ['A', 'R', 'M']) (strApp (String.ofList [' ']) (String.ofList cv))
            rw [strApp_ofList, strApp_ofList, strApp_ofList]
            rfl
          rw [heq]
          exact splitSpaces_two "ARM" vname
            ⟨['A','R','M'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩⟩ hwf.1
        rw [hsp]
        dsimp only
        rw [strEq_refl_val, ite_true_eq, listAppend_eq, listAppend_eq, appendAssoc]
        have harmLen : ((strApp "ARM " vname :: encBinders binders ++ ("DO" :: encInstrs body ++ ["END"])) ++ encArms tail).length =
            binders.length + (encInstrs body).length + (encArms tail).length + 3 := by
          rw [lenAppend]
          change (encBinders binders ++ ("DO" :: encInstrs body ++ ["END"])).length + 1 + (encArms tail).length = _
          rw [lenAppend, encBinders_length]
          change binders.length + ((encInstrs body ++ ["END"]).length + 1) + 1 + (encArms tail).length = _
          rw [lenAppend]
          change binders.length + ((encInstrs body).length + 1 + 1) + 1 + (encArms tail).length = _
          rw [Nat.add_assoc binders.length, Nat.add_assoc binders.length,
              Nat.add_right_comm _ 3 (encArms tail).length, Nat.add_assoc binders.length, ← Nat.add_assoc]
        rw [harmLen] at hfuel
        have hfb : binders.length + 1 ≤ k + 1 := by
          have h1 : binders.length + 3 ≤ binders.length + (encInstrs body).length + (encArms tail).length + 3 :=
            Nat.add_le_add_right (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)) 3
          exact Nat.le_trans (Nat.le_trans (Nat.le_succ _) (Nat.le_succ _)) (Nat.le_trans h1 (Nat.le_trans (Nat.le_of_succ_le_succ hfuel) (Nat.le_succ k)))
        have hfi : (encInstrs body).length + 1 ≤ k := by
          have h1 : (encInstrs body).length + 3 ≤ binders.length + (encInstrs body).length + (encArms tail).length + 3 :=
            Nat.add_le_add_right (Nat.le_trans (Nat.le_add_left _ _) (Nat.le_add_right _ _)) 3
          exact Nat.le_trans (Nat.le_trans (Nat.le_succ _) (Nat.le_succ _)) (Nat.le_trans h1 (Nat.le_of_succ_le_succ hfuel))
        have hft : (encArms tail).length + 1 ≤ k := by
          have h1 : (encArms tail).length + 3 ≤ binders.length + (encInstrs body).length + (encArms tail).length + 3 :=
            Nat.add_le_add_right (Nat.le_add_left _ _) 3
          exact Nat.le_trans (Nat.le_trans (Nat.le_succ _) (Nat.le_succ _)) (Nat.le_trans h1 (Nat.le_of_succ_le_succ hfuel))
        rw [show ("DO" :: encInstrs body ++ ["END"]) ++ (encArms tail ++ ("END" :: rest)) =
                "DO" :: ((encInstrs body ++ ["END"]) ++ (encArms tail ++ ("END" :: rest))) from rfl]
        rw [decodeBinders_encBinders binders ((encInstrs body ++ ["END"]) ++ (encArms tail ++ ("END" :: rest))) [] (k + 1) hfb hwf.2.1]
        dsimp only
        rw [appendAssoc, singleton_append]
        rw [decodeInstrBlock_encInstrs body "END" (encArms tail ++ ("END" :: rest)) [] k (Or.inl rfl) hwf.2.2.1 hfi]
        dsimp only
        rw [nil_reverse_append, nil_reverse_append]
        rw [decodeCheckArms_encArms tail rest ((vname, binders, body) :: acc) k hwf.2.2.2 hft]
        rw [reverse_cons, appendAssoc]
        rfl
end

private theorem decodeVMFns_encVMFns (fns : List VMFn) (acc : List VMFn) (fuel : Nat)
    (hwf : WellFormedVMFns fns) (hfuel : (encVMFns fns).length + 1 ≤ fuel) :
    decodeVMFns fuel (encVMFns fns ++ ["HALT"]) acc = .ok (acc.reverse ++ fns) := by
  induction fns generalizing acc fuel with
  | nil =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero 0 hfuel)
    | succ k =>
      unfold encVMFns decodeVMFns
      change (if strEq "HALT" "HALT" = true then Except.ok acc.reverse else _) = Except.ok (acc.reverse ++ [])
      rw [strEq_refl_val, ite_true_eq, appendNil]
  | cons f tail ih =>
    cases fuel with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hfuel)
    | succ k =>
      unfold encVMFns at hfuel
      unfold encVMFns encVMFn decodeVMFns
      rw [appendAssoc]
      have hne : strEq (strApp "FN " f.name) "HALT" = false :=
        prefix_ne_tag "FN " f.name "HALT" (by decide) (by decide) (Or.inl (by decide))
      change (if strEq (strApp "FN " f.name) "HALT" = true then _ else _) = _
      rw [hne, ite_false_eq]
      have hsp : splitSpaces (strApp "FN " f.name) = ["FN", f.name] := by
        rw [tag2_strApp 'F' 'N' f.name (by decide) (by decide) (isAscii_of_safeWord hwf.1.1)]
        exact splitSpaces_two "FN" f.name
          ⟨['F','N'], rfl, cons_ne_nil _ _, ⟨by decide, by decide, ⟨by decide, by decide, trivial⟩⟩⟩ hwf.1.1
      rw [hsp]
      dsimp only
      rw [strEq_refl_val, ite_true_eq, listAppend_eq, listAppend_eq, appendAssoc]
      have hfnLen : (encVMFn f ++ encVMFns tail).length =
          f.params.length + (encInstrs f.body).length + (encVMFns tail).length + 3 := by
        rw [lenAppend]
        unfold encVMFn
        change (encParams f.params ++ ("DO" :: encInstrs f.body ++ ["END"])).length + 1 + (encVMFns tail).length = _
        rw [lenAppend, encParams_length]
        change f.params.length + ((encInstrs f.body ++ ["END"]).length + 1) + 1 + (encVMFns tail).length = _
        rw [lenAppend]
        change f.params.length + ((encInstrs f.body).length + 1 + 1) + 1 + (encVMFns tail).length = _
        rw [Nat.add_assoc f.params.length, Nat.add_assoc f.params.length,
            Nat.add_right_comm _ 3 (encVMFns tail).length, Nat.add_assoc f.params.length, ← Nat.add_assoc]
      rw [hfnLen] at hfuel
      have hfp : f.params.length + 1 ≤ k + 1 := by
        have h1 : f.params.length + 3 ≤ f.params.length + (encInstrs f.body).length + (encVMFns tail).length + 3 :=
          Nat.add_le_add_right (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)) 3
        exact Nat.le_trans (Nat.le_trans (Nat.le_succ _) (Nat.le_succ _)) (Nat.le_trans h1 (Nat.le_trans (Nat.le_of_succ_le_succ hfuel) (Nat.le_succ k)))
      have hfb : (encInstrs f.body).length + 1 ≤ k + 1 := by
        have h1 : (encInstrs f.body).length + 3 ≤ f.params.length + (encInstrs f.body).length + (encVMFns tail).length + 3 :=
          Nat.add_le_add_right (Nat.le_trans (Nat.le_add_left _ _) (Nat.le_add_right _ _)) 3
        exact Nat.le_trans (Nat.le_trans (Nat.le_succ _) (Nat.le_succ _)) (Nat.le_trans h1 (Nat.le_trans (Nat.le_of_succ_le_succ hfuel) (Nat.le_succ k)))
      have hft : (encVMFns tail).length + 1 ≤ k := by
        have h1 : (encVMFns tail).length + 3 ≤ f.params.length + (encInstrs f.body).length + (encVMFns tail).length + 3 :=
          Nat.add_le_add_right (Nat.le_add_left _ _) 3
        exact Nat.le_trans (Nat.le_trans (Nat.le_succ _) (Nat.le_succ _)) (Nat.le_trans h1 (Nat.le_of_succ_le_succ hfuel))
      rw [show ("DO" :: encInstrs f.body ++ ["END"]) ++ (encVMFns tail ++ ["HALT"]) =
              "DO" :: ((encInstrs f.body ++ ["END"]) ++ (encVMFns tail ++ ["HALT"])) from rfl]
      rw [decodeParams_encParams f.params ((encInstrs f.body ++ ["END"]) ++ (encVMFns tail ++ ["HALT"])) [] (k + 1) hfp hwf.1.2.1]
      dsimp only
      rw [appendAssoc, singleton_append]
      rw [decodeInstrBlock_encInstrs f.body "END" (encVMFns tail ++ ["HALT"]) [] (k + 1) (Or.inl rfl) hwf.1.2.2 hfb]
      dsimp only
      rw [nil_reverse_append, nil_reverse_append]
      have hfEq : VMFn.mk f.name f.params f.body = f := by cases f; rfl
      rw [hfEq]
      rw [ih (f :: acc) k hwf.2 hft, reverse_cons, appendAssoc]
      rfl

/-! ### 9. Main Universal Bytecode Codec Round-Trip Theorem -/

/--
**Universal Prefix-Free Bytecode Codec Round-Trip (Zero Axioms)**:
For EVERY well-formed `VMProgram` `p` (arbitrary functions, parameters, nested `If`/`While`/`Check`,
positive `Count`s, exact reduced `Part`s and `Ratio`s, and ASCII `Text` literals),
serializing `p` via `encodeLines` and decoding via `decodeLines` recovers `p` identically.
-/
theorem decodeLines_encodeLines_universal (p : VMProgram) (hwf : WellFormedVMProgram p) :
    decodeLines (encodeLines p) = .ok p := by
  rw [encodeLines_eq]
  unfold decodeLines
  dsimp only
  have hfuel : (encVMFns p.functions).length + 1 ≤ ("SFTBC 1" :: (encVMFns p.functions ++ ["HALT"])).length + 4 := by
    change (encVMFns p.functions).length + 1 ≤ (encVMFns p.functions ++ ["HALT"]).length + 1 + 4
    rw [lenAppend]
    exact Nat.le_trans (Nat.le_add_right _ 1) (Nat.le_add_right _ 4)
  rw [decodeVMFns_encVMFns p.functions [] _ hwf hfuel]
  cases p
  rfl

/-- Combined End-to-End Universal Execution Theorem:
    Encoding any well-formed compiled FoldProse `Program` to prefix-free `.sftbc` lines,
    decoding it back, and running the `SFT-VM` yields the EXACT source semantics `evalProgram`. -/
theorem compile_encode_decode_run_sound (p : Program) (fuel : Nat) (io : IOState)
    (hwf : WellFormedVMProgram (compileProgram p)) :
    (match decodeLines (encodeLines (compileProgram p)) with
     | .error e => .error e
     | .ok vmp => runVM vmp fuel io) = evalProgram p fuel io := by
  rw [decodeLines_encodeLines_universal (compileProgram p) hwf]
  exact Soundness.compileProgram_sound p fuel io

end SFT.Applications.FoldProse.CodecSoundness
