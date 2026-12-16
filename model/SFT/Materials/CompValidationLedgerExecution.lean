import SFT.Materials.CompValidationLedgerEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompValidationLedgerExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompValidationLedgerEntryEvidence.registrationData ""
 ⟨registration.claimId,"012","COMP-012 uniquely retains prediction-observation-unit-uncertainty-source-all-results with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompValidationLedgerEntryWitnesses.witnesses.map CompValidationLedgerEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompValidationLedgerEntryGrammar.candidates.map CompValidationLedgerEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompValidationLedgerEntryEvidence.registration sourceHash),("census",CompValidationLedgerEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompValidationLedgerEntryEvidence.closure ds),("controls",CompValidationLedgerEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompValidationLedgerExecution

namespace SFT.Materials.CompValidationLedgerExecution
open CompLedgerLaws

theorem adverseCount {α : Type} [BEq α] (rs : List (Observation α)) :
    rs.length - (rs.filter (fun r => r.2.1 == r.2.2.1)).length =
      (rs.filter (fun r => !(r.2.1 == r.2.2.1))).length := by
  have sub (a b : Nat) : a + b - a = b := by
    induction a with
    | zero => rw [Nat.zero_add]; rfl
    | succ a ih => rw [Nat.succ_add,Nat.succ_sub_succ_eq_sub]; exact ih
  let f := fun r : Observation α => r.2.1 == r.2.2.1
  let g := fun r : Observation α => !(f r)
  have counts : (rs.filter f).length + (rs.filter g).length = rs.length := by
    induction rs with
    | nil => rfl
    | cons r rs ih =>
      rw [List.filter.eq_2,List.filter.eq_2,show g r = !(f r) from rfl]
      cases f r with
      | false => exact congrArg Nat.succ ih
      | true =>
        change (rs.filter f).length.succ + (rs.filter g).length = _
        rw [Nat.succ_add]; exact congrArg Nat.succ ih
  rw [← counts]
  exact sub _ _

theorem bothUniformLedgersRejected :
    validation [("a",1,1,"u","q","s"),("b",2,2,"u","q","s")] =
      .error "favourable and adverse rows required" ∧
    validation [("a",1,2,"u","q","s"),("b",2,1,"u","q","s")] =
      .error "favourable and adverse rows required" := by
  constructor <;> with_unfolding_all rfl
end SFT.Materials.CompValidationLedgerExecution

namespace SFT.Materials.CompValidationLedgerExecution
open CompLedgerLaws
private theorem natSelf (a : Nat) : (a == a) = true := by
  induction a with
  | zero => rfl
  | succ a ih => exact ih
local instance : LawfulBEq Nat where
 rfl := natSelf _
 eq_of_beq := Nat.eq_of_beq_eq_true
theorem numericUncertainty :
    validationRecords (fun a b : Nat => a == b) String.isEmpty
      (fun q : Nat => q == 0) String.isEmpty
      [(1,3,4,"u",2,"s"),(2,3,3,"u",1,"t")] =
      .ok ([(1,3,4,"u",2,"s"),(2,3,3,"u",1,"t")],1,1,true) := by
  with_unfolding_all rfl
end SFT.Materials.CompValidationLedgerExecution
