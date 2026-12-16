import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.InferenceForms008
import SFT.MathematicsTranslation.Binding2164
import SFT.MathematicsTranslation.InferenceFormsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.InferenceForms008Execution
open InferenceForms.Entry008

def binding := binding2164
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : InferenceFormsIndependent.witness 8 = true := by decide +kernel

theorem exactObservation : observed = true := by decide +kernel

def joinedCheck : Bool :=
  FiniteProductCensus.join (InformationKernel.candidateRecords spec) (survivorId spec)

theorem distinctNamesAndOneSurvivor : joinedCheck = true :=
  FiniteProductCensus.info spec (by first | decide +kernel | rfl) (by decide +kernel) (by decide +kernel)

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("hypothesis","complete-registered-hypothesis-support"), ("relation","compatibility-multiplicity-correspondence"), ("evidence","source-bound-evidence-record"), ("decision","structural-support-decision"), ("enumeration","complete-declared-inference-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, InferenceForms.dimensions]
    refine Admitted.step (c := ⟨"complete-registered-hypothesis-support",true,"Every hypothesis is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"compatibility-multiplicity-correspondence",true,"The complete compatibility relation supplies the law."⟩) rfl ?_
    refine Admitted.step (c := ⟨"source-bound-evidence-record",true,"Every evidence item is preregistered and retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"structural-support-decision",true,"The complete class forces decision or nondecision."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-inference-product",true,"Every hypothesis/evidence/decision cell is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.InferenceForms008Execution
