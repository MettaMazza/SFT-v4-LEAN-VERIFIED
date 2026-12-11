import SFT.Materials.ExtHighTemperatureStateEntryEvidence
import SFT.Materials.ExtLedgerExperiment
import SFT.Materials.ExtIndependent
namespace SFT.Materials.ExtHighTemperatureStateExecution
open SFT.Host.Canonical
def specification : ExtLedgerExperiment.Spec :=
 let registration := ExtHighTemperatureStateEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","EXT-002 uniquely retains specimen-temperature-state-transition-method-uncertainty-path with complete carrier, condition path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ExtHighTemperatureStateEntryWitnesses.witnesses.map ExtHighTemperatureStateEntryWitnesses.Witness.passed⟩
def empirical := ExtLedgerExperiment.validate specification
def independent := ExtIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ExtHighTemperatureStateEntryGrammar.candidates.map ExtHighTemperatureStateEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ExtHighTemperatureStateEntryEvidence.registration sourceHash),("census",ExtHighTemperatureStateEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ExtHighTemperatureStateEntryEvidence.closure ds),("controls",ExtHighTemperatureStateEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ExtHighTemperatureStateExecution
