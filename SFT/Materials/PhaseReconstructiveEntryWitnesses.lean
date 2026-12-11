import SFT.Materials.PhaseReconstructive
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseReconstructiveEntryWitnesses
open PhaseReconstructive
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"topology","Replacing bond a-b with a-c changes topology while retaining all atoms.",test (reconstruct ["a","b","c"] [["a","b"],["b","c"]] [["a","c"],["b","c"]]) (·.changed)⟩,⟨"carrier","The reconstructive map conserves the atom carrier.",test (reconstruct ["a","b","c"] [["a","b"]] [["a","c"]]) (·.conserved)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
  have n0 : normalize [["a","b"],["b","c"]] = [["a","b"],["b","c"]] := by
    unfold normalize
    have inner : ([["a","b"],["b","c"]].map (fun e => e.mergeSort (· ≤ ·))).eraseDups = [["a","b"],["b","c"]] := by
      simp only [List.map_cons, List.map_nil, List.mergeSort_pair]
      decide +kernel
    rw [inner]
    simp only [List.mergeSort_pair, List.mergeSort_singleton]
    <;> decide +kernel
  have n1 : normalize [["a","c"],["b","c"]] = [["a","c"],["b","c"]] := by
    unfold normalize
    have inner : ([["a","c"],["b","c"]].map (fun e => e.mergeSort (· ≤ ·))).eraseDups = [["a","c"],["b","c"]] := by
      simp only [List.map_cons, List.map_nil, List.mergeSort_pair]
      decide +kernel
    rw [inner]
    simp only [List.mergeSort_pair, List.mergeSort_singleton]
    <;> decide +kernel
  have n2 : normalize [["a","b"]] = [["a","b"]] := by
    unfold normalize
    have inner : ([["a","b"]].map (fun e => e.mergeSort (· ≤ ·))).eraseDups = [["a","b"]] := by
      simp only [List.map_cons, List.map_nil, List.mergeSort_pair]
      decide +kernel
    rw [inner]
    simp only [List.mergeSort_pair, List.mergeSort_singleton]
    <;> decide +kernel
  have n3 : normalize [["a","c"]] = [["a","c"]] := by
    unfold normalize
    have inner : ([["a","c"]].map (fun e => e.mergeSort (· ≤ ·))).eraseDups = [["a","c"]] := by
      simp only [List.map_cons, List.map_nil, List.mergeSort_pair]
      decide +kernel
    rw [inner]
    simp only [List.mergeSort_pair, List.mergeSort_singleton]
    <;> decide +kernel
  simp only [witnesses, reconstruct, n0, n1, n2, n3]
  decide +kernel
