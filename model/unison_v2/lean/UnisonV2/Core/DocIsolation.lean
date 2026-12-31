import UnisonV2.Core.Block
import UnisonV2.Core.Reentry

/-!
# UNISON-09 Core: Exact `[EOS]` Document-Boundary Causal Attention & Re-Entry Isolation

Strictly additive zero-axiom constructive Lean 4.35.0 derivation (preserves all 9 earlier module
receipts and SHA-256 pins untouched):
- Eliminates cross-document attention bleed and cross-document temporal re-entry bleed when
  multiple records (e.g., WikiText articles and Echo dialogues) are packed into a single `T = 512`
  context window, using purely structural list slicing (`(xs.take (t + 1)).drop docStart`) with
  ZERO `-∞` masks, ZERO axioms, and ZERO free parameters.
- Proves exact bit-for-bit document isolation (`docCausalHeadRow_doc_isolation`,
  `docHalfOneScan_doc_isolation`): prepending ANY arbitrary prior document before an `[EOS]`
  boundary produces the bit-for-bit identical attention and re-entry outputs as running the
  current document from index `0`.
- Proves exact future-token prefix invariance (`docCausalHeadRow_prefix_invariance`,
  `docHalfOneScan_prefix_invariance`): appending ANY future tokens leaves all prior outputs
  bit-for-bit unchanged.
-/

namespace UnisonV2.Core.DocIsolation

open UnisonV2.Core.DyadicCarrier UnisonV2.Core.FoldPartition UnisonV2.Core.Block UnisonV2.Core.Reentry

/-! ### 1. Pure Constructive List Slicing Lemmas (Zero Axioms) -/

theorem list_take_append_right {α : Type} (xs ys : List α) (n : Nat) :
    (xs ++ ys).take (xs.length + n) = xs ++ ys.take n := by
  induction xs with
  | nil =>
    dsimp only [List.nil_append, List.length]
    rw [Nat.zero_add]
  | cons x xt ih =>
    dsimp only [List.cons_append, List.length]
    rw [Nat.succ_add]
    dsimp only [List.take]
    exact congrArg (List.cons x) ih

theorem list_drop_append_left {α : Type} (xs ys : List α) :
    (xs ++ ys).drop xs.length = ys := by
  induction xs with
  | nil => rfl
  | cons _ xt ih =>
    dsimp only [List.cons_append, List.length, List.drop]
    exact ih

theorem list_take_drop_doc_slice {α : Type} (xs ys : List α) (t : Nat) :
    ((xs ++ ys).take (xs.length + t + 1)).drop xs.length = ys.take (t + 1) := by
  have hAssoc : xs.length + t + 1 = xs.length + (t + 1) := Nat.add_assoc xs.length t 1
  rw [hAssoc, list_take_append_right xs ys (t + 1), list_drop_append_left xs (ys.take (t + 1))]

theorem list_drop_append_of_le {α : Type} :
    ∀ (xs ys : List α) (n : Nat), n ≤ xs.length → (xs ++ ys).drop n = xs.drop n ++ ys
  | [], _, 0, _ => rfl
  | [], _, n + 1, hLe => False.elim (Nat.not_succ_le_zero n hLe)
  | _ :: _, _, 0, _ => rfl
  | _ :: xt, ys, n + 1, hLe => list_drop_append_of_le xt ys n (Nat.le_of_succ_le_succ hLe)

theorem list_length_drop {α : Type} :
    ∀ (xs : List α) (n : Nat), (xs.drop n).length = xs.length - n
  | [], 0 => rfl
  | [], n + 1 => by
    change 0 = 0 - (n + 1)
    exact (Nat.zero_sub (n + 1)).symm
  | _ :: _, 0 => rfl
  | _ :: xt, n + 1 => by
    change (xt.drop n).length = (xt.length + 1) - (n + 1)
    rw [Nat.succ_sub_succ]
    exact list_length_drop xt n

private theorem nat_sub_lt_of_lt {a b c : Nat} (hAb : a ≤ b) (hBc : b < c) :
    b - a < c - a := by
  induction a generalizing b c with
  | zero => exact hBc
  | succ a ih =>
    cases b with
    | zero => exact False.elim (Nat.not_succ_le_zero a hAb)
    | succ b' =>
      cases c with
      | zero => exact False.elim (Nat.not_lt_zero _ hBc)
      | succ c' =>
        rw [Nat.succ_sub_succ, Nat.succ_sub_succ]
        exact ih (Nat.le_of_succ_le_succ hAb) (Nat.lt_of_succ_lt_succ hBc)

private theorem nat_add_sub_cancel_left : ∀ (a b : Nat), (a + b) - a = b
  | 0, b => by rw [Nat.zero_add]; rfl
  | a + 1, b => by
    rw [Nat.succ_add, Nat.succ_sub_succ]
    exact nat_add_sub_cancel_left a b

/-! ### 2. Structural `[EOS]` Document-Boundary Start Index (Zero Free Parameters) -/

/-- Exact document start position strictly up to `t`: returns `0` if no `eosId` appears before `t`,
    or `j + 1` for the last index `j < t` with `toks[j] = eosId`.
    Guarantees every token at position `t` attends only to tokens in its own document (`docStart ≤ t`). -/
def docStartScan (eosId : Nat) (idx curStart : Nat) : List Nat → Nat → Nat
  | _, 0 => curStart
  | [], _ + 1 => curStart
  | tok :: rest, rem + 1 =>
    let nextStart := if tok == eosId then idx + 1 else curStart
    docStartScan eosId (idx + 1) nextStart rest rem

def docStartAt (eosId : Nat) (toks : List Nat) (t : Nat) : Nat :=
  docStartScan eosId 0 0 toks t

private theorem docStartScan_le (eosId : Nat) :
    ∀ (toks : List Nat) (rem idx curStart : Nat),
      curStart ≤ idx → docStartScan eosId idx curStart toks rem ≤ idx + rem
  | _, 0, idx, curStart, hLe => by
    unfold docStartScan
    rw [Nat.add_zero]
    exact hLe
  | [], rem + 1, idx, curStart, hLe => by
    unfold docStartScan
    exact Nat.le_trans hLe (Nat.le_add_right idx (rem + 1))
  | tok :: rest, rem + 1, idx, curStart, hLe => by
    unfold docStartScan
    dsimp only
    have hNextLe : (if tok == eosId then idx + 1 else curStart) ≤ idx + 1 := by
      cases (tok == eosId)
      · exact Nat.le_trans hLe (Nat.le_succ idx)
      · exact Nat.le_refl (idx + 1)
    have hRec := docStartScan_le eosId rest rem (idx + 1) _ hNextLe
    have hEq : idx + 1 + rem = idx + (rem + 1) := by
      rw [Nat.add_assoc, Nat.add_comm 1 rem]
    exact Eq.subst (motive := fun z => docStartScan eosId (idx + 1) (if tok == eosId then idx + 1 else curStart) rest rem ≤ z)
      hEq hRec

theorem docStartAt_le (eosId : Nat) (toks : List Nat) (t : Nat) :
    docStartAt eosId toks t ≤ t := by
  unfold docStartAt
  have h := docStartScan_le eosId toks t 0 0 (Nat.le_refl 0)
  rw [Nat.zero_add] at h
  exact h

/-! ### 3. `[EOS]` Document-Isolated Causal Attention (Zero `-∞`, Zero Axioms, Zero Free Parameters) -/

/-- Structural document-isolated causal single-head attention row for position `t` with
    document start `docStart ≤ t`: drops all prior-document tokens (`< docStart`) before invoking
    the exact proved `causalHeadRow` on relative offset `t - docStart` — both future tokens (`> t`)
    AND prior documents (`< docStart`) are structurally absent with zero `-∞` masks. -/
def docCausalHeadRow {B W : Nat} (scoreShift : Nat)
    (q : List (DyadicPart B W))
    (ks vs : List (List (DyadicPart B W))) (docStart t : Nat) :
    Option (List (DyadicPart B W)) :=
  causalHeadRow scoreShift q (ks.drop docStart) (vs.drop docStart) (t - docStart)

/-- Exact reduction to `causalHeadRow` when `docStart = 0` (single standalone document). -/
theorem docCausalHeadRow_zero_eq_causalHeadRow {B W : Nat} (scoreShift : Nat)
    (q : List (DyadicPart B W))
    (ks vs : List (List (DyadicPart B W))) (t : Nat) :
    docCausalHeadRow scoreShift q ks vs 0 t = causalHeadRow scoreShift q ks vs t := by
  rfl

/-- UNIVERSAL `[EOS]` DOCUMENT ISOLATION THEOREM (Zero Axioms, Zero Free Parameters):
    Prepending ANY arbitrary preceding document `(ksPrev, vsPrev)` of length `n` before
    `(ksDoc, vsDoc)` produces the BIT-FOR-BIT IDENTICAL attention output at position `n + t`
    with boundary `docStart = n` as running standalone `causalHeadRow` on `(ksDoc, vsDoc)` at `t`. -/
theorem docCausalHeadRow_doc_isolation {B W : Nat} (scoreShift : Nat)
    (q : List (DyadicPart B W))
    (ksPrev ksDoc vsPrev vsDoc : List (List (DyadicPart B W))) (t : Nat)
    (hLen : ksPrev.length = vsPrev.length) :
    docCausalHeadRow scoreShift q (ksPrev ++ ksDoc) (vsPrev ++ vsDoc) ksPrev.length (ksPrev.length + t) =
      causalHeadRow scoreShift q ksDoc vsDoc t := by
  unfold docCausalHeadRow
  rw [list_drop_append_left ksPrev ksDoc]
  rw [hLen, list_drop_append_left vsPrev vsDoc]
  rw [← hLen, nat_add_sub_cancel_left ksPrev.length t]

/-- UNIVERSAL FUTURE-TOKEN PREFIX INVARIANCE FOR DOCUMENT-ISOLATED ATTENTION (Zero Axioms):
    Appending ANY future tokens `(ksExt, vsExt)` produces the BIT-FOR-BIT IDENTICAL output
    at every prior position `docStart ≤ t` with `t < ks.length`, `t < vs.length`. -/
theorem docCausalHeadRow_prefix_invariance {B W : Nat} (scoreShift : Nat)
    (q : List (DyadicPart B W))
    (ks ksExt vs vsExt : List (List (DyadicPart B W))) (docStart t : Nat)
    (hDoc : docStart ≤ t)
    (hK : t < ks.length) (hV : t < vs.length) :
    docCausalHeadRow scoreShift q (ks ++ ksExt) (vs ++ vsExt) docStart t =
      docCausalHeadRow scoreShift q ks vs docStart t := by
  unfold docCausalHeadRow
  have hDocK : docStart ≤ ks.length := Nat.le_trans hDoc (Nat.le_of_lt hK)
  have hDocV : docStart ≤ vs.length := Nat.le_trans hDoc (Nat.le_of_lt hV)
  rw [list_drop_append_of_le ks ksExt docStart hDocK]
  rw [list_drop_append_of_le vs vsExt docStart hDocV]
  have hK' : t - docStart < (ks.drop docStart).length := by
    rw [list_length_drop]
    exact nat_sub_lt_of_lt hDoc hK
  have hV' : t - docStart < (vs.drop docStart).length := by
    rw [list_length_drop]
    exact nat_sub_lt_of_lt hDoc hV
  exact causalHeadRow_prefix_invariance scoreShift q (ks.drop docStart) ksExt (vs.drop docStart) vsExt (t - docStart) hK' hV'

/-! ### 4. `[EOS]` Document-Isolated Temporal Half-One Re-Entry Scan (Zero Axioms) -/

/-- Exact document-isolated Half-One re-entry accumulation for position `t` starting at `docStart`:
    resets the rolling re-entry state cleanly at every `[EOS]` boundary so prior articles never
    bleed into a newly starting conversation. -/
def docHalfOneScan {B W : Nat} (ys : List (DyadicPart B W)) (docStart t : Nat) : HalfOneScanElem :=
  halfOneScanList ((ys.take (t + 1)).drop docStart)

/-- UNIVERSAL `[EOS]` DOCUMENT ISOLATION FOR TEMPORAL RE-ENTRY (Zero Axioms):
    Prepending ANY arbitrary prior document `ysPrev` leaves `docHalfOneScan` bit-for-bit identical
    to running `halfOneScanList` on `ysDoc` alone from index `0`. -/
theorem docHalfOneScan_doc_isolation {B W : Nat}
    (ysPrev ysDoc : List (DyadicPart B W)) (t : Nat) :
    docHalfOneScan (ysPrev ++ ysDoc) ysPrev.length (ysPrev.length + t) =
      halfOneScanList (ysDoc.take (t + 1)) := by
  unfold docHalfOneScan
  rw [list_take_drop_doc_slice ysPrev ysDoc t]

/-- UNIVERSAL PREFIX INVARIANCE FOR DOCUMENT-ISOLATED RE-ENTRY (Zero Axioms). -/
theorem docHalfOneScan_prefix_invariance {B W : Nat}
    (ys ysExt : List (DyadicPart B W)) (docStart t : Nat)
    (hY : t < ys.length) :
    docHalfOneScan (ys ++ ysExt) docStart t = docHalfOneScan ys docStart t := by
  unfold docHalfOneScan
  rw [list_take_append_prefix ys ysExt (t + 1) hY]

end UnisonV2.Core.DocIsolation
