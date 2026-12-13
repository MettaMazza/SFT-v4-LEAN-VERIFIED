import SFT.MathematicsTranslation.CombOperations
import SFT.MathematicsTranslation.CombIndependent

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

private def fourLabels := [1,2,3,4]
private def structures := setPartitions fourLabels
private def independentStructures := CombIndependent.setparts fourLabels

-- The source forms a Python set before converting it to a tuple. Its observer reads cardinality.
theorem partitionCensusesAgree (p : List (List Nat)) :
    p ∈ structures ↔ p ∈ independentStructures := by
  have left : structures.all independentStructures.contains = true := by decide +kernel
  have right : independentStructures.all structures.contains = true := by decide +kernel
  constructor
  · intro h
    simpa using List.all_eq_true.mp left p h
  · intro h
    simpa using List.all_eq_true.mp right p h

theorem partitionBlockCounts :
    ([1,2,3,4].map fun k => (structures.filter (fun p => p.length == k)).length) =
    [1,7,6,1] := by decide +kernel

private def transport (labels : List Nat) (p : List (List Nat)) :=
  sortedPartition (p.map fun b => sortedBlock (b.map fun a => labels[a-1]!))

theorem fourLabelTransport :
    (permutations 4 fourLabels).all (fun labels =>
      let images := structures.map (transport labels)
      images.all structures.contains && structures.all images.contains &&
        images.eraseDups.length == 15) = true := by decide +kernel

end SFT.MathematicsTranslation.Comb
