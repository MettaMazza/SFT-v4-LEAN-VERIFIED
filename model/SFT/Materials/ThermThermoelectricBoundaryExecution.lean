import SFT.Materials.ThermThermoelectricBoundaryEntryEvidence
import SFT.Materials.ThermLedgerExperiment
import SFT.Materials.ThermIndependent
namespace SFT.Materials.ThermThermoelectricBoundaryExecution
open SFT.Host.Canonical
def specification : ThermLedgerExperiment.Spec :=
 let registration := ThermThermoelectricBoundaryEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","THERM-005 uniquely retains seebeck-squared-temperature-over-resistivity-conductivity-boundary with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ThermThermoelectricBoundaryEntryWitnesses.witnesses.map ThermThermoelectricBoundaryEntryWitnesses.Witness.passed⟩
def empirical := ThermLedgerExperiment.validate specification
def independent := ThermIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ThermThermoelectricBoundaryEntryGrammar.candidates.map ThermThermoelectricBoundaryEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ThermThermoelectricBoundaryEntryEvidence.registration sourceHash),("census",ThermThermoelectricBoundaryEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ThermThermoelectricBoundaryEntryEvidence.closure ds),("controls",ThermThermoelectricBoundaryEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ThermThermoelectricBoundaryExecution
