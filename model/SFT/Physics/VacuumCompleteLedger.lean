import SFT.Physics.VacuumPositiveFloor
import SFT.Physics.VacuumCycle
namespace SFT.Physics.VacuumCompleteLedger
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open SFT.Mathematics.FoldScalar
open VacuumLocalDrive (PartInput magnitude)
def fractionEqual (a b : PositiveFraction) : Bool := a.numerator*b.denominator==b.numerator*a.denominator
def informationRecord : List String := ["initial-pair","drive-act","driven-pair","outward-transfer","restoration-act","restored-pair"]
set_option genInjectivity false in
structure Ledger where
 change : VacuumCovariation.Record
 outwardTransfer : PositiveFraction
 restorationTransfer : PositiveFraction
 restoredVacuum : PositiveFraction
 restoredInertia : PositiveFraction
 information : List String
 closed : Bool

theorem Ledger.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Ledger.mk x0 x1 x2 x3 x4 x5 x6 = Ledger.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Ledger.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Ledger.mk x0 x1 x2 x3 x4 x5 x6 = Ledger.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Ledger.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def assemble (change : VacuumCovariation.Record) : Except String Ledger :=
 if !(fractionEqual change.vacuumChange change.inertiaChange) then
  .error "vacuum and inertia changes did not remain at exchange ratio One"
 else
  let transfer:=change.vacuumChange
  let vacuum:=sumMagnitude (magnitude change.drivenVacuum) transfer
  let inertia:=sumMagnitude (magnitude change.drivenInertia) transfer
  .ok ⟨change,transfer,transfer,vacuum,inertia,informationRecord,
    fractionEqual vacuum (magnitude change.initialVacuum) && fractionEqual inertia (magnitude change.initialInertia)⟩
def completeDriveResponseLedger (initial driven : PartInput) : Except String Ledger := do
 let change ← VacuumCovariation.covariationRecord initial driven
 assemble change
theorem fractionEqualSelf (a : PositiveFraction) : fractionEqual a a=true := by
 unfold fractionEqual
 exact SFT.Foundation.CommonRefinement.naturalEqualityReflexive _
theorem equalityFromCross (a b : PositiveFraction) (h : a.numerator*b.denominator=b.numerator*a.denominator) : fractionEqual a b=true := by
 unfold fractionEqual
 rw [h]
 exact SFT.Foundation.CommonRefinement.naturalEqualityReflexive _
private theorem swapLast (a b c : Nat) : (a*b)*c=(a*c)*b := by
 rw [SFT.Foundation.FractionReduction.mulAssoc a b c,Nat.mul_comm b c,←SFT.Foundation.FractionReduction.mulAssoc a c b]
theorem restoredCross (a b : PositiveFraction) (h : rightCross a b<leftCross a b) :
 (sumMagnitude b (leftRemainder a b h)).numerator*a.denominator=
 a.numerator*(sumMagnitude b (leftRemainder a b h)).denominator := by
 let t:=leftRemainder a b h
 let s:=sumMagnitude b t
 have hc := leftRemainderReconstructs a b h
 change (b.numerator*a.denominator)*t.denominator+t.numerator*(a.denominator*b.denominator)=
  (a.numerator*b.denominator)*t.denominator at hc
 have hs := sumExact b t
 have hx : (b.numerator*t.denominator+t.numerator*b.denominator)*a.denominator=
  a.numerator*(b.denominator*t.denominator) := by
  calc
   _ = (b.numerator*t.denominator)*a.denominator+(t.numerator*b.denominator)*a.denominator := SFT.Mathematics.FoldScalar.addMultiply _ _ _
   _ = (b.numerator*a.denominator)*t.denominator+t.numerator*(a.denominator*b.denominator) :=
    (congrArg (fun n=>n+(t.numerator*b.denominator)*a.denominator) (swapLast b.numerator t.denominator a.denominator)).trans
     (congrArg (fun n=>(b.numerator*a.denominator)*t.denominator+n) ((SFT.Foundation.FractionReduction.mulAssoc _ _ _).trans (congrArg (fun n=>t.numerator*n) (Nat.mul_comm _ _))))
   _ = (a.numerator*b.denominator)*t.denominator := hc
   _ = _ := SFT.Foundation.FractionReduction.mulAssoc _ _ _
 have hv : 0<b.denominator*t.denominator := Nat.mul_pos (Nat.pos_of_ne_zero b.denominatorNonzero) (Nat.pos_of_ne_zero t.denominatorNonzero)
 apply Nat.eq_of_mul_eq_mul_right hv
 change (s.numerator*a.denominator)*(b.denominator*t.denominator)=
  (a.numerator*s.denominator)*(b.denominator*t.denominator)
 calc
  _ = (s.numerator*(b.denominator*t.denominator))*a.denominator := swapLast _ _ _
  _ = ((b.numerator*t.denominator+t.numerator*b.denominator)*s.denominator)*a.denominator :=
    congrArg (fun n=>n*a.denominator) hs.symm
  _ = ((b.numerator*t.denominator+t.numerator*b.denominator)*a.denominator)*s.denominator := swapLast _ _ _
  _ = (a.numerator*(b.denominator*t.denominator))*s.denominator := congrArg (fun n=>n*s.denominator) hx
  _ = _ := swapLast _ _ _
theorem restoredEquality (a b : PositiveFraction) (h : rightCross a b<leftCross a b) :
 fractionEqual (sumMagnitude b (leftRemainder a b h)) a=true := equalityFromCross _ _ (restoredCross a b h)
def sourceChange (a b : Part) (h : strictlyLarger a b) : VacuumCovariation.Record :=
 ⟨a,a,b,b,leftRemainder (magnitude a) (magnitude b) h,leftRemainder (magnitude a) (magnitude b) h,
 (VacuumCovariation.pair a).exchangeRatio,(VacuumCovariation.pair b).exchangeRatio⟩
theorem admittedSourceChange (a b : Part) (h : strictlyLarger a b) :
 VacuumCovariation.covariationRecord (.fraction (asFraction a)) (.fraction (asFraction b))=.ok (sourceChange a b h) := by
 unfold VacuumCovariation.covariationRecord
 rw [VacuumCovariation.admittedPair,VacuumCovariation.admittedPair]
 change VacuumCovariation.record a b=.ok (sourceChange a b h)
 exact VacuumCovariation.recordAccepted a b h
theorem assembledCycleClosed (a b : Part) (h : strictlyLarger a b) :
 (assemble (sourceChange a b h)).map Ledger.closed=.ok true := by
 change rightCross (magnitude a) (magnitude b)<leftCross (magnitude a) (magnitude b) at h
 unfold assemble sourceChange
 rw [fractionEqualSelf]
 change Except.ok (fractionEqual (sumMagnitude (magnitude b) (leftRemainder (magnitude a) (magnitude b) h)) (magnitude a) &&
  fractionEqual (sumMagnitude (magnitude b) (leftRemainder (magnitude a) (magnitude b) h)) (magnitude a))=Except.ok true
 rw [restoredEquality]
 rfl
theorem everyLawfulCycleClosed (a b : Part) (h : strictlyLarger a b) :
 (completeDriveResponseLedger (.fraction (asFraction a)) (.fraction (asFraction b))).map Ledger.closed=.ok true := by
 unfold completeDriveResponseLedger
 rw [admittedSourceChange a b h]
 exact assembledCycleClosed a b h
theorem completeInformation : informationRecord.length=6 := rfl
def appendCycle (history : List String) : List String := history++informationRecord
theorem retainsEarlierHistory (history : List String) : appendCycle history=history++informationRecord := rfl
theorem originalClosed : (completeDriveResponseLedger (.fraction (asFraction VacuumLocalDrive.third)) (.fraction (asFraction VacuumLocalDrive.quarter))).map Ledger.closed=.ok true := rfl
theorem originalInformation : (completeDriveResponseLedger (.fraction (asFraction VacuumLocalDrive.third)) (.fraction (asFraction VacuumLocalDrive.quarter))).map (fun l=>l.information.length)=.ok 6 := rfl
theorem originalTransfers : (completeDriveResponseLedger (.fraction (asFraction VacuumLocalDrive.third)) (.fraction (asFraction VacuumLocalDrive.quarter))).map
 (fun l=>((l.outwardTransfer.numerator,l.outwardTransfer.denominator),(l.restorationTransfer.numerator,l.restorationTransfer.denominator)))=.ok ((1,12),(1,12)) := rfl
end SFT.Physics.VacuumCompleteLedger
