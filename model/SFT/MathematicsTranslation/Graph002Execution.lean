import SFT.MathematicsTranslation.Graph002
import SFT.MathematicsTranslation.Binding1732
import SFT.MathematicsTranslation.GraphExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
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
private theorem nRefl (n : Nat) : (n == n) = true := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih
private theorem vecEq (xs ys : List Nat) : (xs == ys) = true ↔ xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys
    · exact ⟨fun _ => rfl,fun _ => rfl⟩
    · constructor <;> intro h <;> cases h
  | cons x xs ih =>
    cases ys with
    | nil => constructor <;> intro h <;> cases h
    | cons y ys =>
      change ((x == y) && (xs == ys)) = true ↔ _
      constructor
      · intro h
        have p : (x == y) = true ∧ (xs == ys) = true := by
          revert h; cases x == y <;> cases xs == ys <;> decide
        rw [Nat.eq_of_beq_eq_true p.1,(ih _).mp p.2]
      · intro h; cases h; rw [nRefl,(ih _).mpr rfl]; rfl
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
    cases h : step s == s with
    | true =>
      have a := (vecEq _ _).mp h
      rw [a,unchangedFold step s a xs]; rfl
    | false => exact ih _

end SFT.MathematicsTranslation.Graph

namespace SFT.MathematicsTranslation.Graph

private def endpoints (es : List Edge) := es.flatMap fun (a,b) => [a,b]
private def gaps : List Nat → List Nat → Nat
  | [], _ => 0
  | x::xs, seen => gaps xs seen + (if seen.contains x then 0 else 1)
private def gains (u s t : List Nat) : Prop := t = s ∨ gaps u t < gaps u s

private theorem gapsBound (u s : List Nat) : gaps u s ≤ u.length := by
  induction u with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    rw [gaps,List.length_cons]
    exact Nat.add_le_add ih (by split <;> decide)

private theorem appendHit (x b : Nat) (s : List Nat) :
    (s ++ [b]).contains x = (s.contains x || x == b) := by
  induction s with
  | nil => change List.elem x [b] = (false || x == b); rw [List.elem.eq_2]; cases x == b <;> rfl
  | cons y ys ih =>
    unfold List.contains at *
    rw [List.cons_append,List.elem.eq_2,List.elem.eq_2 x y ys]
    cases x == y
    · exact ih
    · rfl

private theorem gapMono (u s : List Nat) (b : Nat) : gaps u (s ++ [b]) ≤ gaps u s := by
  induction u with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    rw [gaps,gaps,appendHit]
    exact Nat.add_le_add ih (by cases s.contains x <;> cases x == b <;> decide)

private theorem gapStrict (u s : List Nat) (b : Nat) (hb : b ∈ u) (fresh : s.contains b = false) :
    gaps u (s ++ [b]) < gaps u s := by
  induction u with
  | nil => cases hb
  | cons x xs ih =>
    rw [gaps,gaps,appendHit]
    cases hb with
    | head =>
      rw [fresh,nRefl]
      exact Nat.add_lt_add_of_le_of_lt (gapMono xs s b) (by decide)
    | tail _ h =>
      exact Nat.add_lt_add_of_lt_of_le (ih h) (by cases s.contains x <;> cases x == b <;> decide)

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
    apply gapStrict u s b hb
    revert h; cases s.contains a <;> cases s.contains b <;> decide

  next => exact Or.inl rfl

private theorem sweepGains (both : Bool) (es : List Edge) (s : List Nat) (u : List Nat)
    (cover : ∀ e ∈ es, e.1 ∈ u ∧ e.2 ∈ u) : gains u s (sweep both es s) := by
  induction es generalizing s with
  | nil => exact Or.inl rfl
  | cons e es ih =>
    obtain ⟨a,b⟩ := e
    obtain ⟨ha,hb⟩ := cover (a,b) (.head _)
    have tailCover : ∀ e ∈ es, e.1 ∈ u ∧ e.2 ∈ u := fun e he => cover e (.tail _ he)
    have first := advanceGains u s a b hb
    cases both with
    | false => exact gainsTrans first (ih _ tailCover)
    | true => exact gainsTrans (gainsTrans first (advanceGains u _ b a ha)) (ih _ tailCover)

private theorem stops (step : List Nat → List Nat) (u s : List Nat) (fuel : Nat)
    (progress : ∀ t, gains u t (step t)) (bound : gaps u s < fuel) :
    step (untilStable step s fuel) = untilStable step s fuel := by
  induction fuel generalizing s with
  | zero => exact (Nat.not_lt_zero _ bound).elim
  | succ n ih =>
    rw [untilStable]
    cases test : step s == s with
    | true => exact (vecEq _ _).mp test
    | false =>
      cases progress s with
      | inl he => have bad := (vecEq _ _).mpr he; rw [test] at bad; cases bad
      | inr hs => exact ih _ (Nat.lt_of_lt_of_le hs (Nat.le_of_lt_succ bound))


theorem saturateStable (both : Bool) (es : List Edge) (start : Nat) :
    sweep both es (saturate both es start) = saturate both es start := by
  apply stops _ (endpoints es)
  · intro t
    apply sweepGains
    intro e he
    clear t
    induction es with
    | nil => cases he
    | cons p ps ih =>
      obtain ⟨a,b⟩ := p
      cases he with
      | head => exact ⟨.head _,.tail _ (.head _)⟩
      | tail _ h =>
        obtain ⟨ha,hb⟩ := ih h
        exact ⟨.tail _ (.tail _ ha),.tail _ (.tail _ hb)⟩
  · have len : (endpoints es).length = 2*es.length := by
      induction es with
      | nil => rfl
      | cons e es ih =>
        obtain ⟨a,b⟩ := e
        change (endpoints es).length + 2 = 2*es.length.succ
        rw [ih,Nat.mul_succ]
    apply Nat.lt_succ_of_le
    rw [← len]
    exact gapsBound _ _


end SFT.MathematicsTranslation.Graph
