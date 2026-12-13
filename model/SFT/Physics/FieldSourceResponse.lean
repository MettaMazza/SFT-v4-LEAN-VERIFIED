import SFT.Physics.MechanicalConservation
namespace SFT.Physics.FieldSourceResponse
open MechanicalEvents

set_option genInjectivity false in
structure Source (Carrier State : Type) where
  observation : QuantityCarrier.Observation Carrier
  location : Event State

theorem _root_.SFT.Physics.FieldSourceResponse.Source.mk.inj : ∀ {Carrier State : Type} {observation : SFT.Physics.QuantityCarrier.Observation Carrier}
  {location : SFT.Physics.MechanicalEvents.Event State}
  {observation_1 : SFT.Physics.QuantityCarrier.Observation Carrier}
  {location_1 : SFT.Physics.MechanicalEvents.Event State},
  SFT.Physics.FieldSourceResponse.Source.mk observation location =
      SFT.Physics.FieldSourceResponse.Source.mk observation_1 location_1 →
    observation = observation_1 ∧ location = location_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | exact HEq.rfl | apply And.intro

theorem _root_.SFT.Physics.FieldSourceResponse.Source.mk.inj_iff : ∀ {Carrier State : Type} (observation : SFT.Physics.QuantityCarrier.Observation Carrier)
  (location : SFT.Physics.MechanicalEvents.Event State)
  (observation_1 : SFT.Physics.QuantityCarrier.Observation Carrier)
  (location_1 : SFT.Physics.MechanicalEvents.Event State),
  SFT.Physics.FieldSourceResponse.Source.mk observation location =
      SFT.Physics.FieldSourceResponse.Source.mk observation_1 location_1 ↔
    observation = observation_1 ∧ location = location_1 := by
  intros
  constructor
  · exact SFT.Physics.FieldSourceResponse.Source.mk.inj
  · rintro ⟨rfl, rfl⟩
    rfl

set_option genInjectivity false in
structure Response {Carrier State : Type} (source : Source Carrier State) (Cell Value : Type) where
  cell : Cell
  observation : QuantityCarrier.Observation Value
  location : Event State
  propagation : Path source.location location

theorem _root_.SFT.Physics.FieldSourceResponse.Response.mk.inj : ∀ {Carrier State : Type} {source : SFT.Physics.FieldSourceResponse.Source Carrier State} {Cell Value : Type}
  {cell : Cell} {observation : SFT.Physics.QuantityCarrier.Observation Value}
  {location : SFT.Physics.MechanicalEvents.Event State}
  {propagation : SFT.Physics.MechanicalEvents.Path (SFT.Physics.FieldSourceResponse.Source.location source) location}
  {cell_1 : Cell} {observation_1 : SFT.Physics.QuantityCarrier.Observation Value}
  {location_1 : SFT.Physics.MechanicalEvents.Event State}
  {propagation_1 :
    SFT.Physics.MechanicalEvents.Path (SFT.Physics.FieldSourceResponse.Source.location source) location_1},
  SFT.Physics.FieldSourceResponse.Response.mk cell observation location propagation =
      SFT.Physics.FieldSourceResponse.Response.mk cell_1 observation_1 location_1 propagation_1 →
    cell = cell_1 ∧ observation = observation_1 ∧ location = location_1 ∧ propagation ≍ propagation_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | exact HEq.rfl | apply And.intro

theorem _root_.SFT.Physics.FieldSourceResponse.Response.mk.inj_iff : ∀ {Carrier State : Type} {source : SFT.Physics.FieldSourceResponse.Source Carrier State} {Cell Value : Type}
  (cell : Cell) (observation : SFT.Physics.QuantityCarrier.Observation Value)
  (location : SFT.Physics.MechanicalEvents.Event State)
  (propagation : SFT.Physics.MechanicalEvents.Path (SFT.Physics.FieldSourceResponse.Source.location source) location)
  (cell_1 : Cell) (observation_1 : SFT.Physics.QuantityCarrier.Observation Value)
  (location_1 : SFT.Physics.MechanicalEvents.Event State)
  (propagation_1 :
    SFT.Physics.MechanicalEvents.Path (SFT.Physics.FieldSourceResponse.Source.location source) location_1),
  SFT.Physics.FieldSourceResponse.Response.mk cell observation location propagation =
      SFT.Physics.FieldSourceResponse.Response.mk cell_1 observation_1 location_1 propagation_1 ↔
    cell = cell_1 ∧ observation = observation_1 ∧ location = location_1 ∧ propagation ≍ propagation_1 := by
  intros
  constructor
  · exact SFT.Physics.FieldSourceResponse.Response.mk.inj
  · rintro ⟨rfl, rfl, rfl, rfl⟩
    rfl

set_option genInjectivity false in
structure Field {Carrier State : Type} (source : Source Carrier State) (Cell Value : Type) where
  support : List Cell
  responses : List (Response source Cell Value)
  complete : responses.map Response.cell = support

