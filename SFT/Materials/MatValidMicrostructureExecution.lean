import SFT.Materials.MatValidMicrostructureEntryEvidence
import SFT.Materials.MatValidExperiment
import SFT.Materials.MatValidIndependent
namespace SFT.Materials.MatValidMicrostructureExecution
open SFT.Host.Canonical
def specification : MatValidExperiment.Spec :=
 let registration := MatValidMicrostructureEntryEvidence.registrationData ""
 ⟨registration.claimId,"002",MatValidMicrostructure.members,registration.dependencies,
  (["authority", "relation", "custody", "results", "closure", "formal", "controls", "extension"] : List String).map (fun key => (key,[false,true])),
  MatValidMicrostructureEntryWitnesses.witnesses.map MatValidMicrostructureEntryWitnesses.Witness.passed⟩
def empirical := MatValidExperiment.validate specification
def independent := MatValidIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatValidMicrostructureEntryGrammar.candidates.map MatValidMicrostructureEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatValidMicrostructureEntryEvidence.registration sourceHash),("census",MatValidMicrostructureEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatValidMicrostructureEntryEvidence.closure ds),("controls",MatValidMicrostructureEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatValidMicrostructureExecution
