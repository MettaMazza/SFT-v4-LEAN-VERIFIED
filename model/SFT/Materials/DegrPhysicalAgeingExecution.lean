import SFT.Host.RationalArithmetic
import SFT.Materials.DegrPhysicalAgeingEntryEvidence
import SFT.Materials.DegrLedgerExperiment
import SFT.Materials.DegrIndependent
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.DegrPhysicalAgeingExecution
open SFT.Host.Canonical
def specification : DegrLedgerExperiment.Spec :=
 let registration := DegrPhysicalAgeingEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","DEGR-008 uniquely retains property-condition-time-direction-rational-drift with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  DegrPhysicalAgeingEntryWitnesses.witnesses.map DegrPhysicalAgeingEntryWitnesses.Witness.passed⟩
def empirical := DegrLedgerExperiment.validate specification
def independent := DegrIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := DegrPhysicalAgeingEntryGrammar.candidates.map DegrPhysicalAgeingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",DegrPhysicalAgeingEntryEvidence.registration sourceHash),("census",DegrPhysicalAgeingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",DegrPhysicalAgeingEntryEvidence.closure ds),("controls",DegrPhysicalAgeingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.DegrPhysicalAgeingExecution

namespace SFT.Materials.DegrPhysicalAgeingExecution
open DegrLedgerLaws
set_option maxRecDepth 4000
set_option maxHeartbeats 1000000

theorem directionIsRecorded :
    ageing 2 3 "modulus" ["initial","later"] "decrease" =
      .ok (2,3,"modulus",["initial","later"],"decrease",3/2,true) ∧
    ageing 3 2 "modulus" ["initial","later"] "increase" =
      .ok (3,2,"modulus",["initial","later"],"increase",2/3,true) ∧
    ageing 2 2 "modulus" ["initial","later"] "increase" =
      .error "ageing record invalid" ∧
    ageing 2 3 "modulus" ["initial","later"] "other" =
      .error "ageing record invalid" := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> with_unfolding_all rfl

theorem conversionPrecedence (e₁ e₂ : String) :
    ageingRecords (fun _ => .error e₁) (fun _ => .error e₂) () () "" [0] "" = .error e₁ ∧
    ageingRecords (fun _ => .ok 0) (fun _ => .error e₂) () () "" [0] "" = .error e₂ := by
  constructor <;> with_unfolding_all rfl
end SFT.Materials.DegrPhysicalAgeingExecution