theorem _root_.SFT.Physics.FieldSourceResponse.Field.mk.inj : ∀ {Carrier State : Type} {source : SFT.Physics.FieldSourceResponse.Source Carrier State} {Cell Value : Type}
  {support : List Cell} {responses : List (SFT.Physics.FieldSourceResponse.Response source Cell Value)}
  {complete : List.map SFT.Physics.FieldSourceResponse.Response.cell responses = support} {support_1 : List Cell}
  {responses_1 : List (SFT.Physics.FieldSourceResponse.Response source Cell Value)}
  {complete_1 : List.map SFT.Physics.FieldSourceResponse.Response.cell responses_1 = support_1},
  SFT.Physics.FieldSourceResponse.Field.mk support responses complete =
      SFT.Physics.FieldSourceResponse.Field.mk support_1 responses_1 complete_1 →
    support = support_1 ∧ responses = responses_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | exact HEq.rfl | apply And.intro

theorem _root_.SFT.Physics.FieldSourceResponse.Field.mk.inj_iff : ∀ {Carrier State : Type} {source : SFT.Physics.FieldSourceResponse.Source Carrier State} {Cell Value : Type}
  (support : List Cell) (responses : List (SFT.Physics.FieldSourceResponse.Response source Cell Value))
  (complete : List.map SFT.Physics.FieldSourceResponse.Response.cell responses = support) (support_1 : List Cell)
  (responses_1 : List (SFT.Physics.FieldSourceResponse.Response source Cell Value))
  (complete_1 : List.map SFT.Physics.FieldSourceResponse.Response.cell responses_1 = support_1),
  SFT.Physics.FieldSourceResponse.Field.mk support responses complete =
      SFT.Physics.FieldSourceResponse.Field.mk support_1 responses_1 complete_1 ↔
    support = support_1 ∧ responses = responses_1 := by
  intros
  constructor
  · exact SFT.Physics.FieldSourceResponse.Field.mk.inj
  · rintro ⟨rfl, rfl⟩
    rfl

def generated {Carrier State Cell Value : Type} (source : Source Carrier State)
    (support : List Cell) (respond : (cell : Cell) → Response source Cell Value)
    (retains : ∀ cell, (respond cell).cell = cell) : Field source Cell Value :=
  ⟨support,support.map respond,by
    induction support with
    | nil => rfl
    | cons c cs ih =>
      change (respond c).cell :: (cs.map respond).map Response.cell = c :: cs
      rw [retains c,ih]⟩

theorem completeSupport {Carrier State Cell Value : Type} {s : Source Carrier State}
    (f : Field s Cell Value) : f.responses.map Response.cell = f.support := f.complete

theorem responseCount {Carrier State Cell Value : Type} {s : Source Carrier State}
    (f : Field s Cell Value) : f.responses.length = f.support.length := by
  have lengths (rs : List (Response s Cell Value)) : (rs.map Response.cell).length = rs.length := by
    induction rs with
    | nil => rfl
    | cons r rs ih => exact congrArg Nat.succ ih
  exact (lengths f.responses).symm.trans (congrArg List.length f.complete)

def appendResponse {Carrier State Cell Value : Type} {s : Source Carrier State}
    (f : Field s Cell Value) (response : Response s Cell Value) : Field s Cell Value :=
  ⟨f.support ++ [response.cell],f.responses ++ [response],by
    rw [ReferenceRealization.mapAppendOne,f.complete]⟩

theorem successorRetainsAllResponses {Carrier State Cell Value : Type} {s : Source Carrier State}
    (f : Field s Cell Value) (response : Response s Cell Value) :
    (appendResponse f response).responses = f.responses ++ [response] := rfl

theorem successorRetainsSupport {Carrier State Cell Value : Type} {s : Source Carrier State}
    (f : Field s Cell Value) (response : Response s Cell Value) :
    (appendResponse f response).support = f.support ++ [response.cell] := rfl

theorem noOmittedCell {Carrier State Cell Value : Type} {s : Source Carrier State}
    (f : Field s Cell Value) (cell : Cell) (present : cell ∈ f.support) :
    cell ∈ f.responses.map Response.cell := by rw [f.complete]; exact present

theorem noUngeneratedCell {Carrier State Cell Value : Type} {s : Source Carrier State}
    (f : Field s Cell Value) (cell : Cell) (present : cell ∈ f.responses.map Response.cell) :
    cell ∈ f.support := by rw [← f.complete]; exact present

theorem sourceTraceRetained {Carrier State Cell Value : Type} {s : Source Carrier State}
    (r : Response s Cell Value) :
    (changes r.propagation).map (fun row => (row.sourceIdentity,row.actionRecord)) = sourceRecords r.propagation :=
  allSourceRecordsRetained _

theorem fullObservedPropagation {Carrier State Cell Value : Type} {s : Source Carrier State}
    (r : Response s Cell Value) : (events r.propagation).length = count r.propagation + 1 := completeEventCount _

theorem changedResponseDistinguished {Carrier State Cell Value : Type} {s : Source Carrier State}
    (a b : Response s Cell Value) (h : a.observation ≠ b.observation) : a ≠ b :=
  fun same => h (congrArg Response.observation same)

theorem changedCellDistinguished {Carrier State Cell Value : Type} {s : Source Carrier State}
    (a b : Response s Cell Value) (h : a.cell ≠ b.cell) : a ≠ b := fun same => h (congrArg Response.cell same)

end SFT.Physics.FieldSourceResponse
