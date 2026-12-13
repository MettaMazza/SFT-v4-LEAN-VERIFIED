import SFT.Materials.ElecMixedTransportEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecMixedTransportExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecMixedTransportEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","ELEC-006 uniquely retains simultaneous-ionic-electronic-complementary-transport with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecMixedTransportEntryWitnesses.witnesses.map ElecMixedTransportEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecMixedTransportEntryGrammar.candidates.map ElecMixedTransportEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecMixedTransportEntryEvidence.registration sourceHash),("census",ElecMixedTransportEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecMixedTransportEntryEvidence.closure ds),("controls",ElecMixedTransportEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecMixedTransportExecution
