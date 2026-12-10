import SFT.Materials.CrysTextureOrientation
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CrysTextureOrientationEntryWitnesses
open CrysTextureOrientation
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"orientation-parts","Two grains in one orientation and one in another form exact parts two-thirds and one-third.",test (distribution ["north","north","east"]) (· == [("east",1/3),("north",2/3)])⟩,⟨"complete-one","Every exact orientation part recomposes the complete One.",test (distribution ["a","b","a","c"]) (· == [("a",1/2),("b",1/4),("c",1/4)])⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
  let cmp := fun (a b : String) => compare a b != Ordering.gt
  have h₁ : ["north","north","east"].eraseDups.mergeSort cmp = ["east","north"] := by
    change ["north","east"].mergeSort cmp = _
    simp +decide [List.mergeSort,List.MergeSort.Internal.splitInTwo,List.splitAt_eq,List.merge,cmp]
  have h₂ : ["a","b","a","c"].eraseDups.mergeSort cmp = ["a","b","c"] := by
    change ["a","b","c"].mergeSort cmp = _
    simp +decide [List.mergeSort,List.MergeSort.Internal.splitInTwo,List.splitAt_eq,List.merge,cmp]
  simp +decide [witnesses,test,distribution,frequencies]
  rw [h₁,h₂]
  constructor <;> decide +kernel
end SFT.Materials.CrysTextureOrientationEntryWitnesses
