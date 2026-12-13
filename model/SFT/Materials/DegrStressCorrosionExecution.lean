import SFT.Materials.DegrStressCorrosionEntryEvidence
import SFT.Materials.DegrLedgerExperiment
import SFT.Materials.DegrIndependent
namespace SFT.Materials.DegrStressCorrosionExecution
open SFT.Host.Canonical
def specification : DegrLedgerExperiment.Spec :=
 let registration := DegrStressCorrosionEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","DEGR-004 uniquely retains load-medium-intact-cracked-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  DegrStressCorrosionEntryWitnesses.witnesses.map DegrStressCorrosionEntryWitnesses.Witness.passed⟩
def empirical := DegrLedgerExperiment.validate specification
def independent := DegrIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := DegrStressCorrosionEntryGrammar.candidates.map DegrStressCorrosionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",DegrStressCorrosionEntryEvidence.registration sourceHash),("census",DegrStressCorrosionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",DegrStressCorrosionEntryEvidence.closure ds),("controls",DegrStressCorrosionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.DegrStressCorrosionExecution
