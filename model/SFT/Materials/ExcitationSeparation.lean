import SFT.Physics.ThermoResponse
import SFT.Materials.MaterialCarrier
namespace SFT.Materials.ExcitationSeparation
open SFT.Physics SFT.Mathematics.FoldScalar SFT.Foundation.ExactOperations

set_option genInjectivity false in
structure Record (C : Type) (context : ThermoResponse.HeldContext) where
 material : MaterialCarrier.Record C
 probe : ThermoResponse.Probe context
 before : MechanicalLocation.Displacement String
 after : MechanicalLocation.Displacement String
 firstIdentity : after.first.referenceIdentity = before.first.referenceIdentity
 secondIdentity : after.second.referenceIdentity = before.second.referenceIdentity
 firstSupport : after.first.support = before.first.support
 secondSupport : after.second.support = before.second.support
 directionHeld : after.held = before.held
 bondLabel : String
 bondHeld : (before.first.referenceIdentity,before.second.referenceIdentity,bondLabel) ∈ material.bonding
 beforeReading : probe.responseBefore.value = .positive .forward before.separation
 afterReading : probe.responseAfter.value = .positive .forward after.separation
 conditions : SFT.Host.Canonical.Value
 temperatureBoundary : SFT.Host.Canonical.Value

theorem Record.mk.inj {C : Type} {context : SFT.Physics.ThermoResponse.HeldContext} {material : SFT.Materials.MaterialCarrier.Record C} {probe : SFT.Physics.ThermoResponse.Probe context} {before after : SFT.Physics.MechanicalLocation.Displacement String} {firstIdentity : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first after) = SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first before)} {secondIdentity : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second after) = SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second before)} {firstSupport : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first after) = SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first before)} {secondSupport : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second after) = SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second before)} {directionHeld : SFT.Physics.MechanicalLocation.Displacement.held after = SFT.Physics.MechanicalLocation.Displacement.held before} {bondLabel : String} {bondHeld : (SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first before), SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second before), bondLabel) ∈ SFT.Materials.MaterialCarrier.Record.bonding material} {beforeReading : SFT.Physics.ThermoResponse.Reading.value (SFT.Physics.ThermoResponse.Probe.responseBefore probe) = SFT.Mathematics.FoldScalar.Scalar.positive SFT.Mathematics.FoldScalar.Orientation.forward (SFT.Physics.MechanicalLocation.Displacement.separation before)} {afterReading : SFT.Physics.ThermoResponse.Reading.value (SFT.Physics.ThermoResponse.Probe.responseAfter probe) = SFT.Mathematics.FoldScalar.Scalar.positive SFT.Mathematics.FoldScalar.Orientation.forward (SFT.Physics.MechanicalLocation.Displacement.separation after)} {conditions temperatureBoundary : SFT.Host.Canonical.Value} {material_1 : SFT.Materials.MaterialCarrier.Record C} {probe_1 : SFT.Physics.ThermoResponse.Probe context} {before_1 after_1 : SFT.Physics.MechanicalLocation.Displacement String} {firstIdentity_1 : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first after_1) = SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first before_1)} {secondIdentity_1 : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second after_1) = SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second before_1)} {firstSupport_1 : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first after_1) = SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first before_1)} {secondSupport_1 : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second after_1) = SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second before_1)} {directionHeld_1 : SFT.Physics.MechanicalLocation.Displacement.held after_1 = SFT.Physics.MechanicalLocation.Displacement.held before_1} {bondLabel_1 : String} {bondHeld_1 : (SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first before_1), SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second before_1), bondLabel_1) ∈ SFT.Materials.MaterialCarrier.Record.bonding material_1} {beforeReading_1 : SFT.Physics.ThermoResponse.Reading.value (SFT.Physics.ThermoResponse.Probe.responseBefore probe_1) = SFT.Mathematics.FoldScalar.Scalar.positive SFT.Mathematics.FoldScalar.Orientation.forward (SFT.Physics.MechanicalLocation.Displacement.separation before_1)} {afterReading_1 : SFT.Physics.ThermoResponse.Reading.value (SFT.Physics.ThermoResponse.Probe.responseAfter probe_1) = SFT.Mathematics.FoldScalar.Scalar.positive SFT.Mathematics.FoldScalar.Orientation.forward (SFT.Physics.MechanicalLocation.Displacement.separation after_1)} {conditions_1 temperatureBoundary_1 : SFT.Host.Canonical.Value} (h : Record.mk material probe before after firstIdentity secondIdentity firstSupport secondSupport directionHeld bondLabel bondHeld beforeReading afterReading conditions temperatureBoundary = Record.mk material_1 probe_1 before_1 after_1 firstIdentity_1 secondIdentity_1 firstSupport_1 secondSupport_1 directionHeld_1 bondLabel_1 bondHeld_1 beforeReading_1 afterReading_1 conditions_1 temperatureBoundary_1) :
    material = material_1 ∧ probe = probe_1 ∧ before = before_1 ∧ after = after_1 ∧ bondLabel = bondLabel_1 ∧ conditions = conditions_1 ∧ temperatureBoundary = temperatureBoundary_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {C : Type} {context : SFT.Physics.ThermoResponse.HeldContext} {material : SFT.Materials.MaterialCarrier.Record C} {probe : SFT.Physics.ThermoResponse.Probe context} {before after : SFT.Physics.MechanicalLocation.Displacement String} {firstIdentity : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first after) = SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first before)} {secondIdentity : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second after) = SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second before)} {firstSupport : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first after) = SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first before)} {secondSupport : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second after) = SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second before)} {directionHeld : SFT.Physics.MechanicalLocation.Displacement.held after = SFT.Physics.MechanicalLocation.Displacement.held before} {bondLabel : String} {bondHeld : (SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first before), SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second before), bondLabel) ∈ SFT.Materials.MaterialCarrier.Record.bonding material} {beforeReading : SFT.Physics.ThermoResponse.Reading.value (SFT.Physics.ThermoResponse.Probe.responseBefore probe) = SFT.Mathematics.FoldScalar.Scalar.positive SFT.Mathematics.FoldScalar.Orientation.forward (SFT.Physics.MechanicalLocation.Displacement.separation before)} {afterReading : SFT.Physics.ThermoResponse.Reading.value (SFT.Physics.ThermoResponse.Probe.responseAfter probe) = SFT.Mathematics.FoldScalar.Scalar.positive SFT.Mathematics.FoldScalar.Orientation.forward (SFT.Physics.MechanicalLocation.Displacement.separation after)} {conditions temperatureBoundary : SFT.Host.Canonical.Value} {material_1 : SFT.Materials.MaterialCarrier.Record C} {probe_1 : SFT.Physics.ThermoResponse.Probe context} {before_1 after_1 : SFT.Physics.MechanicalLocation.Displacement String} {firstIdentity_1 : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first after_1) = SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first before_1)} {secondIdentity_1 : SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second after_1) = SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second before_1)} {firstSupport_1 : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first after_1) = SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.first before_1)} {secondSupport_1 : SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second after_1) = SFT.Physics.MechanicalLocation.Location.support (SFT.Physics.MechanicalLocation.Displacement.second before_1)} {directionHeld_1 : SFT.Physics.MechanicalLocation.Displacement.held after_1 = SFT.Physics.MechanicalLocation.Displacement.held before_1} {bondLabel_1 : String} {bondHeld_1 : (SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.first before_1), SFT.Physics.MechanicalLocation.Location.referenceIdentity (SFT.Physics.MechanicalLocation.Displacement.second before_1), bondLabel_1) ∈ SFT.Materials.MaterialCarrier.Record.bonding material_1} {beforeReading_1 : SFT.Physics.ThermoResponse.Reading.value (SFT.Physics.ThermoResponse.Probe.responseBefore probe_1) = SFT.Mathematics.FoldScalar.Scalar.positive SFT.Mathematics.FoldScalar.Orientation.forward (SFT.Physics.MechanicalLocation.Displacement.separation before_1)} {afterReading_1 : SFT.Physics.ThermoResponse.Reading.value (SFT.Physics.ThermoResponse.Probe.responseAfter probe_1) = SFT.Mathematics.FoldScalar.Scalar.positive SFT.Mathematics.FoldScalar.Orientation.forward (SFT.Physics.MechanicalLocation.Displacement.separation after_1)} {conditions_1 temperatureBoundary_1 : SFT.Host.Canonical.Value} :
    Record.mk material probe before after firstIdentity secondIdentity firstSupport secondSupport directionHeld bondLabel bondHeld beforeReading afterReading conditions temperatureBoundary = Record.mk material_1 probe_1 before_1 after_1 firstIdentity_1 secondIdentity_1 firstSupport_1 secondSupport_1 directionHeld_1 bondLabel_1 bondHeld_1 beforeReading_1 afterReading_1 conditions_1 temperatureBoundary_1 ↔ material = material_1 ∧ probe = probe_1 ∧ before = before_1 ∧ after = after_1 ∧ bondLabel = bondLabel_1 ∧ conditions = conditions_1 ∧ temperatureBoundary = temperatureBoundary_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


variable {C : Type} {context : ThermoResponse.HeldContext}

def separationChange (r : Record C context) := ThermoResponse.responseChange r.probe

def excitationChange (r : Record C context) := ThermoResponse.sourceChange r.probe

def response (r : Record C context) := ThermoResponse.coefficient r.probe

theorem exactSeparationChange (r : Record C context) :
 separationChange r = subtract (.positive .forward r.after.separation) (.positive .forward r.before.separation) := by
 unfold separationChange ThermoResponse.responseChange
 rw [r.beforeReading,r.afterReading]

theorem generatedRecurrence (context : ThermoResponse.HeldContext) :
 SFT.Physics.GeneratorThreeDerivation.FirstReturn context.source context.recurrence :=
 ThermoResponse.recurrenceIsGenerated context

theorem allReadingsRecur (r : Record C context) :
 r.probe.sourceBefore.recurrenceState ∈ context.source::context.recurrence ∧
 r.probe.sourceAfter.recurrenceState ∈ context.source::context.recurrence ∧
 r.probe.responseBefore.recurrenceState ∈ context.source::context.recurrence ∧
 r.probe.responseAfter.recurrenceState ∈ context.source::context.recurrence :=
 ThermoResponse.allReadingsInSameRecurrence r.probe

theorem sameConstituentPair (r : Record C context) :
 r.after.first.referenceIdentity = r.before.first.referenceIdentity ∧
 r.after.second.referenceIdentity = r.before.second.referenceIdentity ∧
 r.after.first.support = r.before.first.support ∧
 r.after.second.support = r.before.second.support ∧ r.after.held = r.before.held :=
 ⟨r.firstIdentity,r.secondIdentity,r.firstSupport,r.secondSupport,r.directionHeld⟩

