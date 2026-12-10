import SFT.Materials.CrysModulatedIncommensurate
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CrysModulatedIncommensurateEntryWitnesses
open CrysModulatedIncommensurate
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"compound-index","Four base sites force four distinct compound satellite indices.",test (modulation 4) (fun x => x.satelliteIndices == [(1,1),(2,2),(3,3),(4,4)])⟩,⟨"nonclosing-successor","The next modulation fibre is new and no base translation is declared to restore it.",test (modulation 7) (fun x => x.fresh && !x.restored)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.CrysModulatedIncommensurateEntryWitnesses
