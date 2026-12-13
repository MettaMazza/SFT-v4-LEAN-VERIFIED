import SFT.Materials.CompPhaseFieldEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompPhaseFieldExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompPhaseFieldEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","COMP-009 uniquely retains cell-state-update-boundary-phasefield with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompPhaseFieldEntryWitnesses.witnesses.map CompPhaseFieldEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompPhaseFieldEntryGrammar.candidates.map CompPhaseFieldEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompPhaseFieldEntryEvidence.registration sourceHash),("census",CompPhaseFieldEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompPhaseFieldEntryEvidence.closure ds),("controls",CompPhaseFieldEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompPhaseFieldExecution
