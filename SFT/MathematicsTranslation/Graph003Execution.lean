import SFT.MathematicsTranslation.Graph003
import SFT.MathematicsTranslation.Binding1733
import SFT.MathematicsTranslation.GraphExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Graph003Execution
open Graph.Entry003

def binding := binding1733
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : GraphIndependent.witness 3 = true := by decide +kernel

theorem exactObservation : observed = true := by decide +kernel

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by decide +kernel

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("carrier","complete-generated-vertices"), ("incidence","cut-flow-dual-custody"), ("orientation","declared-directed-or-undirected-boundary"), ("enumeration","complete-declared-graph-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Graph.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-vertices",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"cut-flow-dual-custody",true,"The relation follows from exact incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-directed-or-undirected-boundary",true,"Orientation custody is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-graph-census",true,"Every declared candidate occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor construction is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Graph003Execution

namespace SFT.MathematicsTranslation.Graph
theorem fourCuts : cutCapacities = [3,3,4,3] := by decide +kernel

theorem uniqueMaximumFlow (sa sb ab atFlow bt : Nat)
    (c₁ : sa ≤ 2) (c₂ : sb ≤ 1) (c₃ : ab ≤ 1)
    (c₄ : atFlow ≤ 1) (c₅ : bt ≤ 2)
    (a : sa = ab + atFlow) (b : sb + ab = bt) :
    sa + sb ≤ 3 ∧
    (sa + sb = 3 ↔ sa = 2 ∧ sb = 1 ∧ ab = 1 ∧ atFlow = 1 ∧ bt = 2) := by
  omega
end SFT.MathematicsTranslation.Graph
