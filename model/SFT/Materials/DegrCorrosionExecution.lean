import SFT.Materials.DegrCorrosionEntryEvidence
import SFT.Materials.DegrLedgerExperiment
import SFT.Materials.DegrIndependent
namespace SFT.Materials.DegrCorrosionExecution
open SFT.Host.Canonical
def specification : DegrLedgerExperiment.Spec :=
 let registration := DegrCorrosionEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","DEGR-002 uniquely retains exposed-retained-released-medium-electrochemical-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  DegrCorrosionEntryWitnesses.witnesses.map DegrCorrosionEntryWitnesses.Witness.passed⟩
def empirical := DegrLedgerExperiment.validate specification
def independent := DegrIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := DegrCorrosionEntryGrammar.candidates.map DegrCorrosionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",DegrCorrosionEntryEvidence.registration sourceHash),("census",DegrCorrosionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",DegrCorrosionEntryEvidence.closure ds),("controls",DegrCorrosionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.DegrCorrosionExecution
