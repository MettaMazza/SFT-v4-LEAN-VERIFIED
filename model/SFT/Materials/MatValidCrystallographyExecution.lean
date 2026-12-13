import SFT.Materials.MatValidCrystallographyEntryEvidence
import SFT.Materials.MatValidExperiment
import SFT.Materials.MatValidIndependent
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
  rw [List.length_take]
  omega

theorem sameLengthReplacement {α : Type} (x y : α) (xs : List α) (different : x ≠ y) :
    (x :: xs).length = (y :: xs).length ∧ x :: xs ≠ y :: xs := by
  simp [different]
end SFT.Materials.MatValidCrystallographyExecution
