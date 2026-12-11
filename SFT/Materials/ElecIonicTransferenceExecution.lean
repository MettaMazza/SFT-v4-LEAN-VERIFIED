import SFT.Materials.ElecIonicTransferenceEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecIonicTransferenceExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecIonicTransferenceEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","ELEC-005 uniquely retains species-labelled-ionic-transference-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecIonicTransferenceEntryWitnesses.witnesses.map ElecIonicTransferenceEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecIonicTransferenceEntryGrammar.candidates.map ElecIonicTransferenceEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecIonicTransferenceEntryEvidence.registration sourceHash),("census",ElecIonicTransferenceEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecIonicTransferenceEntryEvidence.closure ds),("controls",ElecIonicTransferenceEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecIonicTransferenceExecution
