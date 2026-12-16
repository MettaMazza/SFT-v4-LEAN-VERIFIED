import SFT.Materials.SoftResponsiveEntryEvidence
import SFT.Materials.SoftLedgerExperiment
import SFT.Materials.SoftIndependent
namespace SFT.Materials.SoftResponsiveExecution
open SFT.Host.Canonical
def specification : SoftLedgerExperiment.Spec :=
 let registration := SoftResponsiveEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","SOFT-009 uniquely retains stimulus-before-after-response-reversible-history with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SoftResponsiveEntryWitnesses.witnesses.map SoftResponsiveEntryWitnesses.Witness.passed⟩
def empirical := SoftLedgerExperiment.validate specification
def independent := SoftIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SoftResponsiveEntryGrammar.candidates.map SoftResponsiveEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SoftResponsiveEntryEvidence.registration sourceHash),("census",SoftResponsiveEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SoftResponsiveEntryEvidence.closure ds),("controls",SoftResponsiveEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SoftResponsiveExecution

namespace SFT.Materials.SoftResponsiveExecution
open SoftLedgerLaws
private theorem natSelf (a : Nat) : (a == a) = true := by
  induction a with
  | zero => rfl
  | succ a ih => exact ih
local instance : LawfulBEq Nat where
 rfl := natSelf _
 eq_of_beq := Nat.eq_of_beq_eq_true
theorem numericStatesRetainHistory {α : Type} (x y z : α) (tail : List α) :
    responsiveRecords "heat" (0 : Nat) 1 2 3 (x :: y :: z :: tail) =
      .ok ("heat",0,1,2,3,x :: y :: z :: tail,MechanicalLedgerLaws.ratio 3 2,true) := by
  with_unfolding_all rfl
end SFT.Materials.SoftResponsiveExecution
