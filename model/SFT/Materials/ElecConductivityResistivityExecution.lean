import SFT.Materials.ElecConductivityResistivityEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecConductivityResistivityExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecConductivityResistivityEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","ELEC-001 uniquely retains reciprocal-conductivity-resistivity-specimen-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecConductivityResistivityEntryWitnesses.witnesses.map ElecConductivityResistivityEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecConductivityResistivityEntryGrammar.candidates.map ElecConductivityResistivityEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecConductivityResistivityEntryEvidence.registration sourceHash),("census",ElecConductivityResistivityEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecConductivityResistivityEntryEvidence.closure ds),("controls",ElecConductivityResistivityEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecConductivityResistivityExecution
