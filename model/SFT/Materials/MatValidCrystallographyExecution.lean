import SFT.Materials.MatValidCrystallographyEntryEvidence
import SFT.Materials.MatValidExperiment
import SFT.Materials.MatValidIndependent
set_option backward.match.sparseCases false
namespace SFT.Materials.MatValidCrystallographyExecution
open SFT.Host.Canonical
def specification : MatValidExperiment.Spec :=
 let registration := MatValidCrystallographyEntryEvidence.registrationData ""
 ⟨registration.claimId,"001",MatValidCrystallography.members,registration.dependencies,
  (["authority", "relation", "custody", "results", "closure", "formal", "controls", "extension"] : List String).map (fun key => (key,[false,true])),
  MatValidCrystallographyEntryWitnesses.witnesses.map MatValidCrystallographyEntryWitnesses.Witness.passed⟩
def empirical := MatValidExperiment.validate specification
def independent := MatValidIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatValidCrystallographyEntryGrammar.candidates.map MatValidCrystallographyEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatValidCrystallographyEntryEvidence.registration sourceHash),("census",MatValidCrystallographyEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatValidCrystallographyEntryEvidence.closure ds),("controls",MatValidCrystallographyEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatValidCrystallographyExecution

namespace SFT.Materials.MatValidCrystallographyExecution
theorem omissionLength {α : Type} (xs : List α) (n : Nat)
    (registered : xs.length = n) (nonempty : 0 < n) :
    (xs.take (xs.length - 1)).length + 1 = n ∧
    (xs.take (xs.length - 1)).length ≠ n := by
  subst n
  have len (ys : List α) (k : Nat) (h : k ≤ ys.length) : (ys.take k).length = k := by
    induction k generalizing ys with
    | zero => rfl
    | succ k ih =>
      cases ys with
      | nil => cases h
      | cons y ys => exact congrArg Nat.succ (ih ys (Nat.le_of_succ_le_succ h))
  rw [len _ _ (Nat.sub_le _ _)]
  cases e : xs.length with
  | zero => rw [e] at nonempty; cases nonempty
  | succ k => exact ⟨rfl,Nat.ne_of_lt (Nat.lt_succ_self _)⟩


theorem sameLengthReplacement {α : Type} (x y : α) (xs : List α) (different : x ≠ y) :
    (x :: xs).length = (y :: xs).length ∧ x :: xs ≠ y :: xs := by
  exact ⟨rfl,fun h => different (List.cons.inj h).1⟩
end SFT.Materials.MatValidCrystallographyExecution
