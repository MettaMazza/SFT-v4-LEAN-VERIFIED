import SFT.Materials.ElecElectrochemicalInsertionEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecElectrochemicalInsertionExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecElectrochemicalInsertionEntryEvidence.registrationData ""
 ⟨registration.claimId,"012","ELEC-012 uniquely retains host-inserted-removed-operando-state-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecElectrochemicalInsertionEntryWitnesses.witnesses.map ElecElectrochemicalInsertionEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecElectrochemicalInsertionEntryGrammar.candidates.map ElecElectrochemicalInsertionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecElectrochemicalInsertionEntryEvidence.registration sourceHash),("census",ElecElectrochemicalInsertionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecElectrochemicalInsertionEntryEvidence.closure ds),("controls",ElecElectrochemicalInsertionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecElectrochemicalInsertionExecution
