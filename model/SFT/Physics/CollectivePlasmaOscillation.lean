import SFT.Physics.CollectivePlasma
import SFT.Physics.MechanicalConstraintOscillation
namespace SFT.Physics.CollectivePlasmaOscillation
open MechanicalConstraintOscillation FieldElectricDistinction
open SFT.Mathematics.FoldScalar

-- Source-bound charge displacement, field response and restoring path are
-- retained together; the source's observation closure supplies screening.
set_option genInjectivity false in
structure RestoringResponse (Part Support State ClockState Clock : Type) where
 coupling : CollectivePlasma.Coupling Part Support State ClockState Clock
 motion : Oscillation Support
 sameDisplacement : coupling.field.electric.work.displacement = motion.first.carrier

theorem RestoringResponse.mk.inj {Part Support State ClockState Clock : Type} {coupling : SFT.Physics.CollectivePlasma.Coupling Part Support State ClockState Clock} {motion : SFT.Physics.MechanicalConstraintOscillation.Oscillation Support} {sameDisplacement : SFT.Physics.MechanicalWorkEnergy.Work.displacement (SFT.Physics.FieldElectricPotential.ElectricInteraction.work (SFT.Physics.FieldElectromagnetic.Carrier.electric (SFT.Physics.CollectivePlasma.Coupling.field coupling))) = SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.MechanicalConstraintOscillation.Oscillation.first motion)} {coupling_1 : SFT.Physics.CollectivePlasma.Coupling Part Support State ClockState Clock} {motion_1 : SFT.Physics.MechanicalConstraintOscillation.Oscillation Support} {sameDisplacement_1 : SFT.Physics.MechanicalWorkEnergy.Work.displacement (SFT.Physics.FieldElectricPotential.ElectricInteraction.work (SFT.Physics.FieldElectromagnetic.Carrier.electric (SFT.Physics.CollectivePlasma.Coupling.field coupling_1))) = SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.MechanicalConstraintOscillation.Oscillation.first motion_1)} (h : RestoringResponse.mk coupling motion sameDisplacement = RestoringResponse.mk coupling_1 motion_1 sameDisplacement_1) :
    coupling = coupling_1 ∧ motion = motion_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem RestoringResponse.mk.inj_iff {Part Support State ClockState Clock : Type} {coupling : SFT.Physics.CollectivePlasma.Coupling Part Support State ClockState Clock} {motion : SFT.Physics.MechanicalConstraintOscillation.Oscillation Support} {sameDisplacement : SFT.Physics.MechanicalWorkEnergy.Work.displacement (SFT.Physics.FieldElectricPotential.ElectricInteraction.work (SFT.Physics.FieldElectromagnetic.Carrier.electric (SFT.Physics.CollectivePlasma.Coupling.field coupling))) = SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.MechanicalConstraintOscillation.Oscillation.first motion)} {coupling_1 : SFT.Physics.CollectivePlasma.Coupling Part Support State ClockState Clock} {motion_1 : SFT.Physics.MechanicalConstraintOscillation.Oscillation Support} {sameDisplacement_1 : SFT.Physics.MechanicalWorkEnergy.Work.displacement (SFT.Physics.FieldElectricPotential.ElectricInteraction.work (SFT.Physics.FieldElectromagnetic.Carrier.electric (SFT.Physics.CollectivePlasma.Coupling.field coupling_1))) = SFT.Physics.QuantityCarrier.Observation.carrier (SFT.Physics.MechanicalConstraintOscillation.Oscillation.first motion_1)} :
    RestoringResponse.mk coupling motion sameDisplacement = RestoringResponse.mk coupling_1 motion_1 sameDisplacement_1 ↔ coupling = coupling_1 ∧ motion = motion_1 := by
  constructor
  · exact RestoringResponse.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


variable {Part Support State ClockState Clock : Type}

theorem returnedDisplacement (r : RestoringResponse Part Support State ClockState Clock) :
 r.motion.last.carrier = r.coupling.field.electric.work.displacement :=
 (forcedCarrierReturn r.motion).trans r.sameDisplacement.symm

