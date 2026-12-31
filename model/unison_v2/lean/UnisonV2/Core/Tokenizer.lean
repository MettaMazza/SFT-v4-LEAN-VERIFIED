import UnisonV2.Core.DyadicCarrier

/-!
# UNISON-02 Core: Pure-Integer Embedding-Aware MDL Tokenizer & Structural Framing

Zero-axiom constructive Lean 4.35.0 proofs:
- Disjoint sum-type `Symbol` separating byte payloads, structural framing (`<Username>:`,
  `Unison:`, `<think>`, `</think>`, `<|eos|>`), and merged token IDs (zero spoofing).
- Fixed-width `c`-bit binary wire codewords with provable `prefixFree` / unique concatenation parse.
- Deterministic BPE merge-order replay `encodeMerges` with universal lossless section theorem
  `decodeMerges merges (encodeMerges merges xs) = xs` (no `<unk>`, zero information loss).
- Pure-integer embedding-aware MDL merge admission (`2 * c + d * (B + 1) < f * c`, zero `log2`)
  with strict `Nat` descent and finite termination.
-/

namespace UnisonV2.Core.Tokenizer

open UnisonV2.Core.DyadicCarrier

set_option genInjectivity false in
inductive FrameTag where
  | turnStart
  | speakerEnd
  | thinkOpen
  | thinkClose
  | eos

def FrameTag.beq : FrameTag → FrameTag → Bool
  | .turnStart, .turnStart => true
  | .speakerEnd, .speakerEnd => true
  | .thinkOpen, .thinkOpen => true
  | .thinkClose, .thinkClose => true
  | .eos, .eos => true
  | .turnStart, .speakerEnd => false
  | .turnStart, .thinkOpen => false
  | .turnStart, .thinkClose => false
  | .turnStart, .eos => false
  | .speakerEnd, .turnStart => false
  | .speakerEnd, .thinkOpen => false
  | .speakerEnd, .thinkClose => false
  | .speakerEnd, .eos => false
  | .thinkOpen, .turnStart => false
  | .thinkOpen, .speakerEnd => false
  | .thinkOpen, .thinkClose => false
  | .thinkOpen, .eos => false
  | .thinkClose, .turnStart => false
  | .thinkClose, .speakerEnd => false
  | .thinkClose, .thinkOpen => false
  | .thinkClose, .eos => false
  | .eos, .turnStart => false
  | .eos, .speakerEnd => false
  | .eos, .thinkOpen => false
  | .eos, .thinkClose => false

instance : BEq FrameTag := ⟨FrameTag.beq⟩

def FrameTag.code : FrameTag → Nat
  | .turnStart => 256
  | .speakerEnd => 257
  | .thinkOpen => 258
  | .thinkClose => 259
  | .eos => 260

def baseVocabSize : Nat := 261

set_option genInjectivity false in
inductive Symbol where
  | byte (b : Nat) (h : b < 256)
  | frame (f : FrameTag)
  | merged (id : Nat)

theorem Symbol.byte_ne_frame {b : Nat} {h : b < 256} {f : FrameTag} :
    Symbol.byte b h ≠ Symbol.frame f := by
  intro eq; cases eq

theorem Symbol.byte_ne_merged {b : Nat} {h : b < 256} {id : Nat} :
    Symbol.byte b h ≠ Symbol.merged id := by
  intro eq; cases eq

theorem Symbol.frame_ne_merged {f : FrameTag} {id : Nat} :
    Symbol.frame f ≠ Symbol.merged id := by
  intro eq; cases eq

def Symbol.toId : Symbol → Nat
  | .byte b _ => b
  | .frame f => f.code
  | .merged id => baseVocabSize + id

theorem Symbol.toId_byte_lt (b : Nat) (h : b < 256) : (Symbol.byte b h).toId < 256 := h

theorem Symbol.toId_frame_ge (f : FrameTag) : 256 ≤ (Symbol.frame f).toId := by
  cases f with
  | turnStart => exact Nat.le_refl 256
  | speakerEnd => exact Nat.le_succ_of_le (Nat.le_refl 256)
  | thinkOpen => exact Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 256))
  | thinkClose => exact Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 256)))
  | eos => exact Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 256))))

private theorem lt256_to_base : 256 < baseVocabSize :=
  Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 257))))

private theorem frame_code_lt_base (f : FrameTag) : f.code < baseVocabSize := by
  cases f with
  | turnStart => exact lt256_to_base
  | speakerEnd => exact Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 258)))
  | thinkOpen => exact Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl 259))
  | thinkClose => exact Nat.le_succ_of_le (Nat.le_refl 260)
  | eos => exact Nat.le_refl 261

private theorem frame_code_ne_of_lt {a b : Nat} (hLt : a < b) (hEq : a = b) : False := by
  rw [hEq] at hLt
  exact Nat.lt_irrefl b hLt

private theorem frame_code_inj (f1 f2 : FrameTag) (h : f1.code = f2.code) : f1 = f2 := by
  cases f1 <;> cases f2
  all_goals first
    | rfl
    | exact False.elim (frame_code_ne_of_lt (Nat.le_refl _) h)
    | exact False.elim (frame_code_ne_of_lt (Nat.le_succ_of_le (Nat.le_refl _)) h)
    | exact False.elim (frame_code_ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl _))) h)
    | exact False.elim (frame_code_ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl _)))) h)
    | exact False.elim (frame_code_ne_of_lt (Nat.le_refl _) h.symm)
    | exact False.elim (frame_code_ne_of_lt (Nat.le_succ_of_le (Nat.le_refl _)) h.symm)
    | exact False.elim (frame_code_ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl _))) h.symm)
    | exact False.elim (frame_code_ne_of_lt (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_succ_of_le (Nat.le_refl _)))) h.symm)

theorem Symbol.toId_merged_ge (id : Nat) : baseVocabSize ≤ (Symbol.merged id).toId :=
  Nat.le_add_right baseVocabSize id

theorem Symbol.toId_injective (x y : Symbol) (h : x.toId = y.toId) : x = y := by
  cases x with
  | byte b1 hb1 =>
    cases y with
    | byte b2 hb2 =>
      dsimp only [Symbol.toId] at h
      cases h
      rfl
    | frame f2 =>
      have hLt : b1 < 256 := hb1
      have hGe : 256 ≤ f2.code := Symbol.toId_frame_ge f2
      dsimp only [Symbol.toId] at h
      rw [h] at hLt
      exact False.elim (Nat.not_lt_of_ge hGe hLt)
    | merged id2 =>
      have hLt : b1 < baseVocabSize := Nat.lt_trans hb1 lt256_to_base
      have hGe : baseVocabSize ≤ baseVocabSize + id2 := Nat.le_add_right _ _
      dsimp only [Symbol.toId] at h
      rw [h] at hLt
      exact False.elim (Nat.not_lt_of_ge hGe hLt)
  | frame f1 =>
    cases y with
    | byte b2 hb2 =>
      have hLt : b2 < 256 := hb2
      have hGe : 256 ≤ f1.code := Symbol.toId_frame_ge f1
      dsimp only [Symbol.toId] at h
      rw [← h] at hLt
      exact False.elim (Nat.not_lt_of_ge hGe hLt)
    | frame f2 =>
      dsimp only [Symbol.toId] at h
      exact congrArg Symbol.frame (frame_code_inj f1 f2 h)
    | merged id2 =>
      dsimp only [Symbol.toId] at h
      have hGe : baseVocabSize ≤ baseVocabSize + id2 := Nat.le_add_right _ _
      have hLt : f1.code < baseVocabSize := frame_code_lt_base f1
      rw [h] at hLt
      exact False.elim (Nat.not_lt_of_ge hGe hLt)
  | merged id1 =>
    cases y with
    | byte b2 hb2 =>
      have hLt : b2 < baseVocabSize := Nat.lt_trans hb2 lt256_to_base
      have hGe : baseVocabSize ≤ baseVocabSize + id1 := Nat.le_add_right _ _
      dsimp only [Symbol.toId] at h
      rw [← h] at hLt
      exact False.elim (Nat.not_lt_of_ge hGe hLt)
    | frame f2 =>
      dsimp only [Symbol.toId] at h
      have hGe : baseVocabSize ≤ baseVocabSize + id1 := Nat.le_add_right _ _
      have hLt : f2.code < baseVocabSize := frame_code_lt_base f2
      rw [← h] at hLt
      exact False.elim (Nat.not_lt_of_ge hGe hLt)
    | merged id2 =>
      dsimp only [Symbol.toId] at h
      exact congrArg Symbol.merged (natAddLeftCancel h)

