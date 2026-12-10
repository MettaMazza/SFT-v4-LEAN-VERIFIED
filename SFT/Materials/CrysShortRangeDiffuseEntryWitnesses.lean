import SFT.Materials.CrysShortRangeDiffuse
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CrysShortRangeDiffuseEntryWitnesses
open CrysShortRangeDiffuse
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"lag-ledger","The complete lag-one pair ledger of ABAC retains three distinct exact pair classes.",test (lagPairs ["A","B","A","C"] 1) (fun x => x.length == 3)⟩,⟨"diffuse-distinction","A locally varied word retains more lag-one pair classes than a single-label recurrence.",test (diffuse ["A","B","A","C"]) (fun x => test (diffuse ["A","A","A","A"]) (fun y => decide ((x.headD (0,0)).2 > (y.headD (0,0)).2)))⟩]
attribute [local instance] SFT.Materials.CrystallographyLaws.pairOrder
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
  let a := [("A","B"),("B","A"),("A","C")]
  let b := [("A","A"),("A","A"),("A","A")]
  change (((frequencies a).length == 3) && (decide ((frequencies a).length > (frequencies b).length) && true)) = true
  simp only [frequencies,List.length_map,List.length_mergeSort]
  decide
end SFT.Materials.CrysShortRangeDiffuseEntryWitnesses
