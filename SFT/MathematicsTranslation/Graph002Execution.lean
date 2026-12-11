import SFT.MathematicsTranslation.Graph002
import SFT.MathematicsTranslation.Binding1732
import SFT.MathematicsTranslation.GraphExecution
import SFT.MathematicsTranslation.ProductLaws

namespace SFT.MathematicsTranslation.Graph002Execution
open Graph.Entry002

def binding := binding1732
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : GraphIndependent.witness 2 = true := by decide +kernel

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
  let cs : Coordinates := [("carrier","complete-generated-vertices"), ("incidence","generated-incidence-path-closure"), ("orientation","declared-directed-or-undirected-boundary"), ("enumeration","complete-declared-graph-census"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-certificate"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Graph.dimensions]
    refine Admitted.step (c := ⟨"complete-generated-vertices",true,"Every carrier is generated and named."⟩) rfl ?_
    refine Admitted.step (c := ⟨"generated-incidence-path-closure",true,"The relation follows from exact incidence."⟩) rfl ?_
    refine Admitted.step (c := ⟨"declared-directed-or-undirected-boundary",true,"Orientation custody is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-graph-census",true,"Every declared candidate occurs once."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens only after freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-certificate",true,"The finite successor construction is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is admitted."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Graph002Execution

namespace SFT.MathematicsTranslation.Graph
theorem unchangedFold (step : List Nat → List Nat) (s : List Nat)
    (h : step s = s) (ticks : List Nat) :
    ticks.foldl (fun t _ => step t) s = s := by
  induction ticks with
  | nil => rfl
  | cons _ _ ih => rw [List.foldl_cons, h, ih]

theorem earlyStopExact (step : List Nat → List Nat) (s : List Nat) (ticks : List Nat) :
    untilStable step s ticks.length = ticks.foldl (fun t _ => step t) s := by
  induction ticks generalizing s with
  | nil => rfl
  | cons x xs ih =>
    rw [List.length_cons, untilStable, List.foldl_cons]
    by_cases h : step s = s
    · simp [h, unchangedFold step s h xs]
    · simp [h, ih]
end SFT.MathematicsTranslation.Graph

namespace SFT.MathematicsTranslation.Graph

private def endpoints (es : List Edge) := es.flatMap fun (a,b) => [a,b]
private def missing (u seen : List Nat) := u.filter fun x => decide (x ∉ seen)
private def gains (u s t : List Nat) : Prop := t = s ∨ (missing u t).length < (missing u s).length

private theorem gainsTrans {u s t v : List Nat} (h : gains u s t) (k : gains u t v) : gains u s v := by
  rcases h with rfl | h
  · exact k
  rcases k with rfl | k
  · exact Or.inr h
  exact Or.inr (Nat.lt_trans k h)

private theorem advanceGains (u s : List Nat) (a b : Nat) (hb : b ∈ u) : gains u s (advance s a b) := by
  unfold advance
  split
  next h =>
    right
    have fresh : b ∉ s := by
      simp only [Bool.and_eq_true] at h
      simpa using h.2
    have refilter : missing u (s ++ [b]) = (missing u s).filter (fun x => decide (x ≠ b)) := by
      unfold missing
      rw [List.filter_filter]
      apply List.filter_congr
      intro x _
      by_cases old : x ∈ s <;> by_cases same : x = b <;> simp [old,same]
    rw [refilter]
    have present : b ∈ missing u s := by simp [missing,hb,fresh]
    have smaller := List.length_filter_le (fun x => decide (x ≠ b)) (missing u s)
    apply Nat.lt_of_le_of_ne smaller
    intro eq
    have bad := (List.length_filter_eq_length_iff.mp eq) b present
    simpa using bad
  next => exact Or.inl rfl

private theorem sweepGains (both : Bool) (es : List Edge) (s : List Nat) (u : List Nat)
    (cover : ∀ e ∈ es, e.1 ∈ u ∧ e.2 ∈ u) : gains u s (sweep both es s) := by
  induction es generalizing s with
  | nil => exact Or.inl rfl
  | cons e es ih =>
    obtain ⟨a,b⟩ := e
    obtain ⟨ha,hb⟩ := cover (a,b) (by simp)
    have tailCover : ∀ e ∈ es, e.1 ∈ u ∧ e.2 ∈ u := fun e he => cover e (by simp [he])
    have first := advanceGains u s a b hb
    cases both with
    | false => exact gainsTrans first (ih _ tailCover)
    | true => exact gainsTrans (gainsTrans first (advanceGains u _ b a ha)) (ih _ tailCover)

private theorem stops (step : List Nat → List Nat) (u s : List Nat) (fuel : Nat)
    (progress : ∀ t, gains u t (step t)) (bound : (missing u s).length < fuel) :
    step (untilStable step s fuel) = untilStable step s fuel := by
  induction fuel generalizing s with
  | zero => omega
  | succ n ih =>
    rcases progress s with h | h
    · simp [untilStable,h]
    · have ne : step s ≠ s := by intro eq; rw [eq] at h; omega
      simpa [untilStable,ne] using ih (step s) (by omega)

theorem saturateStable (both : Bool) (es : List Edge) (start : Nat) :
    sweep both es (saturate both es start) = saturate both es start := by
  apply stops _ (endpoints es)
  · intro t
    apply sweepGains
    intro e he
    constructor
    · exact List.mem_flatMap.mpr ⟨e,he,by cases e; simp⟩
    · exact List.mem_flatMap.mpr ⟨e,he,by cases e; simp⟩
  · have len : (endpoints es).length = 2*es.length := by
      induction es with
      | nil => rfl
      | cons e es ih => obtain ⟨a,b⟩ := e; simp [endpoints,List.flatMap_cons] at ih ⊢; omega
    have h := List.length_filter_le (fun x => decide (x ∉ [start])) (endpoints es)
    unfold missing
    omega

end SFT.MathematicsTranslation.Graph
