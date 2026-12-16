import SFT.MathematicsTranslation.Graph014
import SFT.MathematicsTranslation.Binding1744
import SFT.MathematicsTranslation.GraphExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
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
private theorem listSound {α : Type} [BEq α] (ok : ∀ x y : α, (x == y) = true → x = y)
    (xs ys : List α) (h : (xs == ys) = true) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys with
    | nil => rfl
    | cons => cases h
  | cons x xs ih =>
    cases ys with
    | nil => cases h
    | cons y ys =>
      change ((x == y) && (xs == ys)) = true at h
      have p : (x == y) = true ∧ (xs == ys) = true := by
        revert h; cases x == y <;> cases xs == ys <;> decide
      rw [ok _ _ p.1,ih _ p.2]

private theorem stateSound (s t : State) (h : (s == t) = true) : s = t := by
  obtain ⟨a,b,c⟩ := s
  obtain ⟨x,y,z⟩ := t
  change ((a == x) && ((b == y) && (c == z))) = true at h
  have p : (a == x) = true ∧ (b == y) = true ∧ (c == z) = true := by
    revert h; cases a == x <;> cases b == y <;> cases c == z <;> decide
  rw [Nat.eq_of_beq_eq_true p.1,Nat.eq_of_beq_eq_true p.2.1,
    listSound (fun _ _ => Nat.eq_of_beq_eq_true) _ _ p.2.2]
theorem successfulClosure (es : List Timed) (fuel : Nat) (initial result : List State)
    (h : fixed es initial fuel = some result) :
    expand es result = result ∧ ∀ extra, fixed es initial (fuel+extra) = some result := by
  induction fuel generalizing initial with
  | zero => cases h
  | succ n ih =>
    rw [fixed] at h
    cases test : expand es initial == initial with
    | true =>
      rw [test] at h
      have e : initial = result := Option.some.inj h
      subst result
      refine ⟨listSound stateSound _ _ test,?_⟩
      intro extra
      rw [Nat.succ_add,fixed,test]; rfl
    | false =>
      rw [test] at h
      obtain ⟨closed,more⟩ := ih _ h
      refine ⟨closed,?_⟩
      intro extra
      rw [Nat.succ_add,fixed,test]; exact more extra

-- The unbounded loop is an inductive graph. Each finite return consists of
-- exactly the unsuccessful expansions followed by the first stable expansion.
inductive ClosureReturn (es : List Timed) : List State → Option (List State) → Prop where
  | stop (s) (test : (expand es s == s) = true) : ClosureReturn es s (some s)
  | step (s r) (test : (expand es s == s) = false)
      (tail : ClosureReturn es (expand es s) r) : ClosureReturn es s r

theorem boundedAgrees (es : List Timed) (fuel : Nat) (initial result : List State)
    (h : fixed es initial fuel = some result) : ClosureReturn es initial (some result) := by
  induction fuel generalizing initial with
  | zero => cases h
  | succ n ih =>
    rw [fixed] at h
    cases test : expand es initial == initial with
    | true =>
      rw [test] at h
      have e := Option.some.inj h
      subst result
      exact .stop _ test
    | false =>
      rw [test] at h
      exact .step _ _ test (ih _ h)

-- A return fixes the value of every solution of the original recursion.
theorem loopValue (es : List Timed) (loop : List State → Option (List State))
    (eqn : ∀ s, loop s = if expand es s == s then some s else loop (expand es s))
    (s : List State) (r : Option (List State)) (h : ClosureReturn es s r) : loop s = r := by
  induction h with
  | stop a test => rw [eqn a,if_pos test]
  | step a b test _ ih => rw [eqn a,test]; exact ih

theorem returnedExactly (es : List Timed) (s : List State) (r : Option (List State)) :
    ClosureReturn es s r ↔ ∃ result fuel, r = some result ∧ fixed es s fuel = some result := by
  constructor
  · intro h
    induction h with
    | stop a test => exact ⟨a,1,rfl,by rw [fixed,test]; rfl⟩
    | step a b test _ ih =>
      obtain ⟨result,fuel,hr,hf⟩ := ih
      exact ⟨result,fuel+1,hr,by rw [fixed,test]; exact hf⟩
  · rintro ⟨result,fuel,rfl,hf⟩
    exact boundedAgrees _ _ _ _ hf

theorem uniqueReturn (es : List Timed) (s : List State) (a b : Option (List State))
    (ha : ClosureReturn es s a) (hb : ClosureReturn es s b) : a = b := by
  obtain ⟨x,n,rfl,hx⟩ := (returnedExactly _ _ _).mp ha
  obtain ⟨y,m,rfl,hy⟩ := (returnedExactly _ _ _).mp hb
  have h := (successfulClosure _ _ _ _ hx).2 m
  rw [Nat.add_comm] at h
  exact h.symm.trans ((successfulClosure _ _ _ _ hy).2 n)

def arrivals (states : List State) (target : Nat) :=
  FiniteSort.sort ((states.filter fun s => s.1 == target).map Prod.snd) (fun a b => decide (a.1 < b.1 ∨ (a.1 = b.1 ∧ a.2 ≤ b.2)))

-- Executable source loop. The kernel reasons with the graph above, without
-- reducing an opaque partial definition or postulating its equation.
partial def untilClosed (es : List Timed) (states : List State) : Option (List State) :=
  let next := expand es states
  if next == states then some states else untilClosed es next

def temporalPathUnbounded (es : List Timed) (start target : Nat) : Option (List (Nat × List Nat)) := do
  let states ← untilClosed es [(start,0,[start])]
  return arrivals states target

def TemporalReturn (es : List Timed) (start target : Nat) (r : Option (List (Nat × List Nat))) : Prop :=
  ∃ states, ClosureReturn es [(start,0,[start])] (some states) ∧ r = some (arrivals states target)

theorem unboundedArrivals (r : Option (List (Nat × List Nat))) :
    TemporalReturn timed 1 4 r ↔ r = some [(3,[1,2,3,4]),(3,[1,4])] := by
  let states := (fixed timed [(1,0,[1])] 6).getD []
  have finished : fixed timed [(1,0,[1])] 6 = some states := by decide +kernel
  have run := boundedAgrees _ 6 _ _ finished
  have h : arrivals states 4 = [(3,[1,2,3,4]),(3,[1,4])] := by decide +kernel
  constructor
  · rintro ⟨s,hs,rfl⟩
    rw [Option.some.inj (uniqueReturn _ _ _ _ hs run),h]
  · intro hr; exact ⟨states,run,hr.trans (congrArg some h.symm)⟩

end SFT.MathematicsTranslation.Graph
