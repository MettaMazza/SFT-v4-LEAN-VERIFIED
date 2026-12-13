import SFT.MathematicsTranslation.CombEnumeration

namespace SFT.MathematicsTranslation.Comb.FanoIncidence
open CombEnumeration

def points := List.range' 1 7
def pairs := choose 2 points
def blocksThrough (s : List Nat) (blocks : List (List Nat)) := blocks.filter (subset s)

private theorem batchAllTrue {α : Type} {p : α → Bool} {xs : List α}
    (h : xs.all p = true) (x : α) (hx : x ∈ xs) : p x = true := by
  induction xs with
  | nil => cases hx
  | cons y ys ih =>
    cases hy : p y with
    | false => rw [List.all_cons, hy] at h; contradiction
    | true =>
      have tail : ys.all p = true := by
        rw [List.all_cons, hy] at h
        exact h
      cases hx with
      | head => exact hy
      | tail _ ht => exact ih tail ht

theorem appendBlock (s b : List Nat) (blocks : List (List Nat)) :
    blocksThrough s (blocks ++ [b]) =
      blocksThrough s blocks ++ (if subset s b then [b] else []) := by
  unfold blocksThrough
  induction blocks with
  | nil =>
    change List.filter (subset s) [b] = _
    unfold List.filter
    cases subset s b <;> rfl
  | cons x xs ih =>
    change List.filter (subset s) (x :: (xs ++ [b])) = List.filter (subset s) (x :: xs) ++ _
    change (match subset s x with | true => x :: (xs ++ [b]).filter (subset s) | false => (xs ++ [b]).filter (subset s)) = (match subset s x with | true => x :: xs.filter (subset s) | false => xs.filter (subset s)) ++ _
    cases h : subset s x
    · exact ih
    · exact congrArg (List.cons x) ih

theorem pointDegrees :
    (points.map fun p => (blocksThrough [p] fano).length) = [3,3,3,3,3,3,3] := by decide +kernel

theorem pairMultiplicities :
    (pairs.map fun p => (blocksThrough p fano).length) = List.replicate 21 1 := by decide +kernel

theorem pairHasUniqueBlock (s : List Nat) (hs : s ∈ pairs) :
    ∃ b, blocksThrough s fano = [b] := by
  have allSingle : pairs.all (fun q => (blocksThrough q fano).length == 1) = true := by decide +kernel
  have one := batchAllTrue allSingle s hs
  cases h : blocksThrough s fano with
  | nil => first | (rw [h] at one; contradiction) | simp [h] at one
  | cons b bs =>
    cases bs with
    | nil => exact ⟨b, rfl⟩
    | cons c cs => first | (rw [h] at one; contradiction) | simp [h] at one

theorem doubleCounts :
    (points.map fun p => (blocksThrough [p] fano).length).sum = (fano.map List.length).sum ∧
    (pairs.map fun q => (blocksThrough q fano).length).sum =
      (fano.map fun b => (choose 2 b).length).sum := by decide +kernel

end SFT.MathematicsTranslation.Comb.FanoIncidence
