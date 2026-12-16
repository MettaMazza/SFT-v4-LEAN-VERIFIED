import SFT.Materials.SustSubstitutionEntryEvidence
import SFT.Materials.SustLedgerExperiment
import SFT.Materials.SustIndependent
namespace SFT.Materials.SustSubstitutionExecution
open SFT.Host.Canonical
def specification : SustLedgerExperiment.Spec :=
 let registration := SustSubstitutionEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","SUST-008 uniquely retains distinct-material-required-function-condition-preservation with complete carrier, lifecycle path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SustSubstitutionEntryWitnesses.witnesses.map SustSubstitutionEntryWitnesses.Witness.passed⟩
def empirical := SustLedgerExperiment.validate specification
def independent := SustIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SustSubstitutionEntryGrammar.candidates.map SustSubstitutionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SustSubstitutionEntryEvidence.registration sourceHash),("census",SustSubstitutionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SustSubstitutionEntryEvidence.closure ds),("controls",SustSubstitutionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SustSubstitutionExecution

namespace SFT.Materials.SustSubstitutionExecution
open SustLedgerLaws
set_option maxRecDepth 4000

private theorem natSelf (a : Nat) : (a == a) = true := by
  induction a with
  | zero => rfl
  | succ a ih => exact ih
local instance : LawfulBEq Nat where
 rfl := natSelf _
 eq_of_beq := Nat.eq_of_beq_eq_true
theorem functionSetBoundary :
    substitutionRecords "a" "b" [2,1,2] [1,2] [2,2,1] "c" =
      .ok ("a","b",[2,1,2],"c",true) ∧
    substitutionRecords "a" "b" [2,1,2] [1] [2,2,1] "c" =
      .error "substitution invalid" ∧
    substitutionRecords "a" "b" [2,1,2] [1,2] [2,2,1,3] "c" =
      .error "substitution invalid" := by
  refine ⟨?_, ?_, ?_⟩ <;> with_unfolding_all rfl
end SFT.Materials.SustSubstitutionExecution
