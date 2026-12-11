import SFT.Materials.ElecCarrierConfinementEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecCarrierConfinementExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecCarrierConfinementEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","ELEC-009 uniquely retains below-barrier-layer-held-carrier-confinement with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecCarrierConfinementEntryWitnesses.witnesses.map ElecCarrierConfinementEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecCarrierConfinementEntryGrammar.candidates.map ElecCarrierConfinementEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecCarrierConfinementEntryEvidence.registration sourceHash),("census",ElecCarrierConfinementEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecCarrierConfinementEntryEvidence.closure ds),("controls",ElecCarrierConfinementEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecCarrierConfinementExecution
