import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ComputationValidation012
import SFT.MathematicsTranslation.Binding2482
import SFT.MathematicsTranslation.ValidationTotalsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.ComputationValidation012Execution
open ComputationValidation.Entry012

def binding := binding2482
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : ValidationTotalsIndependent.witness 12 = true := by first | decide +kernel | rfl

theorem exactObservation : observed = true := by first | decide +kernel | rfl

def joinedCheck : Bool :=
  FiniteProductCensus.join (FormalKernel.candidateRecords spec) (survivorId spec)

theorem distinctNamesAndOneSurvivor : joinedCheck = true :=
  FiniteProductCensus.formal spec (by first | decide +kernel | rfl) (by decide +kernel) (by decide +kernel)

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("census","complete-frozen-obligation-map"), ("receipts","exact-current-receipt-replay"), ("relation","classical-computation-grand-lock-vector"), ("controls","all-controls-and-independent-certificates"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","complete-post-registry-observation-ledger"), ("boundary","explicit-theorem-census-handoff-boundary")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, ComputationValidation.dimensions]
    refine Admitted.step (c := ⟨"complete-frozen-obligation-map",true,"Every obligation is owned once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"exact-current-receipt-replay",true,"Every receipt identity reproduces."⟩) rfl ?_
    refine Admitted.step (c := ⟨"classical-computation-grand-lock-vector",true,"The validation vector is evidence-bound."⟩) rfl ?_
    refine Admitted.step (c := ⟨"all-controls-and-independent-certificates",true,"Every claim has both."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every evidence coordinate occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Every dependency reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-post-registry-observation-ledger",true,"All rows remain."⟩) rfl ?_
    refine Admitted.step (c := ⟨"explicit-theorem-census-handoff-boundary",true,"Every boundary is retained."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.ComputationValidation012Execution
