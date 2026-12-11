import SFT.MathematicsTranslation.CombEnumeration

namespace SFT.MathematicsTranslation.Comb.FanoIncidence
open CombEnumeration

def points := List.range' 1 7
def pairs := choose 2 points
def blocksThrough (s : List Nat) (blocks : List (List Nat)) := blocks.filter (subset s)

theorem appendBlock (s b : List Nat) (blocks : List (List Nat)) :
    blocksThrough s (blocks ++ [b]) =
      blocksThrough s blocks ++ (if subset s b then [b] else []) := by
  unfold blocksThrough
  cases h : subset s b <;> simp [List.filter_append, h]

theorem pointDegrees :
    (points.map fun p => (blocksThrough [p] fano).length) = [3,3,3,3,3,3,3] := by decide +kernel

theorem pairMultiplicities :
    (pairs.map fun p => (blocksThrough p fano).length) = List.replicate 21 1 := by decide +kernel

theorem pairHasUniqueBlock (s : List Nat) (hs : s ∈ pairs) :
    ∃ b, blocksThrough s fano = [b] := by
  have allSingle : pairs.all (fun q => (blocksThrough q fano).length == 1) = true := by decide +kernel
  have one := List.all_eq_true.mp allSingle s hs
  cases h : blocksThrough s fano with
  | nil => simp [h] at one
  | cons b bs =>
    cases bs with
    | nil => exact ⟨b, rfl⟩
    | cons c cs => simp [h] at one

theorem doubleCounts :
    (points.map fun p => (blocksThrough [p] fano).length).sum = (fano.map List.length).sum ∧
    (pairs.map fun q => (blocksThrough q fano).length).sum =
      (fano.map fun b => (choose 2 b).length).sum := by decide +kernel

end SFT.MathematicsTranslation.Comb.FanoIncidence
