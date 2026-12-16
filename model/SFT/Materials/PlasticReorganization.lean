import SFT.Materials.MaterialCarrierRetention
namespace SFT.Materials.PlasticReorganization

set_option genInjectivity false in
structure State (C : Type) where
 material : MaterialCarrier.Record C
 phaseIdentity : String

theorem State.mk.inj {C : Type} {material : SFT.Materials.MaterialCarrier.Record C} {phaseIdentity : String} {material_1 : SFT.Materials.MaterialCarrier.Record C} {phaseIdentity_1 : String} (h : State.mk material phaseIdentity = State.mk material_1 phaseIdentity_1) :
    material = material_1 ∧ phaseIdentity = phaseIdentity_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem State.mk.inj_iff {C : Type} {material : SFT.Materials.MaterialCarrier.Record C} {phaseIdentity : String} {material_1 : SFT.Materials.MaterialCarrier.Record C} {phaseIdentity_1 : String} :
    State.mk material phaseIdentity = State.mk material_1 phaseIdentity_1 ↔ material = material_1 ∧ phaseIdentity = phaseIdentity_1 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


set_option genInjectivity false in
structure Change (C : Type) where
 adjacency : List (String × String × String)
 observationBoundary : String
 observations : List (String × String)
 defectTrace : List SFT.Host.Canonical.Value
 defectHeld : defectTrace ≠ []
 yieldBoundary : SFT.Host.Canonical.Value

theorem Change.mk.inj {C : Type} {adjacency : List (String × String × String)} {observationBoundary : String} {observations : List (String × String)} {defectTrace : List SFT.Host.Canonical.Value} {defectHeld : defectTrace ≠ []} {yieldBoundary : SFT.Host.Canonical.Value} {adjacency_1 : List (String × String × String)} {observationBoundary_1 : String} {observations_1 : List (String × String)} {defectTrace_1 : List SFT.Host.Canonical.Value} {defectHeld_1 : defectTrace_1 ≠ []} {yieldBoundary_1 : SFT.Host.Canonical.Value} (h : @Change.mk C adjacency observationBoundary observations defectTrace defectHeld yieldBoundary = @Change.mk C adjacency_1 observationBoundary_1 observations_1 defectTrace_1 defectHeld_1 yieldBoundary_1) :
    adjacency = adjacency_1 ∧ observationBoundary = observationBoundary_1 ∧ observations = observations_1 ∧ defectTrace = defectTrace_1 ∧ yieldBoundary = yieldBoundary_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Change.mk.inj_iff {C : Type} {adjacency : List (String × String × String)} {observationBoundary : String} {observations : List (String × String)} {defectTrace : List SFT.Host.Canonical.Value} {defectHeld : defectTrace ≠ []} {yieldBoundary : SFT.Host.Canonical.Value} {adjacency_1 : List (String × String × String)} {observationBoundary_1 : String} {observations_1 : List (String × String)} {defectTrace_1 : List SFT.Host.Canonical.Value} {defectHeld_1 : defectTrace_1 ≠ []} {yieldBoundary_1 : SFT.Host.Canonical.Value} :
    @Change.mk C adjacency observationBoundary observations defectTrace defectHeld yieldBoundary = @Change.mk C adjacency_1 observationBoundary_1 observations_1 defectTrace_1 defectHeld_1 yieldBoundary_1 ↔ adjacency = adjacency_1 ∧ observationBoundary = observationBoundary_1 ∧ observations = observations_1 ∧ defectTrace = defectTrace_1 ∧ yieldBoundary = yieldBoundary_1 := by
  constructor
  · exact Change.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def applyChange {C : Type} (s : State C) (change : Change C) : State C :=
 ⟨⟨s.material.constituents,change.adjacency,change.observationBoundary,change.observations⟩,s.phaseIdentity⟩

theorem allContentRetained {C : Type} (s : State C) (change : Change C) :
 (applyChange s change).material.constituents = s.material.constituents := rfl

theorem phaseIdentityRetained {C : Type} (s : State C) (change : Change C) :
 (applyChange s change).phaseIdentity = s.phaseIdentity := rfl

theorem actualAdjacencyRetained {C : Type} (s : State C) (change : Change C) :
 (applyChange s change).material.bonding = change.adjacency := rfl

theorem changedCanonicalOrganization {C : Type} (s : State C) (change : Change C)
 (changed : change.adjacency ≠ s.material.bonding) :
 (applyChange s change).material ≠ s.material := by
 intro same
 exact changed (congrArg MaterialCarrier.Record.bonding same)

theorem recordedReleaseDoesNotRestore {C : Type} (s : State C) (change : Change C)
 (changed : change.adjacency ≠ s.material.bonding) : applyChange s change ≠ s := by
 intro same
 exact changedCanonicalOrganization s change changed (congrArg State.material same)

def history {C : Type} (s : State C) : List (Change C) → State C
 | [] => s
 | step::rest => history (applyChange s step) rest

theorem everyFiniteHistoryRetainsContent {C : Type} (s : State C) (steps : List (Change C)) :
 (history s steps).material.constituents = s.material.constituents := by
 induction steps generalizing s with
 | nil => rfl
 | cons step rest ih => exact ih (applyChange s step)

theorem everyFiniteHistoryRetainsPhase {C : Type} (s : State C) (steps : List (Change C)) :
 (history s steps).phaseIdentity = s.phaseIdentity := by
 induction steps generalizing s with
 | nil => rfl
 | cons step rest ih => exact ih (applyChange s step)

set_option genInjectivity false in
structure Row (C : Type) where
 before : State C
 releasedChange : Change C
 changed : releasedChange.adjacency ≠ before.material.bonding

theorem Row.mk.inj {C : Type} {before : State C} {releasedChange : Change C} {changed : Change.adjacency releasedChange ≠ SFT.Materials.MaterialCarrier.Record.bonding (State.material before)} {before_1 : State C} {releasedChange_1 : Change C} {changed_1 : Change.adjacency releasedChange_1 ≠ SFT.Materials.MaterialCarrier.Record.bonding (State.material before_1)} (h : Row.mk before releasedChange changed = Row.mk before_1 releasedChange_1 changed_1) :
    before = before_1 ∧ releasedChange = releasedChange_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Row.mk.inj_iff {C : Type} {before : State C} {releasedChange : Change C} {changed : Change.adjacency releasedChange ≠ SFT.Materials.MaterialCarrier.Record.bonding (State.material before)} {before_1 : State C} {releasedChange_1 : Change C} {changed_1 : Change.adjacency releasedChange_1 ≠ SFT.Materials.MaterialCarrier.Record.bonding (State.material before_1)} :
    Row.mk before releasedChange changed = Row.mk before_1 releasedChange_1 changed_1 ↔ before = before_1 ∧ releasedChange = releasedChange_1 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def record {C : Type} (r : Row C) := (r,applyChange r.before r.releasedChange)

theorem defectRecordRetained {C : Type} (r : Row C) :
 (record r).1.releasedChange.defectTrace = r.releasedChange.defectTrace := rfl

theorem yieldBoundaryRetained {C : Type} (r : Row C) :
 (record r).1.releasedChange.yieldBoundary = r.releasedChange.yieldBoundary := rfl

theorem plasticRowMeaning {C : Type} (r : Row C) :
 (record r).2.material.constituents = r.before.material.constituents ∧
 (record r).2.phaseIdentity = r.before.phaseIdentity ∧
 (record r).2.material.bonding ≠ r.before.material.bonding ∧
 (record r).2 ≠ r.before :=
 ⟨rfl,rfl,r.changed,recordedReleaseDoesNotRestore r.before r.releasedChange r.changed⟩

def records {C : Type} (rows : List (Row C)) := rows.map record

theorem base {C : Type} (r : Row C) : records [r] = [record r] := rfl

theorem successor {C : Type} (rows : List (Row C)) (next : Row C) :
 records (rows ++ [next]) = records rows ++ [record next] := by
 induction rows with
 | nil => rfl
 | cons head rest ih => exact congrArg (List.cons (record head)) ih

end SFT.Materials.PlasticReorganization
