import SFT.Physics.GravityEquivalence
namespace SFT.Physics.GravityCurvature

-- CURVATURE retains source identity on each generated adjacent relation.
set_option genInjectivity false in
structure Edge (Event Source : Type) (first last : Event) where
 source : Source

theorem Edge.mk.inj {Event Source : Type} {first last : Event} {source source_1 : Source} (h : @Edge.mk Event Source first last source = @Edge.mk Event Source first last source_1) :
    source = source_1 := by
  cases h
  exact rfl

theorem Edge.mk.inj_iff {Event Source : Type} {first last : Event} {source source_1 : Source} :
    @Edge.mk Event Source first last source = @Edge.mk Event Source first last source_1 ↔ source = source_1 := by
  constructor
  · exact Edge.mk.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
inductive Path (Event Source : Type) : Event → Event → Type where
 | empty (event : Event) : Path Event Source event event
 | append {a b c : Event} (path : Path Event Source a b) (edge : Edge Event Source b c) : Path Event Source a c

theorem Path.append.inj {Event Source : Type} {a b c : Event} {path : Path Event Source a b} {edge : Edge Event Source b c} {b_1 : Event} {path_1 : Path Event Source a b_1} {edge_1 : Edge Event Source b_1 c} (h : Path.append path edge = Path.append path_1 edge_1) :
    b = b_1 ∧ path ≍ path_1 ∧ edge ≍ edge_1 := by
  cases h
  exact ⟨rfl, HEq.rfl, HEq.rfl⟩

theorem Path.append.inj_iff {Event Source : Type} {a b c : Event} {path : Path Event Source a b} {edge : Edge Event Source b c} {b_1 : Event} {path_1 : Path Event Source a b_1} {edge_1 : Edge Event Source b_1 c} :
    Path.append path edge = Path.append path_1 edge_1 ↔ b = b_1 ∧ path ≍ path_1 ∧ edge ≍ edge_1 := by
  constructor
  · exact Path.append.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


variable {Event Source Orientation : Type}

def transport (step : {first last : Event} → Edge Event Source first last → Orientation → Orientation) {a b : Event} :
 Path Event Source a b → Orientation → Orientation
 | .empty _,o => o
 | .append path edge,o => step edge (transport step path o)

def sources {a b : Event} : Path Event Source a b → List Source
 | .empty _ => []
 | .append path edge => sources path ++ [edge.source]

def nonclosing (step : {first last : Event} → Edge Event Source first last → Orientation → Orientation) {a b : Event}
 (left right : Path Event Source a b) (held : Orientation) : Prop :=
 transport step left held ≠ transport step right held

theorem emptyTransport (step : {first last : Event} → Edge Event Source first last → Orientation → Orientation) (a : Event) (o : Orientation) :
 transport step (.empty a) o=o := rfl

theorem successorRetainsEverySource {a b c : Event} (path : Path Event Source a b)
 (edge : Edge Event Source b c) :
 sources (.append path edge)=sources path ++ [edge.source] := rfl

theorem successorTransportExact (step : {first last : Event} → Edge Event Source first last → Orientation → Orientation)
 {a b c : Event} (path : Path Event Source a b) (edge : Edge Event Source b c) (o : Orientation) :
 transport step (.append path edge) o=step edge (transport step path o) := rfl

theorem onePathCannotWitnessCurvature (step : {first last : Event} → Edge Event Source first last → Orientation → Orientation)
 {a b : Event} (p : Path Event Source a b) (o : Orientation) : ¬ nonclosing step p p o :=
 fun h => h rfl

theorem nonclosingIsPathDistinction (step : {first last : Event} → Edge Event Source first last → Orientation → Orientation)
 {a b : Event} (p q : Path Event Source a b) (o : Orientation) (curved : nonclosing step p q o) : p ≠ q := by
 intro same
 cases same
 exact curved rfl

theorem pathIndependentCannotWitnessCurvature (step : {first last : Event} → Edge Event Source first last → Orientation → Orientation)
 {a b : Event} (p q : Path Event Source a b) (o : Orientation)
 (flat : ∀ (left right : Path Event Source a b), transport step left o=transport step right o) :
 ¬ nonclosing step p q o := fun curved => curved (flat p q)

theorem injectiveOrientationNamesPreserveNonclosure {Label : Type}
 (name : Orientation → Label) (injective : ∀ x y, name x=name y → x=y)
 (step : {first last : Event} → Edge Event Source first last → Orientation → Orientation)
 {a b : Event} (p q : Path Event Source a b) (o : Orientation) :
 name (transport step p o) ≠ name (transport step q o) ↔ nonclosing step p q o := by
 constructor
 · intro h same; exact h (congrArg name same)
 · intro h same; exact h (injective _ _ same)
end SFT.Physics.GravityCurvature
