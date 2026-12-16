import SFT.MathematicsTranslation.Alext004
import SFT.MathematicsTranslation.Binding1712
import SFT.MathematicsTranslation.AlextExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Alext004Execution
open Alext.Entry004

def binding := binding1712
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : AlextIndependent.witness 4 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","generated-exact-structure"), ("relation","finite-label-field-table"), ("identity","defining-balance-and-record"), ("enumeration","complete-declared-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Alext.dimensions]
    refine Admitted.step (c := ⟨"generated-exact-structure",true,"The carrier is a finite exact structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-label-field-table",true,"The relation is explicitly constructed."⟩) rfl ?_
    refine Admitted.step (c := ⟨"defining-balance-and-record",true,"Defining identities and records are complete."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-product",true,"Every declared alternative is enumerated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Generality or its limit is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is allowed."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Alext004Execution

namespace SFT.MathematicsTranslation.Alext
set_option maxHeartbeats 4000000
set_option maxRecDepth 8000

def plus5 (a b : Nat) := (a+b)%5
def times5 (a b : Nat) := (a*b)%5
def table5 (op : Nat → Nat → Nat) := labels.map fun a => labels.map (op a)
def identities5 (op : Nat → Nat → Nat) :=
  labels.filter fun e => labels.all fun a => op e a == a && op a e == a

theorem completeTables :
    table5 plus5 = [[0,1,2,3,4],[1,2,3,4,0],[2,3,4,0,1],[3,4,0,1,2],[4,0,1,2,3]] ∧
    table5 times5 = [[0,0,0,0,0],[0,1,2,3,4],[0,2,4,1,3],[0,3,1,4,2],[0,4,3,2,1]] ∧
    identities5 plus5 = [0] ∧ identities5 times5 = [1] ∧
    (labels.map fun a => labels.filter fun b => plus5 a b == 0) =
      [[0],[4],[3],[2],[1]] := by decide +kernel

theorem compositionTables :
    (labels.all fun a => labels.all fun b =>
      plus5 a b == plus5 b a && times5 a b == times5 b a &&
      labels.all (fun c =>
        plus5 (plus5 a b) c == plus5 a (plus5 b c) &&
        times5 (times5 a b) c == times5 a (times5 b c) &&
        times5 a (plus5 b c) == plus5 (times5 a b) (times5 a c))) = true := by
  decide +kernel
end SFT.MathematicsTranslation.Alext