theorem retainedAdjacency (r : Record C context) :
 (r.after.first.referenceIdentity,r.after.second.referenceIdentity,r.bondLabel) ∈ r.material.bonding := by
 rw [r.firstIdentity,r.secondIdentity]
 exact r.bondHeld

theorem responseFromOriginalChanges (r : Record C context) :
 response r = ThermoTemperature.divideScalar (separationChange r) (excitationChange r) := rfl

theorem unchangedExcitationBoundary (r : Record C context)
 (same : r.probe.sourceAfter.value = r.probe.sourceBefore.value) :
 response r = .error "division by structural empty-One is undefined" :=
 ThermoResponse.sourceChangeBoundary r.probe same

theorem exactOrientedResponse (r : Record C context) (a b : Orientation) (x y : PositiveFraction)
 (separation : separationChange r = .positive a x) (excitation : excitationChange r = .positive b y) :
 response r = .ok (.positive (productOrientation a b) (quotientMagnitude x y)) :=
 ThermoResponse.orientedCoefficient r.probe a b x y separation excitation

def record (r : Record C context) := (r,excitationChange r,separationChange r,response r)

theorem materialIdentityRetained (r : Record C context) : (record r).1.material = r.material := rfl

theorem completeAdjacencyRetained (r : Record C context) :
 (record r).1.material.bonding = r.material.bonding := rfl

theorem conditionsRetained (r : Record C context) :
 (record r).1.conditions = r.conditions ∧ (record r).1.temperatureBoundary = r.temperatureBoundary := ⟨rfl,rfl⟩

def records (rs : List (Record C context)) := rs.map record

theorem base (r : Record C context) : records [r] = [record r] := rfl

theorem successor (rs : List (Record C context)) (r : Record C context) :
 records (rs ++ [r]) = records rs ++ [record r] := by
 induction rs with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons (record h)) ih
end SFT.Materials.ExcitationSeparation
