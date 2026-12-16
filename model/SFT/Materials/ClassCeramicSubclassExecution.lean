import SFT.Materials.ClassCeramicSubclassEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassCeramicSubclassExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassCeramicSubclassEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","CLASS-009 uniquely retains structural-functional-composition-process-ceramic-subclasses with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassCeramicSubclassEntryWitnesses.witnesses.map ClassCeramicSubclassEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassCeramicSubclassEntryGrammar.candidates.map ClassCeramicSubclassEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassCeramicSubclassEntryEvidence.registration sourceHash),("census",ClassCeramicSubclassEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassCeramicSubclassEntryEvidence.closure ds),("controls",ClassCeramicSubclassEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassCeramicSubclassExecution

namespace SFT.Materials.ClassCeramicSubclassExecution
open ClassLedgerLaws

theorem sharedResponseRetained (x : String) (s f : Names) (c p : String)
    (hc : c.isEmpty = false) (hp : p.isEmpty = false) :
    ceramic (x :: s) (x :: f) c p =
      .ok (x :: s,x :: f,c,p,false) := by
  unfold ceramic
  rw [hc,hp]
  have elem : (x :: f).contains x = true := by
    change List.elem x (x :: f) = true
    rw [List.elem.eq_2, show (x == x) = true from decide_eq_true (rfl : x = x)]
  rw [List.any.eq_2,elem]
  rfl

end SFT.Materials.ClassCeramicSubclassExecution
