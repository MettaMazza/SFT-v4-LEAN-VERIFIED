import SFT.Materials.MatValidMagneticEntryEvidence
import SFT.Materials.MatValidExperiment
import SFT.Materials.MatValidIndependent
namespace SFT.Materials.MatValidMagneticExecution
open SFT.Host.Canonical
def specification : MatValidExperiment.Spec :=
 let registration := MatValidMagneticEntryEvidence.registrationData ""
 ⟨registration.claimId,"007",MatValidMagnetic.members,registration.dependencies,
  (["authority", "relation", "custody", "results", "closure", "formal", "controls", "extension"] : List String).map (fun key => (key,[false,true])),
  MatValidMagneticEntryWitnesses.witnesses.map MatValidMagneticEntryWitnesses.Witness.passed⟩
def empirical := MatValidExperiment.validate specification
def independent := MatValidIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatValidMagneticEntryGrammar.candidates.map MatValidMagneticEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatValidMagneticEntryEvidence.registration sourceHash),("census",MatValidMagneticEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatValidMagneticEntryEvidence.closure ds),("controls",MatValidMagneticEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatValidMagneticExecution
