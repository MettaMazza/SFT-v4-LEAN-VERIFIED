import SFT.Materials.MicroBoundarySegregationEntryEvidence
import SFT.Materials.MicroExperiment
import SFT.Materials.MicroIndependent
namespace SFT.Materials.MicroBoundarySegregationExecution
open SFT.Host.Canonical
def specification : MicroExperiment.Spec :=
 let registration := MicroBoundarySegregationEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","MICRO-005 uniquely retains species-wise-bulk-boundary-part-comparison with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MicroBoundarySegregationEntryWitnesses.witnesses.map MicroBoundarySegregationEntryWitnesses.Witness.passed⟩
def empirical := MicroExperiment.validate specification
def independent := MicroIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MicroBoundarySegregationEntryGrammar.candidates.map MicroBoundarySegregationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MicroBoundarySegregationEntryEvidence.registration sourceHash),("census",MicroBoundarySegregationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MicroBoundarySegregationEntryEvidence.closure ds),("controls",MicroBoundarySegregationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MicroBoundarySegregationExecution
