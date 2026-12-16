import SFT.Physics.WavePolarization
namespace SFT.Physics.WaveDispersion
open SFT.Foundation.Count.TraceDerivation

-- A registered response retains each recurrence, spatial repeat and causal path.
set_option genInjectivity false in
structure Response (Support State Clock Cell : Type) where
  spatial : WaveSpeedRelation.SpatialRepeat Support State Clock
  start : MechanicalEvents.Event Cell
  adjacent : MechanicalEvents.Event Cell → MechanicalEvents.Event Cell → Prop
  arrival : FieldLocality.Arrival adjacent start
  phase : MechanicalAngularMotion.Position spatial.wave.cycle

theorem Response.mk.inj {Support State Clock Cell : Type} {spatial : SFT.Physics.WaveSpeedRelation.SpatialRepeat Support State Clock} {start : SFT.Physics.MechanicalEvents.Event Cell} {adjacent : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrival : SFT.Physics.FieldLocality.Arrival adjacent start} {phase : SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle (SFT.Physics.WaveSpeedRelation.SpatialRepeat.wave spatial))} {spatial_1 : SFT.Physics.WaveSpeedRelation.SpatialRepeat Support State Clock} {start_1 : SFT.Physics.MechanicalEvents.Event Cell} {adjacent_1 : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrival_1 : SFT.Physics.FieldLocality.Arrival adjacent_1 start_1} {phase_1 : SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle (SFT.Physics.WaveSpeedRelation.SpatialRepeat.wave spatial_1))} (h : Response.mk spatial start adjacent arrival phase = Response.mk spatial_1 start_1 adjacent_1 arrival_1 phase_1) :
    spatial = spatial_1 ∧ start = start_1 ∧ adjacent = adjacent_1 ∧ arrival ≍ arrival_1 ∧ phase ≍ phase_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, HEq.rfl⟩

theorem Response.mk.inj_iff {Support State Clock Cell : Type} {spatial : SFT.Physics.WaveSpeedRelation.SpatialRepeat Support State Clock} {start : SFT.Physics.MechanicalEvents.Event Cell} {adjacent : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrival : SFT.Physics.FieldLocality.Arrival adjacent start} {phase : SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle (SFT.Physics.WaveSpeedRelation.SpatialRepeat.wave spatial))} {spatial_1 : SFT.Physics.WaveSpeedRelation.SpatialRepeat Support State Clock} {start_1 : SFT.Physics.MechanicalEvents.Event Cell} {adjacent_1 : SFT.Physics.MechanicalEvents.Event Cell → SFT.Physics.MechanicalEvents.Event Cell → Prop} {arrival_1 : SFT.Physics.FieldLocality.Arrival adjacent_1 start_1} {phase_1 : SFT.Physics.MechanicalAngularMotion.Position (SFT.Physics.WavePeriodFrequency.Wave.cycle (SFT.Physics.WaveSpeedRelation.SpatialRepeat.wave spatial_1))} :
    Response.mk spatial start adjacent arrival phase = Response.mk spatial_1 start_1 adjacent_1 arrival_1 phase_1 ↔ spatial = spatial_1 ∧ start = start_1 ∧ adjacent = adjacent_1 ∧ arrival ≍ arrival_1 ∧ phase ≍ phase_1 := by
  constructor
  · exact Response.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


variable {Label Support State Clock Cell : Type}

def records (labels : List Label) (rule : Label → Response Support State Clock Cell) :=
  labels.map (fun label => (label,rule label,WaveSpeedRelation.speed (rule label).spatial))

theorem everyLabelRetained (labels : List Label) (rule : Label → Response Support State Clock Cell) :
    (records labels rule).map Prod.fst = labels := by
  induction labels with
  | nil => rfl
  | cons a rest ih => exact congrArg (List.cons a) ih

theorem everyResponseRetained (labels : List Label) (rule : Label → Response Support State Clock Cell) :
    (records labels rule).map (fun row => row.2.1) = labels.map rule := by
  induction labels with
  | nil => rfl
  | cons a rest ih => exact congrArg (List.cons (rule a)) ih

theorem labelHasExactSpeed (rule : Label → Response Support State Clock Cell) (label : Label) :
    WaveSpeedRelation.speed (rule label).spatial =
      SFT.Mathematics.ExactRatioRelations.compose (WaveSpeedRelation.wavelength (rule label).spatial)
        (WavePeriodFrequency.frequency (rule label).spatial.wave) := rfl

theorem responseIsCausal (r : Response Support State Clock Cell) :
    ∀ row ∈ MechanicalEvents.changes (FieldLocality.trace r.arrival.propagation),
      r.adjacent row.before row.after := FieldLocality.everyTransitionAdjacent _

theorem phaseRetainsWholeRecurrence (r : Response Support State Clock Cell) :
    MechanicalEvents.changes r.phase.initialPath ++ MechanicalEvents.changes r.phase.remainingPath =
      MechanicalEvents.changes r.spatial.wave.cycle.recurrence.path := MechanicalAngularMotion.wholeTrace _

-- Distinct registered arrival timings remain distinct through every common
-- positive number of spatial repeats. Counts are generated path counts.
def repeatedTiming (r : Response Support State Clock Cell) (repeats : Nat) :=
  repeats * MechanicalEvents.count (FieldLocality.trace r.arrival.propagation)

theorem timingSeparationPersists (a b : Response Support State Clock Cell) (repeats : Nat)
    (positive : 0 < repeats)
    (different : MechanicalEvents.count (FieldLocality.trace a.arrival.propagation) ≠
      MechanicalEvents.count (FieldLocality.trace b.arrival.propagation)) :
    repeatedTiming a repeats ≠ repeatedTiming b repeats := by
  intro eq
  exact different (SFT.Mathematics.ExactRatioRelations.cancelPositive repeats _ _ positive eq)

theorem changedSpeedChangesResponse (a b : Response Support State Clock Cell)
    (different : WaveSpeedRelation.speed a.spatial ≠ WaveSpeedRelation.speed b.spatial) : a ≠ b :=
  fun eq => different (congrArg (fun r => WaveSpeedRelation.speed r.spatial) eq)

theorem successorPreservesLabels (labels : List Label) (rule : Label → Response Support State Clock Cell) (label : Label) :
    records (labels ++ [label]) rule = records labels rule ++ [(label,rule label,WaveSpeedRelation.speed (rule label).spatial)] :=
  ReferenceRealization.mapAppendOne _ _ _
end SFT.Physics.WaveDispersion