theorem intermediateSeparationDistinguished (r : RestoringResponse Part Support State ClockState Clock) :
 r.motion.middle.carrier ≠ r.coupling.field.electric.work.displacement := by
 rw [r.sameDisplacement]
 exact intermediateCarrierDistinct r.motion

theorem bothRestoringStepsRetained (r : RestoringResponse Part Support State ClockState Clock) :
 MechanicalEvents.sourceRecords (path r.motion) =
 [(r.motion.outward.sourceIdentity,r.motion.outward.actionRecord),
  (r.motion.returning.sourceIdentity,r.motion.returning.actionRecord)] := fullTransferTrace _

theorem reversedChargeReversesField (value : Scalar) (charge : Charge) :
 FieldElectricPotential.normalizeCharge value (FieldElectricDistinction.reverse charge) =
 SFT.Mathematics.FoldScalar.reverse (FieldElectricPotential.normalizeCharge value charge) :=
 FieldElectricPotential.reversedChargeReversesResponse value charge

theorem recurrenceRetainsCharge (r : RestoringResponse Part Support State ClockState Clock)
 (step : MechanicalEvents.Row State) :
 (FieldInduction.electricResponse r.coupling.field.induction step).charge = r.coupling.transfer.carrier :=
 CollectivePlasma.coupledMotionRetainsCarrier _ step

set_option genInjectivity false in
structure ScreenedResponse where
 cells : CollectiveCoarseGrain.NetworkObservation
 left : String
 right : String
 leftPresent : left ∈ cells.graph.nodes
 rightPresent : right ∈ cells.graph.nodes

theorem ScreenedResponse.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : ScreenedResponse.mk x0 x1 x2 x3 x4 = ScreenedResponse.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ HEq x4 y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, HEq.rfl⟩

theorem ScreenedResponse.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : ScreenedResponse.mk x0 x1 x2 x3 x4 = ScreenedResponse.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ HEq x4 y4 := by
  constructor
  · exact ScreenedResponse.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def screened (s : ScreenedResponse) : Prop := CollectiveCoarseGrain.sameMacroClass s.cells s.left s.right

theorem screeningExactlyClosedObservation (s : ScreenedResponse) : screened s ↔
 SFT.Mathematics.GeometryTopology.image s.cells.observation s.left =
 SFT.Mathematics.GeometryTopology.image s.cells.observation s.right := by
 constructor
 · intro h
   obtain ⟨label,_,_,left,right⟩ := (CollectiveCoarseGrain.sameClassExactly _ _ _).mp h
   exact left.trans right.symm
 · intro h
   obtain ⟨label,members,row,member,_⟩ := CollectiveCoarseGrain.everyCellHasUniqueClass s.cells s.left s.leftPresent
   have full := CollectiveCoarseGrain.everyClassIsCompleteFibre s.cells label members row
   rw [full] at member
   have left := ((CollectiveCoarseGrain.exactRegion s.cells label s.left).mp member).2
   apply (CollectiveCoarseGrain.sameClassExactly _ _ _).mpr
   exact ⟨label,s.leftPresent,s.rightPresent,left,h.symm.trans left⟩

theorem screenedSourceRetained (s : ScreenedResponse) (_ : screened s) :
 s.left ∈ s.cells.graph.nodes ∧ s.right ∈ s.cells.graph.nodes := ⟨s.leftPresent,s.rightPresent⟩

theorem distinctObservationNotScreened (s : ScreenedResponse)
 (different : SFT.Mathematics.GeometryTopology.image s.cells.observation s.left ≠
 SFT.Mathematics.GeometryTopology.image s.cells.observation s.right) : ¬ screened s :=
 fun h => different ((screeningExactlyClosedObservation s).mp h)

abbrev arbitraryRestoringPath := @MechanicalConstraintOscillation.finiteClosedRestoration
abbrev arbitraryPeriod := @MechanicalConstraintOscillation.arbitraryPeriodExact
abbrev completeChargeConservation := @CollectivePlasma.collectiveChargeConserved
end SFT.Physics.CollectivePlasmaOscillation
