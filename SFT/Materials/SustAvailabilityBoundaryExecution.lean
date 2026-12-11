import SFT.Materials.SustAvailabilityBoundaryEntryEvidence
import SFT.Materials.SustLedgerExperiment
import SFT.Materials.SustIndependent
namespace SFT.Materials.SustAvailabilityBoundaryExecution
open SFT.Host.Canonical
def specification : SustLedgerExperiment.Spec :=
 let registration := SustAvailabilityBoundaryEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","SUST-002 uniquely retains material-available-required-period-source-boundary with complete carrier, lifecycle path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SustAvailabilityBoundaryEntryWitnesses.witnesses.map SustAvailabilityBoundaryEntryWitnesses.Witness.passed⟩
def empirical := SustLedgerExperiment.validate specification
def independent := SustIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SustAvailabilityBoundaryEntryGrammar.candidates.map SustAvailabilityBoundaryEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SustAvailabilityBoundaryEntryEvidence.registration sourceHash),("census",SustAvailabilityBoundaryEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SustAvailabilityBoundaryEntryEvidence.closure ds),("controls",SustAvailabilityBoundaryEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SustAvailabilityBoundaryExecution

namespace SFT.Materials.SustAvailabilityBoundaryExecution
open SustLedgerLaws

theorem shortfallExactly (a r : Nat) :
    supplyRelation a r = "shortfall" ↔ a < r := by
  by_cases h : a ≥ r
  · simp [supplyRelation,h, show ¬ a < r by omega]
  · simp [supplyRelation,h, show a < r by omega]

theorem equalityAndShortfall :
    availability "m" 3 3 "period" "source" =
      .ok ("m",3,3,"period","source","sufficient",true) ∧
    availability "m" 2 3 "period" "source" =
      .ok ("m",2,3,"period","source","shortfall",true) := by
  constructor <;> with_unfolding_all rfl
end SFT.Materials.SustAvailabilityBoundaryExecution
