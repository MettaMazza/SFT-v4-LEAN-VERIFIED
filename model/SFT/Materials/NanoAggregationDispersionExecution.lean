import SFT.Materials.NanoAggregationDispersionEntryEvidence
import SFT.Materials.NanoLedgerExperiment
import SFT.Materials.NanoIndependent
namespace SFT.Materials.NanoAggregationDispersionExecution
open SFT.Host.Canonical
def specification : NanoLedgerExperiment.Spec :=
 let registration := NanoAggregationDispersionEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","NANO-010 uniquely retains particle-cluster-medium-condition-complete-custody with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  NanoAggregationDispersionEntryWitnesses.witnesses.map NanoAggregationDispersionEntryWitnesses.Witness.passed⟩
def empirical := NanoLedgerExperiment.validate specification
def independent := NanoIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := NanoAggregationDispersionEntryGrammar.candidates.map NanoAggregationDispersionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",NanoAggregationDispersionEntryEvidence.registration sourceHash),("census",NanoAggregationDispersionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",NanoAggregationDispersionEntryEvidence.closure ds),("controls",NanoAggregationDispersionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.NanoAggregationDispersionExecution

namespace SFT.Materials.NanoAggregationDispersionExecution
open NanoLedgerLaws
set_option maxRecDepth 4000
theorem partitionBoundaries :
    aggregation ["a","b"] [[],["b","a"]] "m" ["x","y"] =
      .ok (["a","b"],[[],["b","a"]],"m",["x","y"],2,true) ∧
    aggregation ["a","b"] [["a","b"],["a"]] "m" ["x","y"] =
      .error "every particle must occur in exactly one cluster" ∧
    aggregation ["a","b"] [["a"]] "m" ["x","y"] =
      .error "every particle must occur in exactly one cluster" ∧
    aggregation ["a","b"] [["a","b","c"]] "m" ["x","y"] =
      .error "every particle must occur in exactly one cluster" := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> with_unfolding_all rfl
end SFT.Materials.NanoAggregationDispersionExecution
