import SFT.Materials.ExtHighPressureStateEntryEvidence
import SFT.Materials.ExtLedgerExperiment
import SFT.Materials.ExtIndependent
namespace SFT.Materials.ExtHighPressureStateExecution
open SFT.Host.Canonical
def specification : ExtLedgerExperiment.Spec :=
 let registration := ExtHighPressureStateEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","EXT-001 uniquely retains specimen-pressure-state-transition-method-uncertainty-path with complete carrier, condition path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ExtHighPressureStateEntryWitnesses.witnesses.map ExtHighPressureStateEntryWitnesses.Witness.passed⟩
def empirical := ExtLedgerExperiment.validate specification
def independent := ExtIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ExtHighPressureStateEntryGrammar.candidates.map ExtHighPressureStateEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ExtHighPressureStateEntryEvidence.registration sourceHash),("census",ExtHighPressureStateEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ExtHighPressureStateEntryEvidence.closure ds),("controls",ExtHighPressureStateEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ExtHighPressureStateExecution

namespace SFT.Materials.ExtHighPressureStateExecution
open ExtLedgerLaws
theorem singlePressureState {σ : Type} (x : σ) :
    taggedRecords (fun u : Nat => u == 0) "pressure" "s" [1] [x]
      ([] : List (List Nat)) "m" 2 =
      .ok (⟨"s",[1],[x],[],"m",2,true⟩,"pressure",true) := by
  with_unfolding_all rfl
end SFT.Materials.ExtHighPressureStateExecution
