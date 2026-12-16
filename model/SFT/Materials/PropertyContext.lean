import SFT.Materials.MaterialCarrier
import SFT.Host.Canonical
namespace SFT.Materials.PropertyContext
open SFT.Host.Canonical

-- MATERIALS_OBLIGATIONS[5]: the entire conditional observation boundary.
set_option genInjectivity false in
structure Boundary (C : Type) where
 material : MaterialCarrier.Record C
 direction : Value
 scale : Value
 history : List Value
 method : Value

theorem Boundary.mk.inj {C : Type} {material : SFT.Materials.MaterialCarrier.Record C} {direction scale : SFT.Host.Canonical.Value} {history : List SFT.Host.Canonical.Value} {method : SFT.Host.Canonical.Value} {material_1 : SFT.Materials.MaterialCarrier.Record C} {direction_1 scale_1 : SFT.Host.Canonical.Value} {history_1 : List SFT.Host.Canonical.Value} {method_1 : SFT.Host.Canonical.Value} (h : Boundary.mk material direction scale history method = Boundary.mk material_1 direction_1 scale_1 history_1 method_1) :
    material = material_1 ∧ direction = direction_1 ∧ scale = scale_1 ∧ history = history_1 ∧ method = method_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Boundary.mk.inj_iff {C : Type} {material : SFT.Materials.MaterialCarrier.Record C} {direction scale : SFT.Host.Canonical.Value} {history : List SFT.Host.Canonical.Value} {method : SFT.Host.Canonical.Value} {material_1 : SFT.Materials.MaterialCarrier.Record C} {direction_1 scale_1 : SFT.Host.Canonical.Value} {history_1 : List SFT.Host.Canonical.Value} {method_1 : SFT.Host.Canonical.Value} :
    Boundary.mk material direction scale history method = Boundary.mk material_1 direction_1 scale_1 history_1 method_1 ↔ material = material_1 ∧ direction = direction_1 ∧ scale = scale_1 ∧ history = history_1 ∧ method = method_1 := by
  constructor
  · exact Boundary.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


set_option genInjectivity false in
structure Record (C : Type) where
 boundary : Boundary C
 relation : List (Value × Value)

theorem Record.mk.inj {C : Type} {boundary : Boundary C} {relation : List (SFT.Host.Canonical.Value × SFT.Host.Canonical.Value)} {boundary_1 : Boundary C} {relation_1 : List (SFT.Host.Canonical.Value × SFT.Host.Canonical.Value)} (h : Record.mk boundary relation = Record.mk boundary_1 relation_1) :
    boundary = boundary_1 ∧ relation = relation_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Record.mk.inj_iff {C : Type} {boundary : Boundary C} {relation : List (SFT.Host.Canonical.Value × SFT.Host.Canonical.Value)} {boundary_1 : Boundary C} {relation_1 : List (SFT.Host.Canonical.Value × SFT.Host.Canonical.Value)} :
    Record.mk boundary relation = Record.mk boundary_1 relation_1 ↔ boundary = boundary_1 ∧ relation = relation_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


variable {C : Type}

theorem boundaryExactly (a b : Boundary C) : a=b ↔
 a.material=b.material ∧ a.direction=b.direction ∧ a.scale=b.scale ∧
 a.history=b.history ∧ a.method=b.method := by
 constructor
 · intro h; cases h; exact ⟨rfl,rfl,rfl,rfl,rfl⟩
 · cases a; cases b
   intro ⟨hm,hd,hs,hh,ht⟩
   cases hm; cases hd; cases hs; cases hh; cases ht; rfl

def append (record : Record C) (observation : Value × Value) : Record C :=
 {record with relation := record.relation++[observation]}

theorem boundaryRetained (record : Record C) (observation : Value × Value) :
 (append record observation).boundary=record.boundary := rfl

theorem relationRetained (record : Record C) (observation prior : Value × Value)
 (held : prior∈record.relation) : prior∈(append record observation).relation := List.mem_append_left _ held

def prior (record : Record C) : Record C :=
 {record with relation := SFT.Chemistry.EntityIdentity.priorCoordinates record.relation}

theorem recovery (record : Record C) (observation : Value × Value) :
 prior (append record observation)=record := by
 cases record with
 | mk boundary relation =>
   change Record.mk boundary (SFT.Chemistry.EntityIdentity.priorCoordinates (relation++[observation])) = _
   rw [SFT.Chemistry.EntityIdentity.priorCoordinatesExact]

def appendMany : Record C → List (Value × Value) → Record C
 | record, [] => record
 | record, observation::rest => appendMany (append record observation) rest

theorem finiteBoundaryRetention (record : Record C) (observations : List (Value × Value)) :
 (appendMany record observations).boundary=record.boundary := by
 induction observations generalizing record with
 | nil => rfl
 | cons first rest ih => exact ih (append record first)

theorem finiteRelationRetention (record : Record C) (observations : List (Value × Value))
 (row : Value × Value) (held : row∈record.relation) : row∈(appendMany record observations).relation := by
 induction observations generalizing record with
 | nil => exact held
 | cons first rest ih => exact ih (append record first) (relationRetained record first row held)

theorem differentBoundaryDistinguished (a b : Record C) (different : a.boundary≠b.boundary) : a≠b :=
 fun same => different (congrArg Record.boundary same)
end SFT.Materials.PropertyContext
