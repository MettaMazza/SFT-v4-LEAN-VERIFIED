import SFT.Materials.MatValidMechanicalEntryEvidence
import SFT.Materials.MatValidExperiment
import SFT.Materials.MatValidIndependent
namespace SFT.Materials.MatValidMechanicalExecution
open SFT.Host.Canonical
def specification : MatValidExperiment.Spec :=
 let registration := MatValidMechanicalEntryEvidence.registrationData ""
 ⟨registration.claimId,"004",MatValidMechanical.members,registration.dependencies,
  (["authority", "relation", "custody", "results", "closure", "formal", "controls", "extension"] : List String).map (fun key => (key,[false,true])),
  MatValidMechanicalEntryWitnesses.witnesses.map MatValidMechanicalEntryWitnesses.Witness.passed⟩
def empirical := MatValidExperiment.validate specification
def independent := MatValidIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatValidMechanicalEntryGrammar.candidates.map MatValidMechanicalEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatValidMechanicalEntryEvidence.registration sourceHash),("census",MatValidMechanicalEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatValidMechanicalEntryEvidence.closure ds),("controls",MatValidMechanicalEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatValidMechanicalExecution
