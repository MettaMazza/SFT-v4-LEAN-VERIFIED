import SFT.Physics.CosmoExpansion
namespace SFT.Physics.CosmoBackground

set_option genInjectivity false in
inductive Contribution (Observation : Type) where
 | foreground : Observation → Contribution Observation
 | background : Observation → Contribution Observation

theorem Contribution.background.inj {Observation : Type} {a a_1 : Observation} (h : Contribution.background a = Contribution.background a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Contribution.background.inj_iff {Observation : Type} {a a_1 : Observation} :
    Contribution.background a = Contribution.background a_1 ↔ a = a_1 := by
  constructor
  · exact Contribution.background.inj
  · rintro h0
    cases h0
    rfl

theorem Contribution.foreground.inj {Observation : Type} {a a_1 : Observation} (h : Contribution.foreground a = Contribution.foreground a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Contribution.foreground.inj_iff {Observation : Type} {a a_1 : Observation} :
    Contribution.foreground a = Contribution.foreground a_1 ↔ a = a_1 := by
  constructor
  · exact Contribution.foreground.inj
  · rintro h0
    cases h0
    rfl


def observation {Observation : Type} : Contribution Observation → Observation
 | .foreground value => value
 | .background value => value

def foregrounds {Observation : Type} : List (Contribution Observation) → List Observation
 | [] => []
 | .foreground value::rest => value::foregrounds rest
 | .background _::rest => foregrounds rest

def backgrounds {Observation : Type} : List (Contribution Observation) → List Observation
 | [] => []
 | .foreground _::rest => backgrounds rest
 | .background value::rest => value::backgrounds rest

theorem everyObservationAccountedFor {Observation : Type} (rows : List (Contribution Observation)) :
 (foregrounds rows).length+(backgrounds rows).length=rows.length := by
 induction rows with
 | nil => rfl
 | cons row rest ih =>
  cases row with
  | foreground value => exact (Nat.succ_add _ _).trans (congrArg Nat.succ ih)
  | background value => exact (Nat.add_succ _ _).trans (congrArg Nat.succ ih)

theorem backgroundMembership {Observation : Type} (rows : List (Contribution Observation)) (value : Observation) :
 value ∈ backgrounds rows ↔ Contribution.background value ∈ rows := by
 induction rows with
 | nil => constructor <;> intro h <;> cases h
 | cons row rest ih =>
  cases row with
  | foreground other =>
   constructor
   · intro h; exact List.Mem.tail _ (ih.mp h)
   · intro h; cases h with | tail _ h => exact ih.mpr h
  | background other =>
   constructor
   · intro h; cases h with
     | head => exact List.Mem.head _
     | tail _ h => exact List.Mem.tail _ (ih.mp h)
   · intro h; cases h with
     | head => exact List.Mem.head _
     | tail _ h => exact List.Mem.tail _ (ih.mpr h)

set_option genInjectivity false in
structure Cell (Observation : Type) where
 direction : String
 frequency : String
 completeContributions : List (Contribution Observation)
 thermalClass : String

theorem Cell.mk.inj {Observation : Type} {direction frequency : String} {completeContributions : List (Contribution Observation)} {thermalClass direction_1 frequency_1 : String} {completeContributions_1 : List (Contribution Observation)} {thermalClass_1 : String} (h : Cell.mk direction frequency completeContributions thermalClass = Cell.mk direction_1 frequency_1 completeContributions_1 thermalClass_1) :
    direction = direction_1 ∧ frequency = frequency_1 ∧ completeContributions = completeContributions_1 ∧ thermalClass = thermalClass_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Cell.mk.inj_iff {Observation : Type} {direction frequency : String} {completeContributions : List (Contribution Observation)} {thermalClass direction_1 frequency_1 : String} {completeContributions_1 : List (Contribution Observation)} {thermalClass_1 : String} :
    Cell.mk direction frequency completeContributions thermalClass = Cell.mk direction_1 frequency_1 completeContributions_1 thermalClass_1 ↔ direction = direction_1 ∧ frequency = frequency_1 ∧ completeContributions = completeContributions_1 ∧ thermalClass = thermalClass_1 := by
  constructor
  · exact Cell.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def fullSupport (directions frequencies : List String) := directions.flatMap (fun d => frequencies.map (fun f => (d,f)))

set_option genInjectivity false in
structure Field (Observation : Type) where
 directions : List String
 frequencies : List String
 cells : List (Cell Observation)
 present : cells ≠ []
 complete : cells.map (fun row => (row.direction,row.frequency))=fullSupport directions frequencies

theorem Field.mk.inj {Observation : Type} {directions frequencies : List String} {cells : List (Cell Observation)} {present : cells ≠ []} {complete : List.map (fun row => (Cell.direction row, Cell.frequency row)) cells = fullSupport directions frequencies} {directions_1 frequencies_1 : List String} {cells_1 : List (Cell Observation)} {present_1 : cells_1 ≠ []} {complete_1 : List.map (fun row => (Cell.direction row, Cell.frequency row)) cells_1 = fullSupport directions_1 frequencies_1} (h : Field.mk directions frequencies cells present complete = Field.mk directions_1 frequencies_1 cells_1 present_1 complete_1) :
    directions = directions_1 ∧ frequencies = frequencies_1 ∧ cells = cells_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Field.mk.inj_iff {Observation : Type} {directions frequencies : List String} {cells : List (Cell Observation)} {present : cells ≠ []} {complete : List.map (fun row => (Cell.direction row, Cell.frequency row)) cells = fullSupport directions frequencies} {directions_1 frequencies_1 : List String} {cells_1 : List (Cell Observation)} {present_1 : cells_1 ≠ []} {complete_1 : List.map (fun row => (Cell.direction row, Cell.frequency row)) cells_1 = fullSupport directions_1 frequencies_1} :
    Field.mk directions frequencies cells present complete = Field.mk directions_1 frequencies_1 cells_1 present_1 complete_1 ↔ directions = directions_1 ∧ frequencies = frequencies_1 ∧ cells = cells_1 := by
  constructor
  · exact Field.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


-- The thermal-class reading is retained observation data. The law identifies
-- invariance across the complete declared support; it does not fit that class.
def frequencyInvariant {Observation : Type} (field : Field Observation) (thermal : String) : Prop :=
 ∀ row ∈ field.cells, row.thermalClass=thermal

theorem invariantClassUnique {Observation : Type} (field : Field Observation) (first second : String)
 (hfirst : frequencyInvariant field first) (hsecond : frequencyInvariant field second) : first=second := by
 cases eq : field.cells with
 | nil => exact False.elim (field.present eq)
 | cons row rest =>
  have member : row ∈ field.cells := by rw [eq]; exact List.Mem.head _
  exact (hfirst row member).symm.trans (hsecond row member)

theorem noDeclaredDirectionFrequencyOmitted {Observation : Type} (field : Field Observation) :
 field.cells.map (fun row => (row.direction,row.frequency))=fullSupport field.directions field.frequencies := field.complete

theorem foregroundSeparationKeepsEveryRecord {Observation : Type} (row : Cell Observation) :
 (foregrounds row.completeContributions).length+(backgrounds row.completeContributions).length=row.completeContributions.length :=
 everyObservationAccountedFor _

theorem discordantCellExcludesBackgroundClass {Observation : Type} (field : Field Observation) (thermal : String)
 (row : Cell Observation) (member : row ∈ field.cells) (different : row.thermalClass ≠ thermal) : ¬ frequencyInvariant field thermal :=
 fun same => different (same row member)
abbrev SourceField (Emission Observation SourceClock ObserverClock Cell Carrier : Type) :=
 Field (CosmoRedshift.Record Emission Observation SourceClock ObserverClock Cell Carrier)

theorem sourceObservationCausal {Emission Observation SourceClock ObserverClock Cell Carrier : Type}
 (record : CosmoRedshift.Record Emission Observation SourceClock ObserverClock Cell Carrier) :
 ∀ step ∈ MechanicalEvents.changes (FieldLocality.trace record.path), record.adjacent step.before step.after :=
 CosmoRedshift.everyPathStepCausal record

end SFT.Physics.CosmoBackground
