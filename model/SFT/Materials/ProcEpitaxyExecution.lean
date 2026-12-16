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
  | zero => exact False.elim (Nat.not_lt_of_ge lo hi)
  | succ fuel ih =>
    cases h : test start with
    | true =>
      exact ⟨start, by rw [firstHit,h]; rfl, Nat.le_refl _, lo, h, fun _ l u => False.elim (Nat.not_lt_of_ge l u)⟩
    | false =>
      have ne : start ≠ witness := by
        intro e
        subst witness
        exact Bool.noConfusion (h.symm.trans ok)
      obtain ⟨n,found,left,right,hit,prior⟩ :=
        ih (start+1) (Nat.lt_of_le_of_ne lo ne) (by rw [Nat.succ_add]; exact hi)
      refine ⟨n, by rw [firstHit,h]; exact found, Nat.le_trans (Nat.le_succ _) left, right, hit, ?_⟩
      intro i lower upper
      by_cases e : i = start
      · exact e.symm ▸ h
      · exact prior i (Nat.lt_of_le_of_ne lower (Ne.symm e)) upper

private theorem multiple (d k : Nat) (hd : 0 < d) : d*k % d = 0 := by
  have sum := SFT.Host.NatFraction.remainder_add_mul_quotient (d*k) d hd
  have le : k ≤ d*k/d := by
    apply Nat.le_of_not_lt
    intro lt
    have h := Nat.mul_le_mul_left d lt
    rw [Nat.mul_succ, Nat.add_comm] at h
    have small := Nat.add_lt_add_right (Nat.mod_lt (d*k) hd) (d*(d*k/d))
    rw [sum] at small
    exact Nat.not_lt_of_ge h small
  cases e : d*k%d with
  | zero => rfl
  | succ r =>
    have inc : d*(d*k/d) < r.succ + d*(d*k/d) := Nat.lt_add_of_pos_left (Nat.succ_pos r)
    rw [e] at sum
    rw [sum] at inc
    exact False.elim (Nat.not_lt_of_ge (Nat.mul_le_mul_left d le) inc)

theorem jointLeast (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    ∃ n, firstHit (joint a b) 1 (a*b) = some n ∧ 1 ≤ n ∧ n ≤ a*b ∧
      joint a b n = true ∧ ∀ i, 1 ≤ i → i < n → joint a b i = false := by
  have hp := Nat.mul_pos ha hb
  apply firstHitLeast (joint a b) (a*b) 1 (a*b) hp
  · rw [Nat.one_add]; exact Nat.lt_succ_self _
  · unfold joint
    rw [multiple a b ha, Nat.mul_comm a b, multiple b a hb]; rfl
end SFT.Materials.ProcEpitaxyExecution
