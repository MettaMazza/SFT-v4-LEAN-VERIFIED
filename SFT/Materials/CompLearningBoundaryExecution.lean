import SFT.Materials.CompLearningBoundaryEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompLearningBoundaryExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompLearningBoundaryEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","COMP-007 uniquely retains training-test-prediction-method-all-outcomes with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompLearningBoundaryEntryWitnesses.witnesses.map CompLearningBoundaryEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompLearningBoundaryEntryGrammar.candidates.map CompLearningBoundaryEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompLearningBoundaryEntryEvidence.registration sourceHash),("census",CompLearningBoundaryEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompLearningBoundaryEntryEvidence.closure ds),("controls",CompLearningBoundaryEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompLearningBoundaryExecution
