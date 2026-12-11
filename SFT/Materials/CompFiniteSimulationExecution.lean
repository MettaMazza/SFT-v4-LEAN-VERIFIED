import SFT.Materials.CompFiniteSimulationEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompFiniteSimulationExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompFiniteSimulationEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","COMP-003 uniquely retains initial-state-transition-finite-trace with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompFiniteSimulationEntryWitnesses.witnesses.map CompFiniteSimulationEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompFiniteSimulationEntryGrammar.candidates.map CompFiniteSimulationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompFiniteSimulationEntryEvidence.registration sourceHash),("census",CompFiniteSimulationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompFiniteSimulationEntryEvidence.closure ds),("controls",CompFiniteSimulationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompFiniteSimulationExecution
