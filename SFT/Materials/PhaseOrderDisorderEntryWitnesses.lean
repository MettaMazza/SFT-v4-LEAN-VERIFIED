import SFT.Materials.PhaseOrderDisorder
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseOrderDisorderEntryWitnesses
open PhaseOrderDisorder
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"partial-disorder","Swapping two of four sites retains exact matching and reassigned halves.",test (orderResult ["a","b","a","b"] ["a","a","b","b"]) (fun x => x.matchingPart == some (1/2))⟩,⟨"carrier","Order comparison preserves the same constituent multiset.",test (orderResult ["a","b"] ["b","a"]) (·.conserved)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
  have four (a b c d : String) :
      [a,b,c,d].mergeSort (· ≤ ·) =
        List.merge ([a,b].mergeSort (· ≤ ·)) ([c,d].mergeSort (· ≤ ·)) (· ≤ ·) := by
    rw [List.mergeSort]
    simp only [List.MergeSort.Internal.splitInTwo_fst, List.MergeSort.Internal.splitInTwo_snd]
    rw [show ([a,b,c,d].length + 1) / 2 = 2 by simp]
    simp
  have ab : decide ("a" ≤ "b") = true := by decide +kernel
  have ba : decide ("b" ≤ "a") = false := by decide +kernel
  have aa : decide ("a" ≤ "a") = true := by decide +kernel
  have bb : decide ("b" ≤ "b") = true := by decide +kernel
  have h : ["a","b","a","b"].mergeSort (· ≤ ·) = ["a","a","b","b"] := by
    simp [four, List.merge, ab, ba, aa, bb, show "a" ≤ "b" by decide, show ¬ "b" ≤ "a" by decide]
  have k : ["a","a","b","b"].mergeSort (· ≤ ·) = ["a","a","b","b"] := by
    simp [four, List.merge, ab, ba, aa, bb, show "a" ≤ "b" by decide, show ¬ "b" ≤ "a" by decide]
  simp only [witnesses, orderResult, h, k, List.mergeSort_pair]
  decide +kernel
