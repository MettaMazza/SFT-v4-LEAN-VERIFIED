import SFT.Physics.VacuumLocalDrive
import SFT.Physics.VacuumInertia
namespace SFT.Physics.VacuumCovariation
open SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactOperations
open SFT.Mathematics.FoldScalar
open VacuumLocalDrive (PartInput positivePart magnitude)
structure Pair where
 vacuum : Part
 inertia : Part
 exchangeRatio : PositiveFraction
def pair (carrier : Part) : Pair := ⟨carrier,carrier,quotientMagnitude (magnitude carrier) (magnitude carrier)⟩
def vacuumInertiaPair (vacuum : PartInput) : Except String Pair := do
 let carrier ← positivePart vacuum
 pure (pair carrier)
structure Record where
 initialVacuum : Part
 initialInertia : Part
 drivenVacuum : Part
 drivenInertia : Part
 vacuumChange : PositiveFraction
 inertiaChange : PositiveFraction
 initialRatio : PositiveFraction
 drivenRatio : PositiveFraction
def record (initial driven : Part) : Except String Record :=
 let a:=pair initial
 let b:=pair driven
 if h : rightCross (magnitude a.vacuum) (magnitude b.vacuum)<leftCross (magnitude a.vacuum) (magnitude b.vacuum) then
  let vacuumChange:=leftRemainder (magnitude a.vacuum) (magnitude b.vacuum) h
  let inertiaChange:=leftRemainder (magnitude a.inertia) (magnitude b.inertia) h
  .ok ⟨a.vacuum,a.inertia,b.vacuum,b.inertia,vacuumChange,inertiaChange,a.exchangeRatio,b.exchangeRatio⟩
 else .error "the reduction-oriented witness requires a smaller driven carrier"
def covariationRecord (initial driven : PartInput) : Except String Record := do
 let a ← vacuumInertiaPair initial
 let b ← vacuumInertiaPair driven
 record a.vacuum b.vacuum
theorem identicalCarriers (p : Part) : (pair p).vacuum=(pair p).inertia := rfl
theorem ratioOne (p : Part) : (pair p).exchangeRatio.numerator=1 ∧ (pair p).exchangeRatio.denominator=1 :=
 SFT.Mathematics.ExactRatioRelations.reciprocalReturnsOne (magnitude p)
theorem admittedPair (p : Part) : vacuumInertiaPair (.fraction (asFraction p))=.ok (pair p) := by
 unfold vacuumInertiaPair
 rw [VacuumLocalDrive.positivePartAccepted]
 rfl
theorem sourceUnity : VacuumInertia.exchange=.ok (normalizePositive 1 1 (by decide) (by decide)) :=
 VacuumInertia.sourceAssembly
theorem recordAccepted (a b : Part) (h : strictlyLarger a b) : record a b=.ok
 ⟨a,a,b,b,leftRemainder (magnitude a) (magnitude b) h,leftRemainder (magnitude a) (magnitude b) h,(pair a).exchangeRatio,(pair b).exchangeRatio⟩ := by
 unfold record
 change rightCross (magnitude (pair a).vacuum) (magnitude (pair b).vacuum)<leftCross (magnitude (pair a).vacuum) (magnitude (pair b).vacuum) at h
 rw [dite_eq_left h]
 rfl
theorem recordRejected (a b : Part) (h : ¬ strictlyLarger a b) : record a b=.error "the reduction-oriented witness requires a smaller driven carrier" := by
 unfold record
 change ¬ (rightCross (magnitude (pair a).vacuum) (magnitude (pair b).vacuum)<leftCross (magnitude (pair a).vacuum) (magnitude (pair b).vacuum)) at h
 rw [dite_eq_right h]
theorem changesEqual (a b : Part) (h : strictlyLarger a b) :
 (record a b).map Record.vacuumChange=(record a b).map Record.inertiaChange := by
 rw [recordAccepted a b h]
 rfl
theorem positiveChanges (a b : Part) (h : strictlyLarger a b) :
 0<(leftRemainder (magnitude a) (magnitude b) h).numerator := VacuumLocalDrive.transferredPositive a b h
theorem bothRatiosOne (a b : Part) :
 (pair a).exchangeRatio.numerator=1 ∧ (pair a).exchangeRatio.denominator=1 ∧
 (pair b).exchangeRatio.numerator=1 ∧ (pair b).exchangeRatio.denominator=1 :=
 ⟨(ratioOne a).1,(ratioOne a).2,(ratioOne b).1,(ratioOne b).2⟩
theorem historicalChanges : (record VacuumLocalDrive.third VacuumLocalDrive.quarter).map
 (fun r => ((r.vacuumChange.numerator,r.vacuumChange.denominator),(r.inertiaChange.numerator,r.inertiaChange.denominator)))=.ok ((1,12),(1,12)) := rfl
theorem initialUnityWitness : (record VacuumLocalDrive.twoFifths VacuumLocalDrive.fifth).map
 (fun r => (r.initialRatio.numerator,r.initialRatio.denominator))=.ok (1,1) := rfl
theorem drivenUnityWitness : (record VacuumLocalDrive.twoFifths VacuumLocalDrive.fifth).map
 (fun r => (r.drivenRatio.numerator,r.drivenRatio.denominator))=.ok (1,1) := rfl
end SFT.Physics.VacuumCovariation
