import SFT.Physics.FieldGaugeEquivalence
namespace SFT.Physics.FieldLocality
open MechanicalEvents

-- Adjacency is the generated support relation, not a metric distance rule.
set_option genInjectivity false in
inductive Propagation {State : Type} (adjacent : Event State → Event State → Prop) :
    Event State → Event State → Type where
  | one (a : Event State) : Propagation adjacent a a
  | append {a b c : Event State} : Propagation adjacent a b →
      Change b c → adjacent b c → Propagation adjacent a c

theorem Propagation.append.inj {State : Type} {adjacent : SFT.Physics.MechanicalEvents.Event State → SFT.Physics.MechanicalEvents.Event State → Prop} {a b c : SFT.Physics.MechanicalEvents.Event State} {a_1 : Propagation adjacent a b} {a_2 : SFT.Physics.MechanicalEvents.Change b c} {a_3 : adjacent b c} {b_1 : SFT.Physics.MechanicalEvents.Event State} {a_4 : Propagation adjacent a b_1} {a_5 : SFT.Physics.MechanicalEvents.Change b_1 c} {a_6 : adjacent b_1 c} (h : Propagation.append a_1 a_2 a_3 = Propagation.append a_4 a_5 a_6) :
    b = b_1 ∧ a_1 ≍ a_4 ∧ a_2 ≍ a_5 := by
  cases h
  exact ⟨rfl, HEq.rfl, HEq.rfl⟩

theorem Propagation.append.inj_iff {State : Type} {adjacent : SFT.Physics.MechanicalEvents.Event State → SFT.Physics.MechanicalEvents.Event State → Prop} {a b c : SFT.Physics.MechanicalEvents.Event State} {a_1 : Propagation adjacent a b} {a_2 : SFT.Physics.MechanicalEvents.Change b c} {a_3 : adjacent b c} {b_1 : SFT.Physics.MechanicalEvents.Event State} {a_4 : Propagation adjacent a b_1} {a_5 : SFT.Physics.MechanicalEvents.Change b_1 c} {a_6 : adjacent b_1 c} :
    Propagation.append a_1 a_2 a_3 = Propagation.append a_4 a_5 a_6 ↔ b = b_1 ∧ a_1 ≍ a_4 ∧ a_2 ≍ a_5 := by
  constructor
  · exact Propagation.append.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


variable {State : Type} {adjacent : Event State → Event State → Prop}

def trace {a b : Event State} : Propagation adjacent a b → Path a b
  | .one _ => .one _
  | .append p change _ => .append (trace p) change

def join {a b c : Event State} (p : Propagation adjacent a b) :
    Propagation adjacent b c → Propagation adjacent a c
  | .one _ => p
  | .append q change h => .append (join p q) change h

theorem joinTrace {a b c : Event State} (p : Propagation adjacent a b) (q : Propagation adjacent b c) :
    trace (join p q) = MechanicalAngularMotion.join (trace p) (trace q) := by
  induction q with
  | one => rfl
  | append q change h ih => exact congrArg (fun path => Path.append path change) ih

theorem everyTransitionAdjacent {a b : Event State} (p : Propagation adjacent a b) :
    ∀ row ∈ changes (trace p), adjacent row.before row.after := by
  induction p with
  | one => intro row h; cases h
  | append p change h ih =>
    intro r member
    change r ∈ changes (trace p) ++ [MechanicalEvents.row change] at member
    have split {A : Type} (xs : List A) (x y : A) : y ∈ xs ++ [x] → y ∈ xs ∨ y = x := by
      induction xs with
      | nil => intro m; cases m with | head => exact Or.inr rfl | tail _ m => cases m
      | cons a xs ih =>
        intro m; cases m with
        | head => exact Or.inl (.head _)
        | tail _ m => cases ih m with
          | inl hm => exact Or.inl (.tail _ hm)
          | inr eq => exact Or.inr eq
    cases split _ _ _ member with
    | inl prior => exact ih _ prior
    | inr eq => cases eq; exact h

theorem nonInitialHasPredecessor {a b : Event State} (p : Propagation adjacent a b) (h : a ≠ b) :
    ∃ prior, adjacent prior b := by
  cases p with
  | one => exact False.elim (h rfl)
  | append p change edge => exact ⟨_,edge⟩

set_option genInjectivity false in
structure Arrival (adjacent : Event State → Event State → Prop) (source : Event State) where
  destination : Event State
  propagation : Propagation adjacent source destination

theorem Arrival.mk.inj {State : Type} {adjacent : SFT.Physics.MechanicalEvents.Event State → SFT.Physics.MechanicalEvents.Event State → Prop} {source destination : SFT.Physics.MechanicalEvents.Event State} {propagation : Propagation adjacent source destination} {destination_1 : SFT.Physics.MechanicalEvents.Event State} {propagation_1 : Propagation adjacent source destination_1} (h : Arrival.mk destination propagation = Arrival.mk destination_1 propagation_1) :
    destination = destination_1 ∧ propagation ≍ propagation_1 := by
  cases h
  exact ⟨rfl, HEq.rfl⟩

theorem Arrival.mk.inj_iff {State : Type} {adjacent : SFT.Physics.MechanicalEvents.Event State → SFT.Physics.MechanicalEvents.Event State → Prop} {source destination : SFT.Physics.MechanicalEvents.Event State} {propagation : Propagation adjacent source destination} {destination_1 : SFT.Physics.MechanicalEvents.Event State} {propagation_1 : Propagation adjacent source destination_1} :
    Arrival.mk destination propagation = Arrival.mk destination_1 propagation_1 ↔ destination = destination_1 ∧ propagation ≍ propagation_1 := by
  constructor
  · exact Arrival.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def accessible {source : Event State} (completed : List (Arrival adjacent source)) :=
  completed.map Arrival.destination

theorem completedExactlyReachable {source target : Event State}
    (completed : List (Arrival adjacent source)) (h : target ∈ accessible completed) :
    ∃ arrival ∈ completed, arrival.destination = target := by
  induction completed with
  | nil => cases h
  | cons a rest ih =>
    cases h with
    | head => exact ⟨a,.head _,rfl⟩
    | tail _ h =>
      obtain ⟨r,member,eq⟩ := ih h
      exact ⟨r,.tail _ member,eq⟩

theorem inaccessibleOutsideCompleted {source target : Event State}
    (completed : List (Arrival adjacent source)) (outside : target ∉ accessible completed) :
    ¬ ∃ arrival ∈ completed, arrival.destination = target := by
  intro ⟨a,member,eq⟩
  have mapped {A B : Type} (f : A → B) (xs : List A) (x : A) (h : x ∈ xs) : f x ∈ xs.map f := by
    induction h with
    | head => exact .head _
    | tail _ _ ih => exact .tail _ ih
  exact outside (eq ▸ mapped _ _ _ member)

theorem successorPreservesAccessibility {source : Event State}
    (completed : List (Arrival adjacent source)) (next : Arrival adjacent source) :
    accessible (completed ++ [next]) = accessible completed ++ [next.destination] :=
  ReferenceRealization.mapAppendOne _ _ _
end SFT.Physics.FieldLocality
