import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.QuantumRecords014
import SFT.MathematicsTranslation.Binding2204
import SFT.MathematicsTranslation.QuantumRecordsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumRecords014Execution
open QuantumRecords.Entry014

def binding := binding2204
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : QuantumRecordsIndependent.witness 14 = true := by first | decide +kernel | rfl

theorem exactObservation : observed = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("support","complete-generated-support"), ("correspondence","information-support-quantum-coding-handoff"), ("record","complete-observation-record-custody"), ("ownership","support-only-ownership-boundary"), ("enumeration","complete-declared-correspondence-product"), ("provenance","root-bound-forward-forcing"), ("target","post-registry-exact-observation"), ("extension","finite-successor-or-explicit-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, QuantumRecords.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-support",true,"Every support form is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"information-support-quantum-coding-handoff",true,"The exact generated relation supplies the correspondence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-observation-record-custody",true,"Every class and predecessor is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"support-only-ownership-boundary",true,"Operational dynamics remain downstream."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-correspondence-product",true,"Every support/relation cell is generated once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The derivation reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Extension and its limit are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.QuantumRecords014Execution