/-! ### Fixed-Width `c`-Bit Wire Codewords: Exact Prefix-Free Unique Parse -/

def encodeBits : Nat → Nat → List Bool
  | 0, _ => []
  | c + 1, n => decide (n % 2 = 1) :: encodeBits c (n / 2)

def decodeBits : List Bool → Nat
  | [] => 0
  | b :: rest => (if b then 1 else 0) + 2 * decodeBits rest

theorem encodeBits_length (c n : Nat) : (encodeBits c n).length = c := by
  induction c generalizing n with
  | zero => rfl
  | succ c ih =>
    dsimp only [encodeBits, List.length]
    exact congrArg Nat.succ (ih (n / 2))

private theorem mod2_cases (n : Nat) : n % 2 = 0 ∨ n % 2 = 1 := by
  have hLt : n % 2 < 2 := natModLt n 2 (Nat.succ_pos 1)
  cases h : n % 2 with
  | zero => exact Or.inl rfl
  | succ k =>
    rw [h] at hLt
    cases k with
    | zero => exact Or.inr rfl
    | succ k' =>
      have h2 := Nat.le_of_succ_le_succ hLt
      have h3 := Nat.le_of_succ_le_succ h2
      exact False.elim (Nat.not_succ_le_zero k' h3)

theorem decodeBits_encodeBits (c n : Nat) (hBound : n < 2 ^ c) :
    decodeBits (encodeBits c n) = n := by
  induction c generalizing n with
  | zero =>
    rw [Nat.pow_zero] at hBound
    cases n with
    | zero => rfl
    | succ k =>
      have h0 := Nat.le_of_succ_le_succ hBound
      exact False.elim (Nat.not_succ_le_zero k h0)
  | succ c ih =>
    dsimp only [encodeBits, decodeBits]
    have hDivBound : n / 2 < 2 ^ c := by
      have hDecomp := div_mod_reconstruct n 2 (Nat.succ_pos 1)
      have hMulLe : (n / 2) * 2 ≤ n := by
        have h := Nat.le_add_right ((n / 2) * 2) (n % 2)
        rw [hDecomp] at h
        exact h
      have hStrict : (n / 2) * 2 < 2 ^ c * 2 := by
        rw [← Nat.pow_succ]
        exact Nat.lt_of_le_of_lt hMulLe hBound
      by_cases hLt : n / 2 < 2 ^ c
      · exact hLt
      · have hGe : 2 ^ c ≤ n / 2 := Nat.le_of_not_gt hLt
        have hMulGe : 2 ^ c * 2 ≤ (n / 2) * 2 := Nat.mul_le_mul_right 2 hGe
        exact False.elim (Nat.not_lt_of_ge hMulGe hStrict)
    rw [ih (n / 2) hDivBound]
    have hDecomp := div_mod_reconstruct n 2 (Nat.succ_pos 1)
    rw [Nat.mul_comm (n / 2) 2] at hDecomp
    cases mod2_cases n with
    | inl h0 =>
      rw [h0] at hDecomp ⊢
      change 0 + 2 * (n / 2) = n
      rw [Nat.zero_add]
      rw [Nat.add_zero] at hDecomp
      exact hDecomp
    | inr h1 =>
      rw [h1] at hDecomp ⊢
      change 1 + 2 * (n / 2) = n
      rw [Nat.add_comm]
      exact hDecomp

def concatBits : List (List Bool) → List Bool
  | [] => []
  | w :: ws => w ++ concatBits ws

/-- Fixed-width codewords have zero proper prefixes (directly satisfying `CompressionPrefix.prefixFree`). -/
theorem fixedWidth_no_proper_prefix (c : Nat) (w1 w2 : List Bool)
    (h1 : w1.length = c) (h2 : w2.length = c) : ¬ (w1.length < w2.length) := by
  rw [h1, h2]
  exact Nat.lt_irrefl c

private theorem list_append_eq_same_len {α : Type} (l1 l2 t1 t2 : List α)
    (hLen : l1.length = l2.length) (hEq : l1 ++ t1 = l2 ++ t2) : l1 = l2 ∧ t1 = t2 := by
  induction l1 generalizing l2 with
  | nil =>
    cases l2 with
    | nil => exact ⟨rfl, hEq⟩
    | cons _ _ => cases hLen
  | cons a as ih =>
    cases l2 with
    | nil => cases hLen
    | cons b bs =>
      have hCons := List.cons.inj hEq
      have hTailLen := Nat.succ.inj hLen
      have hRec := ih bs hTailLen hCons.2
      cases hCons.1
      cases hRec.1
      exact ⟨rfl, hRec.2⟩

/-- Unique concatenation parsing for any fixed-width `c`-bit token-ID wire stream (`c > 0`). -/
theorem fixedWidth_unique_parse (c : Nat) (hc : 0 < c)
    (xs ys : List (List Bool))
    (hx : ∀ w, w ∈ xs → w.length = c)
    (hy : ∀ w, w ∈ ys → w.length = c)
    (hEq : concatBits xs = concatBits ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons w ws =>
      have hLen : w.length = c := hy w (.head ws)
      have hEmpty : w ++ concatBits ws = [] := hEq.symm
      cases w with
      | nil =>
        rw [List.length_nil] at hLen
        rw [← hLen] at hc
        exact False.elim (Nat.lt_irrefl 0 hc)
      | cons _ _ => cases hEmpty
  | cons x xt ih =>
    cases ys with
    | nil =>
      have hLen : x.length = c := hx x (.head xt)
      have hEmpty : x ++ concatBits xt = [] := hEq
      cases x with
      | nil =>
        rw [List.length_nil] at hLen
        rw [← hLen] at hc
        exact False.elim (Nat.lt_irrefl 0 hc)
      | cons _ _ => cases hEmpty
    | cons y yt =>
      have hLx : x.length = c := hx x (.head xt)
      have hLy : y.length = c := hy y (.head yt)
      have hSplit := list_append_eq_same_len x y (concatBits xt) (concatBits yt) (hLx.trans hLy.symm) hEq
      have hTail := ih yt
        (fun w hw => hx w (.tail x hw))
        (fun w hw => hy w (.tail y hw))
        hSplit.2
      cases hSplit.1
      cases hTail
      rfl

/-! ### BPE Merge-Order Replay & Universal Lossless Section Theorem -/

set_option genInjectivity false in
structure MergeRule where
  left : Nat
  right : Nat
  mergedId : Nat

theorem MergeRule.mk.inj {a1 b1 c1 a2 b2 c2 : Nat}
    (h : MergeRule.mk a1 b1 c1 = MergeRule.mk a2 b2 c2) : a1 = a2 ∧ b1 = b2 ∧ c1 = c2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

/-- Single deterministic left-to-right merge pass replacing adjacent `(a, b)` with `m`. -/
def applyMerge (a b m : Nat) : List Nat → List Nat
  | [] => []
  | [x] => [x]
  | x :: y :: rest =>
    if x == a && y == b then
      m :: applyMerge a b m rest
    else
      x :: applyMerge a b m (y :: rest)

/-- Single deterministic expansion pass replacing every `m` with `[a, b]`. -/
def expandOne (a b m : Nat) : List Nat → List Nat
  | [] => []
  | x :: rest =>
    if x == m then
      a :: b :: expandOne a b m rest
    else
      x :: expandOne a b m rest

private theorem nat_beq_refl : ∀ x : Nat, Nat.beq x x = true
  | 0 => rfl
  | x + 1 => nat_beq_refl x

private theorem nat_eq_of_beq : ∀ x y : Nat, Nat.beq x y = true → x = y
  | 0, 0, _ => rfl
  | 0, _ + 1, h => by cases h
  | _ + 1, 0, h => by cases h
  | x + 1, y + 1, h => congrArg Nat.succ (nat_eq_of_beq x y h)

private theorem nat_beq_true_iff (x y : Nat) : (x == y) = true ↔ x = y := by
  constructor
  · intro h
    exact nat_eq_of_beq x y h
  · intro h
    cases h
    exact nat_beq_refl x

private theorem nat_beq_false_of_ne (x y : Nat) (h : x ≠ y) : (x == y) = false := by
  cases hb : (x == y) with
  | false => rfl
  | true => exact False.elim (h ((nat_beq_true_iff x y).mp hb))

private theorem constructive_of_decide {p : Prop} [inst : Decidable p] (h : decide p = true) : p := by
  cases inst with
  | isTrue hp => exact hp
  | isFalse _ => cases h

/-- Universal lossless section for a single merge rule: provided `m` is fresh (`m ∉ xs`),
    expanding after merging recovers the exact original sequence `xs`. -/
theorem expandOne_applyMerge (a b m : Nat) (xs : List Nat)
    (hFresh : ∀ t, t ∈ xs → t ≠ m) :
    expandOne a b m (applyMerge a b m xs) = xs := by
  match xs with
  | [] => rfl
  | [x] =>
    dsimp only [applyMerge, expandOne]
    have hNe : x ≠ m := hFresh x (.head [])
    rw [nat_beq_false_of_ne x m hNe]
    rfl
  | x :: y :: rest =>
    dsimp only [applyMerge]
    cases hCond : (x == a && y == b) with
    | true =>
      change expandOne a b m (m :: applyMerge a b m rest) = x :: y :: rest
      dsimp only [expandOne]
      rw [show (m == m) = true from nat_beq_refl m]
      change a :: b :: expandOne a b m (applyMerge a b m rest) = x :: y :: rest
      have hAnd : (x == a) = true ∧ (y == b) = true := by
        cases hxa : (x == a) with
        | false => rw [hxa] at hCond; cases hCond
        | true =>
          rw [hxa] at hCond
          exact ⟨rfl, hCond⟩
      have hxEq : x = a := (nat_beq_true_iff x a).mp hAnd.1
      have hyEq : y = b := (nat_beq_true_iff y b).mp hAnd.2
      rw [hxEq, hyEq]
      have hRestFresh : ∀ t, t ∈ rest → t ≠ m :=
        fun t ht => hFresh t (.tail x (.tail y ht))
      have ih := expandOne_applyMerge a b m rest hRestFresh
      rw [ih]
    | false =>
      change expandOne a b m (x :: applyMerge a b m (y :: rest)) = x :: y :: rest
      dsimp only [expandOne]
      have hNe : x ≠ m := hFresh x (.head (y :: rest))
      rw [nat_beq_false_of_ne x m hNe]
      change x :: expandOne a b m (applyMerge a b m (y :: rest)) = x :: y :: rest
      have hTailFresh : ∀ t, t ∈ (y :: rest) → t ≠ m :=
        fun t ht => hFresh t (.tail x ht)
      have ih := expandOne_applyMerge a b m (y :: rest) hTailFresh
      rw [ih]

def encodeMerges : List MergeRule → List Nat → List Nat
  | [], xs => xs
  | r :: rs, xs => encodeMerges rs (applyMerge r.left r.right r.mergedId xs)

def decodeMerges : List MergeRule → List Nat → List Nat
  | [], ts => ts
  | r :: rs, ts => expandOne r.left r.right r.mergedId (decodeMerges rs ts)

theorem applyMergePreservesBound (a b m bound : Nat) (xs : List Nat)
    (hXs : ∀ t, t ∈ xs → t < bound) (hM : m < bound) :
    ∀ t, t ∈ applyMerge a b m xs → t < bound := by
  match xs with
  | [] => intro t ht; cases ht
  | [x] =>
    intro t ht
    dsimp only [applyMerge] at ht
    cases ht with
    | head => exact hXs x (.head [])
    | tail _ hNil => cases hNil
  | x :: y :: rest =>
    intro t ht
    dsimp only [applyMerge] at ht
    cases hCond : (x == a && y == b) with
    | true =>
      rw [hCond] at ht
      change t ∈ m :: applyMerge a b m rest at ht
      cases ht with
      | head => exact hM
      | tail _ hIn =>
        exact applyMergePreservesBound a b m bound rest
          (fun u hu => hXs u (.tail x (.tail y hu))) hM t hIn
    | false =>
      rw [hCond] at ht
      change t ∈ x :: applyMerge a b m (y :: rest) at ht
      cases ht with
      | head => exact hXs x (.head (y :: rest))
      | tail _ hIn =>
        exact applyMergePreservesBound a b m bound (y :: rest)
          (fun u hu => hXs u (.tail x hu)) hM t hIn

/-- Sequential merge-table freshness: rule `k` assigns ID `base + k`, strictly above all prior IDs. -/
def sequentialMerges (nextId : Nat) : List MergeRule → Prop
  | [] => True
  | r :: rs => r.mergedId = nextId ∧ sequentialMerges (nextId + 1) rs

/-- Universal lossless section for an arbitrary ordered BPE merge table (`decode (encode xs) = xs`). -/
theorem decodeMerges_encodeMerges (nextId : Nat) (merges : List MergeRule) (xs : List Nat)
    (hSeq : sequentialMerges nextId merges)
    (hBound : ∀ t, t ∈ xs → t < nextId) :
    decodeMerges merges (encodeMerges merges xs) = xs := by
  induction merges generalizing nextId xs with
  | nil => rfl
  | cons r rs ih =>
    dsimp only [encodeMerges, decodeMerges]
    obtain ⟨hId, hSeqRest⟩ := hSeq
    have hNextBound : ∀ t, t ∈ applyMerge r.left r.right r.mergedId xs → t < nextId + 1 := by
      apply applyMergePreservesBound r.left r.right r.mergedId (nextId + 1) xs
      · intro t ht
        exact Nat.lt_trans (hBound t ht) (Nat.lt_succ_self nextId)
      · rw [hId]
        exact Nat.lt_succ_self nextId
    rw [ih (nextId + 1) (applyMerge r.left r.right r.mergedId xs) hSeqRest hNextBound]
    apply expandOne_applyMerge r.left r.right r.mergedId xs
    intro t ht hEq
    have hLt := hBound t ht
    rw [hEq, hId] at hLt
    exact Nat.lt_irrefl nextId hLt

/-! ### Pure-Integer Embedding-Aware MDL Cost (Zero `log2`, Zero Free Parameters) -/

/-- Exact total bit description length of `(stream, dictionary, tied embedding matrix)`:
    pure `Nat` arithmetic with zero irrational `log2(V)`. -/
def mdlTotalBits (c d B vocabSize numMerges streamLen : Nat) : Nat :=
  streamLen * c + numMerges * (2 * c) + vocabSize * (d * (B + 1))

/-- Exact integer admission predicate for a merge occurring `f` times in the corpus. -/
def mdlAdmits (c d B f : Nat) : Bool :=
  decide (2 * c + d * (B + 1) < f * c)

private theorem addMul (a b c : Nat) : (a + b) * c = a * c + b * c := by
  rw [Nat.mul_comm (a + b) c, Nat.mul_add, Nat.mul_comm c a, Nat.mul_comm c b]

/-- Every admitted merge strictly decreases exact total integer bit cost (well-founded `Nat` descent). -/
theorem mdl_strict_nat_descent (c d B vocabSize numMerges streamLen f : Nat)
    (hAdmit : mdlAdmits c d B f = true) (hFreq : f ≤ streamLen) :
    mdlTotalBits c d B (vocabSize + 1) (numMerges + 1) (streamLen - f) <
      mdlTotalBits c d B vocabSize numMerges streamLen := by
  have hLt : 2 * c + d * (B + 1) < f * c := constructive_of_decide hAdmit
  unfold mdlTotalBits
  have hStream : (streamLen - f) * c + f * c = streamLen * c := by
    rw [← addMul, SFT.Foundation.FractionReduction.subtractAdd streamLen f hFreq]
  have hNew :
      (streamLen - f) * c + (numMerges + 1) * (2 * c) + (vocabSize + 1) * (d * (B + 1)) =
      ((streamLen - f) * c + numMerges * (2 * c) + vocabSize * (d * (B + 1))) + (2 * c + d * (B + 1)) := by
    rw [Nat.succ_mul numMerges (2 * c), Nat.succ_mul vocabSize (d * (B + 1))]
    rw [← Nat.add_assoc ((streamLen - f) * c) (numMerges * (2 * c)) (2 * c)]
    rw [Nat.add_assoc ((streamLen - f) * c + numMerges * (2 * c)) (2 * c) (vocabSize * (d * (B + 1)) + d * (B + 1))]
    rw [← Nat.add_assoc (2 * c) (vocabSize * (d * (B + 1))) (d * (B + 1))]
    rw [Nat.add_comm (2 * c) (vocabSize * (d * (B + 1)))]
    rw [Nat.add_assoc (vocabSize * (d * (B + 1))) (2 * c) (d * (B + 1))]
    rw [← Nat.add_assoc ((streamLen - f) * c + numMerges * (2 * c)) (vocabSize * (d * (B + 1))) (2 * c + d * (B + 1))]
  have hOld :
      streamLen * c + numMerges * (2 * c) + vocabSize * (d * (B + 1)) =
      ((streamLen - f) * c + numMerges * (2 * c) + vocabSize * (d * (B + 1))) + f * c := by
    rw [← hStream]
    rw [Nat.add_assoc ((streamLen - f) * c) (f * c) (numMerges * (2 * c))]
    rw [Nat.add_comm (f * c) (numMerges * (2 * c))]
    rw [← Nat.add_assoc ((streamLen - f) * c) (numMerges * (2 * c)) (f * c)]
    rw [Nat.add_assoc ((streamLen - f) * c + numMerges * (2 * c)) (f * c) (vocabSize * (d * (B + 1)))]
    rw [Nat.add_comm (f * c) (vocabSize * (d * (B + 1)))]
    rw [← Nat.add_assoc ((streamLen - f) * c + numMerges * (2 * c)) (vocabSize * (d * (B + 1))) (f * c)]
  rw [hNew, hOld]
  exact Nat.add_lt_add_left hLt _

/-- Structural dialogue turn encoder: `<Username>: <msg>` using disjoint `FrameTag`s (speaker-named protocol). -/
def formatSpeakerTurn (usernameBytes msgBytes : List Nat) : List Nat :=
  FrameTag.turnStart.code :: (usernameBytes ++ (FrameTag.speakerEnd.code :: msgBytes))

/-- Structural Unison reasoning turn encoder: `Unison:\n<think>...</think><reply><|eos|>`. -/
def formatUnisonTurn (unisonNameBytes thinkBytes replyBytes : List Nat) : List Nat :=
  FrameTag.turnStart.code ::
    (unisonNameBytes ++
      (FrameTag.speakerEnd.code ::
        (FrameTag.thinkOpen.code ::
          (thinkBytes ++
            (FrameTag.thinkClose.code ::
              (replyBytes ++ [FrameTag.eos.code]))))))

end UnisonV2.Core.Tokenizer
