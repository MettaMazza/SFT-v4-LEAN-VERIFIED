import SFT.MathematicsTranslation.Graph014
import SFT.MathematicsTranslation.Binding1744
import SFT.MathematicsTranslation.GraphExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Graph014Execution
open Graph.Entry014

def binding := binding1744
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : GraphIndependent.witness 14 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-generated-vertices"), ("incidence","time-ordered-incidence-composition"), ("orientation","declared-directed-or-undirected-boundary"), ("enumeration","complete-declared-graph-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Graph.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-vertices",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"time-ordered-incidence-composition",true,"The relation follows from exact incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-directed-or-undirected-boundary",true,"Orientation custody is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-graph-census",true,"Every declared candidate occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor construction is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Graph014Execution

namespace SFT.MathematicsTranslation.Graph
theorem successfulClosure (es : List Timed) (fuel : Nat) (initial result : List State)
    (h : fixed es initial fuel = some result) :
    expand es result = result ∧ ∀ extra, fixed es initial (fuel+extra) = some result := by
  induction fuel generalizing initial with
  | zero => simp [fixed] at h
  | succ n ih =>
    by_cases stable : expand es initial = initial
    · have eq : initial = result := by simpa [fixed,stable] using h
      subst result
      refine ⟨stable,?_⟩
      intro extra
      rw [Nat.succ_add]
      simp [fixed,stable]
    · have next : fixed es (expand es initial) n = some result := by
        simpa [fixed,stable] using h
      obtain ⟨closed,more⟩ := ih _ next
      refine ⟨closed,?_⟩
      intro extra
      rw [Nat.succ_add]
      simpa [fixed,stable] using more extra
end SFT.MathematicsTranslation.Graph

namespace SFT.MathematicsTranslation.Graph

-- Keep the unbounded source loop as well as the terminating certificate evaluator.
def untilClosed (es : List Timed) (states : List State) : Option (List State) :=
  let next := expand es states
  if next == states then some states else untilClosed es next
partial_fixpoint

def temporalPathUnbounded (es : List Timed) (start target : Nat) : Option (List (Nat × List Nat)) := do
  let states ← untilClosed es [(start,0,[start])]
  return FiniteSort.sort ((states.filter fun s => s.1 == target).map Prod.snd) (fun a b => decide (a.1 < b.1 ∨ (a.1 = b.1 ∧ a.2 ≤ b.2)))

theorem boundedAgrees (es : List Timed) (fuel : Nat) (initial result : List State)
    (h : fixed es initial fuel = some result) : untilClosed es initial = some result := by
  induction fuel generalizing initial with
  | zero => simp [fixed] at h
  | succ n ih =>
    rw [untilClosed.eq_def]
    by_cases stable : expand es initial = initial
    · simpa [stable] using (show some initial = some result by simpa [fixed,stable] using h)
    · simpa [stable] using ih (expand es initial) (by simpa [fixed,stable] using h)

theorem unboundedArrivals : temporalPathUnbounded timed 1 4 = some [(3,[1,2,3,4]),(3,[1,4])] := by
  let states := (fixed timed [(1,0,[1])] 6).getD []
  have finished : fixed timed [(1,0,[1])] 6 = some states := by decide +kernel
  unfold temporalPathUnbounded
  rw [boundedAgrees _ 6 _ _ finished]
  decide +kernel

end SFT.MathematicsTranslation.Graph
