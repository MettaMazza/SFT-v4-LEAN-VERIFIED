import SFT.MathematicsTranslation.Topology001
import SFT.MathematicsTranslation.Binding1803
import SFT.MathematicsTranslation.TopologyExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Topology001Execution
open Topology.Entry001

def binding := binding1803
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

private theorem union00 : Topology.union [] [] = [] := by
  change ([] : List Nat).mergeSort _ = []
  apply List.mergeSort_of_pairwise
  decide +kernel

private theorem union01 : Topology.union [] [1] = [1] := by
  change ([1] : List Nat).mergeSort _ = [1]
  apply List.mergeSort_of_pairwise
  decide +kernel

private theorem union02 : Topology.union [] [1,2] = [1,2] := by
  change ([1,2] : List Nat).mergeSort _ = [1,2]
  apply List.mergeSort_of_pairwise
  decide +kernel

private theorem union10 : Topology.union [1] [] = [1] := by
  change ([1] : List Nat).mergeSort _ = [1]
  apply List.mergeSort_of_pairwise
  decide +kernel

private theorem union11 : Topology.union [1] [1] = [1] := by
  change ([1] : List Nat).mergeSort _ = [1]
  apply List.mergeSort_of_pairwise
  decide +kernel

private theorem union12 : Topology.union [1] [1,2] = [1,2] := by
  change ([1,2] : List Nat).mergeSort _ = [1,2]
  apply List.mergeSort_of_pairwise
  decide +kernel

private theorem union20 : Topology.union [1,2] [] = [1,2] := by
  change ([1,2] : List Nat).mergeSort _ = [1,2]
  apply List.mergeSort_of_pairwise
  decide +kernel

private theorem union21 : Topology.union [1,2] [1] = [1,2] := by
  change ([1,2] : List Nat).mergeSort _ = [1,2]
  apply List.mergeSort_of_pairwise
  decide +kernel

private theorem union22 : Topology.union [1,2] [1,2] = [1,2] := by
  change ([1,2] : List Nat).mergeSort _ = [1,2]
  apply List.mergeSort_of_pairwise
  decide +kernel

theorem exactObservation : observed = true := by
  change ([[],[[]],[[1]],[[1,2]],[[],[1]],[[],[1,2]],[[1],[1,2]],[[],[1],[1,2]]].all fun f => Topology.opens.contains (f.foldl Topology.union []) &&
    Topology.opens.contains (f.foldl Topology.inter [1,2])) = true
  simp only [List.all_cons, List.all_nil, List.foldl_cons, List.foldl_nil, union00, union01, union02, union10, union11, union12, union20, union21, union22]
  decide +kernel

theorem independentObservation : TopologyIndependent.witness 1 = true := exactObservation

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by
  simp only [joinedCheck, spec, exactObservation]
  decide +kernel

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("support","complete-generated-support"), ("relation","finite-open-support-closure"), ("absence","structural-absence-boundary"), ("enumeration","complete-declared-topology-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-complex-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Topology.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-support",true,"Every carrier is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-open-support-closure",true,"The relation follows from exact observation."⟩) rfl ?_
    refine Admitted.step (c := ⟨"structural-absence-boundary",true,"Absence is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-topology-census",true,"Every family is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-complex-successor-certificate",true,"Cell extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Topology001Execution
