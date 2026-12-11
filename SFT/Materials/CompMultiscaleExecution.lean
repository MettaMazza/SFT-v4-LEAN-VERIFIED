import SFT.Materials.CompMultiscaleEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompMultiscaleExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompMultiscaleEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","COMP-004 uniquely retains scale-model-handoff-composition with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompMultiscaleEntryWitnesses.witnesses.map CompMultiscaleEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompMultiscaleEntryGrammar.candidates.map CompMultiscaleEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompMultiscaleEntryEvidence.registration sourceHash),("census",CompMultiscaleEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompMultiscaleEntryEvidence.closure ds),("controls",CompMultiscaleEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompMultiscaleExecution
