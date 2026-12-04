import SFT.EngineeringTranslation.NoOmissionProtocolAssembly
namespace SFT.EngineeringTranslation.NoOmissionProtocolAssemblyEntryWitnesses
open NoOmissionProtocolAssembly
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"prior-five","The already sealed five-protocol family remains an immutable dependency.",priorFiveCheck⟩,⟨"sixth","The omitted human-participant protocol is separately sealed.",sixthCheck⟩,⟨"count","Five inherited physical/chemical protocols plus one human-participant protocol complete six obligations.",countCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.EngineeringTranslation.NoOmissionProtocolAssemblyEntryWitnesses
