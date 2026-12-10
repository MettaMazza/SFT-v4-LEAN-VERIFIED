import SFT.Materials.CrysStackingFaultDiffraction
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CrysStackingFaultDiffractionEntryWitnesses
open CrysStackingFaultDiffraction
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"ideal-cycle","ABCABC contains no departure from the cyclic successor relation.",test (stacking ["A","B","C","A","B","C"]) (fun x => x.count.isNone)⟩,⟨"fault-consequence","ABCACB contains two exact successor departures and a different diffraction-support ledger.",test (stacking ["A","B","C","A","C","B"]) (fun x => x.count == some 2 && test (stacking ["A","B","C","A","B","C"]) (fun y => x.support != y.support))⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.CrysStackingFaultDiffractionEntryWitnesses
