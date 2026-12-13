import SFT.Materials.ElecDielectricLossEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecDielectricLossExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecDielectricLossEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","ELEC-004 uniquely retains dielectric-stored-lost-cycle-response with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecDielectricLossEntryWitnesses.witnesses.map ElecDielectricLossEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecDielectricLossEntryGrammar.candidates.map ElecDielectricLossEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecDielectricLossEntryEvidence.registration sourceHash),("census",ElecDielectricLossEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecDielectricLossEntryEvidence.closure ds),("controls",ElecDielectricLossEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecDielectricLossExecution
