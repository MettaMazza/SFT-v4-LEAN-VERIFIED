import SFT.Physics.VacuumLocalDrive
import SFT.Physics.VacuumInertia
namespace SFT.Physics.VacuumCovariation
open SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactOperations
open SFT.Mathematics.FoldScalar
open VacuumLocalDrive (PartInput positivePart magnitude)
set_option genInjectivity false in
structure Pair where
 vacuum : Part
 inertia : Part
 exchangeRatio : PositiveFraction

theorem Pair.mk.inj {x0 x1 x2 y0 y1 y2} (h : Pair.mk x0 x1 x2 = Pair.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Pair.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Pair.mk x0 x1 x2 = Pair.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Pair.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def pair (carrier : Part) : Pair := ⟨carrier,carrier,quotientMagnitude (magnitude carrier) (magnitude carrier)⟩
def vacuumInertiaPair (vacuum : PartInput) : Except String Pair := do
 let carrier ← positivePart vacuum
 pure (pair carrier)
set_option genInjectivity false in
structure Record where
 initialVacuum : Part
 initialInertia : Part
 drivenVacuum : Part
 drivenInertia : Part
 vacuumChange : PositiveFraction
 inertiaChange : PositiveFraction
 initialRatio : PositiveFraction
 drivenRatio : PositiveFraction

theorem Record.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Record.mk x0 x1 x2 x3 x4 x5 x6 x7 = Record.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Record.mk x0 x1 x2 x3 x4 x5 x6 x7 = Record.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl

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
