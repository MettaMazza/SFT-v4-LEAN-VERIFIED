import SFT.MathematicsTranslation.Topology013
import SFT.MathematicsTranslation.Binding1815
import SFT.MathematicsTranslation.TopologyExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Topology013Execution
open Topology.Entry013

def binding := binding1815
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem exactObservation : observed = true := by
  let le := fun (a b : Nat) => decide (a ≤ b)
  let l := [1,2,3,1,2,3]
  let r := [2,3,1,2,3,1]
  change (l.mergeSort le == r.mergeSort le) = true
  apply beq_iff_eq.mpr
  apply List.Perm.eq_of_pairwise (le := fun x y => le x y = true)
  · intros; simp_all [le]; omega
  · apply List.pairwise_mergeSort <;> (intros; simp_all [le]; omega)
  · apply List.pairwise_mergeSort <;> (intros; simp_all [le]; omega)
  · have h : l.Perm r := by decide +kernel
    exact (List.mergeSort_perm l le).trans (h.trans (List.mergeSort_perm r le).symm)

theorem independentObservation : TopologyIndependent.witness 13 = true := exactObservation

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
  let cs : Coordinates := [("support","complete-generated-support"), ("relation","finite-diagram-move-invariant"), ("absence","structural-absence-boundary"), ("enumeration","complete-declared-topology-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-complex-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Topology.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-support",true,"Every carrier is retained."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-diagram-move-invariant",true,"The relation follows from exact observation."⟩) rfl ?_
    refine Admitted.step (c := ⟨"structural-absence-boundary",true,"Absence is structural."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-topology-census",true,"Every family is tested."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-complex-successor-certificate",true,"Cell extension is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Topology013Execution
