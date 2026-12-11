import SFT.Materials.PhaseTimeTemperatureEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseTimeTemperatureExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseTimeTemperatureEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","PHASE-010 uniquely retains complete-ordered-time-temperature-transformed-carrier-path with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseTimeTemperatureEntryWitnesses.witnesses.map PhaseTimeTemperatureEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseTimeTemperatureEntryGrammar.candidates.map PhaseTimeTemperatureEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseTimeTemperatureEntryEvidence.registration sourceHash),("census",PhaseTimeTemperatureEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseTimeTemperatureEntryEvidence.closure ds),("controls",PhaseTimeTemperatureEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseTimeTemperatureExecution
