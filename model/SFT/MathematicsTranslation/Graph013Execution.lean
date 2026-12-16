import SFT.MathematicsTranslation.Graph013
import SFT.MathematicsTranslation.Binding1743
import SFT.MathematicsTranslation.GraphExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Graph013Execution
open Graph.Entry013

def binding := binding1743
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : GraphIndependent.witness 13 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-generated-vertices"), ("incidence","even-walk-mode-correspondence"), ("orientation","declared-directed-or-undirected-boundary"), ("enumeration","complete-declared-graph-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Graph.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-vertices",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"even-walk-mode-correspondence",true,"The relation follows from exact incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-directed-or-undirected-boundary",true,"Orientation custody is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-graph-census",true,"Every declared candidate occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor construction is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Graph013Execution

namespace SFT.MathematicsTranslation.Graph

private def adjacentIn (es : List Edge) (x y : Nat) :=
  es.contains (x,y) || es.contains (y,x)

private def twoStepWalkCounts (vs : List Nat) (es : List Edge) :=
  vs.map fun x => vs.map fun y =>
    (vs.filter fun z => adjacentIn es x z && adjacentIn es z y).length

theorem completeFourWalkMatrix : twoStepWalkCounts vertices (edgesOf vertices) = matrix := by
  decide +kernel

theorem completeFourAction (a b c d : Nat) :
    mv matrix [a,b,c,d] =
    let twice := 2*(a+b+c+d)
    [twice+a,twice+b,twice+c,twice+d] := by
  change [3*a+(2*b+(2*c+(2*d+0))),2*a+(3*b+(2*c+(2*d+0))),
    2*a+(2*b+(3*c+(2*d+0))),2*a+(2*b+(2*c+(3*d+0)))] = _
  have three (x : Nat) : 3*x = 2*x+x := Nat.succ_mul 2 x
  dsimp only
  rw [three,three,three,three,Nat.mul_add,Nat.mul_add,Nat.mul_add]
  have move (x y z : Nat) : x+(y+z) = (x+y)+z := (Nat.add_assoc _ _ _).symm
  conv => lhs; simp only [Nat.add_zero,move]
  rw [Nat.add_right_comm (2*a) a,Nat.add_right_comm _ a,Nat.add_right_comm _ a,
    Nat.add_right_comm _ b,Nat.add_right_comm _ b,Nat.add_right_comm _ c]


end SFT.MathematicsTranslation.Graph
