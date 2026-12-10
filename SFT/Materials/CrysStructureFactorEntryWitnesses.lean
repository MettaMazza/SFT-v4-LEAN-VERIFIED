import SFT.Materials.CrysStructureFactor
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CrysStructureFactorEntryWitnesses
open CrysStructureFactor
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"composition","Two co-positioned scatterers of weights two and three compose to intensity twenty-five.",test (structureFactor [(2,1),(3,1)] 4) (fun x => x.2.2.intensity == some 25)⟩,⟨"permutation","Finite composition is invariant to scatterer enumeration order.",test (structureFactor [(2,1),(3,2),(1,4)] 3) (fun x => test (structureFactor [(1,4),(2,1),(3,2)] 3) (fun y => x.2.2.axes == y.2.2.axes))⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.CrysStructureFactorEntryWitnesses
