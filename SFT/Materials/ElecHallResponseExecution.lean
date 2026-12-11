import SFT.Materials.ElecHallResponseEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecHallResponseExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecHallResponseEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","ELEC-003 uniquely retains hall-current-field-density-thickness-orientation-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecHallResponseEntryWitnesses.witnesses.map ElecHallResponseEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecHallResponseEntryGrammar.candidates.map ElecHallResponseEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecHallResponseEntryEvidence.registration sourceHash),("census",ElecHallResponseEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecHallResponseEntryEvidence.closure ds),("controls",ElecHallResponseEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecHallResponseExecution
