import SFT.Materials.ElecBandAlignmentEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecBandAlignmentExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecBandAlignmentEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","ELEC-008 uniquely retains two-level-offset-held-order-interface-alignment with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecBandAlignmentEntryWitnesses.witnesses.map ElecBandAlignmentEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecBandAlignmentEntryGrammar.candidates.map ElecBandAlignmentEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecBandAlignmentEntryEvidence.registration sourceHash),("census",ElecBandAlignmentEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecBandAlignmentEntryEvidence.closure ds),("controls",ElecBandAlignmentEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecBandAlignmentExecution
