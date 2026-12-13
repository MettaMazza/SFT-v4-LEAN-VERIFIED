import SFT.Materials.SoftColloidAggregationEntryEvidence
import SFT.Materials.SoftLedgerExperiment
import SFT.Materials.SoftIndependent
namespace SFT.Materials.SoftColloidAggregationExecution
open SFT.Host.Canonical
def specification : SoftLedgerExperiment.Spec :=
 let registration := SoftColloidAggregationEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","SOFT-001 uniquely retains free-aggregated-interaction-condition-colloid-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SoftColloidAggregationEntryWitnesses.witnesses.map SoftColloidAggregationEntryWitnesses.Witness.passed⟩
def empirical := SoftLedgerExperiment.validate specification
def independent := SoftIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SoftColloidAggregationEntryGrammar.candidates.map SoftColloidAggregationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SoftColloidAggregationEntryEvidence.registration sourceHash),("census",SoftColloidAggregationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SoftColloidAggregationEntryEvidence.closure ds),("controls",SoftColloidAggregationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SoftColloidAggregationExecution
