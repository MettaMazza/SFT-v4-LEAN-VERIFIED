import SFT.Materials.ProcEpitaxyEntryEvidence
import SFT.Materials.ProcLedgerExperiment
import SFT.Materials.ProcIndependent
namespace SFT.Materials.ProcEpitaxyExecution
open SFT.Host.Canonical
def specification : ProcLedgerExperiment.Spec :=
 let registration := ProcEpitaxyEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","PROC-006 uniquely retains film-substrate-orientation-least-joint-recurrence with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ProcEpitaxyEntryWitnesses.witnesses.map ProcEpitaxyEntryWitnesses.Witness.passed⟩
def empirical := ProcLedgerExperiment.validate specification
def independent := ProcIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ProcEpitaxyEntryGrammar.candidates.map ProcEpitaxyEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ProcEpitaxyEntryEvidence.registration sourceHash),("census",ProcEpitaxyEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ProcEpitaxyEntryEvidence.closure ds),("controls",ProcEpitaxyEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ProcEpitaxyExecution

namespace SFT.Materials.ProcEpitaxyExecution
open ProcLedgerLaws

theorem firstHitLeast (test : Nat → Bool) (fuel start witness : Nat)
    (lo : start ≤ witness) (hi : witness < start + fuel) (ok : test witness = true) :
    ∃ n, firstHit test start fuel = some n ∧ start ≤ n ∧ n ≤ witness ∧
      test n = true ∧ ∀ i, start ≤ i → i < n → test i = false := by
  induction fuel generalizing start with
  | zero => omega
  | succ fuel ih =>
    cases h : test start with
    | true =>
      exact ⟨start, by simp [firstHit,h], Nat.le_refl _, lo, h, by intros; omega⟩
    | false =>
      have ne : start ≠ witness := by
        intro e
        subst witness
        simp [h] at ok
      obtain ⟨n,found,left,right,hit,prior⟩ :=
        ih (start+1) (by omega) (by omega)
      refine ⟨n, by simp [firstHit,h,found], by omega, right, hit, ?_⟩
      intro i lower upper
      by_cases e : i = start
      · exact e.symm ▸ h
      · exact prior i (by omega) upper

theorem jointLeast (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    ∃ n, firstHit (joint a b) 1 (a*b) = some n ∧ 1 ≤ n ∧ n ≤ a*b ∧
      joint a b n = true ∧ ∀ i, 1 ≤ i → i < n → joint a b i = false := by
  have hp := Nat.mul_pos ha hb
  exact firstHitLeast (joint a b) (a*b) 1 (a*b) (by omega) (by omega)
    (by simp [joint, Nat.mul_mod_right, Nat.mul_mod_left])
end SFT.Materials.ProcEpitaxyExecution
