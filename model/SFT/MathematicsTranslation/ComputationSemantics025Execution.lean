import SFT.MathematicsTranslation.FiniteProductCensus
import SFT.MathematicsTranslation.ComputationSemantics025
import SFT.MathematicsTranslation.Binding2368
import SFT.MathematicsTranslation.SemanticsExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.ComputationSemantics025Execution
open ComputationSemantics.Entry025

def binding := binding2368
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : SemanticsIndependent.witness 25 = true := by first | decide +kernel | rfl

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
  let cs : Coordinates := [("syntax","complete-well-formed-term"), ("semantics","complete-operational-and-compositional-trace"), ("relation","twenty-five-obligation-no-omission-ledger"), ("proof","independently-checkable-judgment"), ("enumeration","literal-complete-product"), ("provenance","there-is-no-nothing-lineage"), ("observation","post-registry-exact-program-execution"), ("boundary","declared-language-or-explicit-translation")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, ComputationSemantics.dimensions]
    refine Admitted.step (c := ⟨"complete-well-formed-term",true,"Every constructor, child and binder is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-operational-and-compositional-trace",true,"Every premise and transition is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"twenty-five-obligation-no-omission-ledger",true,"The relation follows from generated syntax and traces."⟩) rfl ?_
    refine Admitted.step (c := ⟨"independently-checkable-judgment",true,"Every claimed type, equivalence and correctness result is reconstructible."⟩) rfl ?_
    refine Admitted.step (c := ⟨"literal-complete-product",true,"Every registered coordinate combination occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"there-is-no-nothing-lineage",true,"Every dependency traces to the root theorem."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-program-execution",true,"Execution opens only after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-language-or-explicit-translation",true,"The syntax, semantics and translation scope are explicit."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.ComputationSemantics025Execution
