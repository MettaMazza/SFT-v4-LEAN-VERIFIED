import SFT.Materials.SustCircularFlowEntryEvidence
import SFT.Materials.SustLedgerExperiment
import SFT.Materials.SustIndependent
namespace SFT.Materials.SustCircularFlowExecution
open SFT.Host.Canonical
def specification : SustLedgerExperiment.Spec :=
 let registration := SustCircularFlowEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","SUST-005 uniquely retains node-transfer-amount-material-boundary-network with complete carrier, lifecycle path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SustCircularFlowEntryWitnesses.witnesses.map SustCircularFlowEntryWitnesses.Witness.passed⟩
def empirical := SustLedgerExperiment.validate specification
def independent := SustIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SustCircularFlowEntryGrammar.candidates.map SustCircularFlowEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SustCircularFlowEntryEvidence.registration sourceHash),("census",SustCircularFlowEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SustCircularFlowEntryEvidence.closure ds),("controls",SustCircularFlowEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SustCircularFlowExecution

namespace SFT.Materials.SustCircularFlowExecution
open SustLedgerLaws
set_option maxRecDepth 4000
theorem transferIdentityBoundary :
    circular ["a","b"] [("a","b",1,"m"),("a","b",2,"m")] "scope" =
      .ok (["a","b"],[("a","b",1,"m"),("a","b",2,"m")],"scope",true) ∧
    circular ["a","a","b"] [("a","b",1,"m")] "scope" = .error "circular flow invalid" ∧
    circular ["a","b"] [("a","a",1,"m")] "scope" = .error "circular flow invalid" ∧
    circular ["a","b"] [("a","c",1,"m")] "scope" = .error "circular flow invalid" := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> with_unfolding_all rfl
end SFT.Materials.SustCircularFlowExecution
