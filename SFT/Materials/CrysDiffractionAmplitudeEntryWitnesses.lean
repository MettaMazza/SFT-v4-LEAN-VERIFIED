import SFT.Materials.CrysDiffractionAmplitude
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CrysDiffractionAmplitudeEntryWitnesses
open CrysDiffractionAmplitude
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"coherent-square","Three equal-phase paths retain amplitude three and exactly nine coherent ordered pairs.",test (diffraction [("phase-one",1),("phase-one",1),("phase-one",1)]) (fun x => x.intensity == some 9)⟩,⟨"opposed-absence","Equal opposed paths close to structural absence rather than a negative or numerical zero.",test (diffraction [("phase-one",2),("phase-three",2)]) (fun x => x.intensity.isNone)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.CrysDiffractionAmplitudeEntryWitnesses
