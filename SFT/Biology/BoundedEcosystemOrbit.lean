import SFT.Biology.SomaticGermlineOrbit
namespace SFT.Biology.BoundedEcosystemOrbit
open SFT.Foundation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open SFT.Host SFT.Physics
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def initial : Part := normalizePart 3 5 (by decide) (by decide)
def first : Part := normalizePart 1 5 (by decide) (by decide)
def second : Part := normalizePart 2 5 (by decide) (by decide)
def third : Part := normalizePart 4 5 (by decide) (by decide)
def returnTrace : List Part := [first,second,third,initial]
def completeOrbit : Except String (List Part) := do
 let trace ← FoldFirstReturn.firstReturn initial
 return initial::trace
def value : Except String Canonical.Value := do
 return .array ((← completeOrbit).map SomaticGermlineOrbit.partValue)
def iterate : Nat → Part → Part
 | 0,p => p
 | n+1,p => foldPart (iterate n p)

theorem stepInitial : foldPart initial=first := rfl
theorem stepFirst : foldPart first=second := rfl
theorem stepSecond : foldPart second=third := rfl
theorem stepThird : foldPart third=initial := rfl
theorem nativeFirstReturn : FoldFirstReturn.firstReturn initial=.ok returnTrace := rfl
theorem completeNativeOrbit : completeOrbit=.ok [initial,first,second,third,initial] := rfl
theorem firstReturnDerivation : GeneratorThreeDerivation.FirstReturn initial returnTrace :=
 FoldFirstReturn.nativeFirstReturn initial returnTrace nativeFirstReturn
theorem fourStepReturn : iterate 4 initial=initial := rfl
theorem periodicEveryDepth (n : Nat) : iterate (n+4) initial=iterate n initial := by
 induction n with
 | zero => exact fourStepReturn
 | succ n ih => exact congrArg foldPart ih
theorem positiveBoundedEveryDepth (n : Nat) :
 0<(iterate n initial).numerator ∧ (iterate n initial).numerator≤(iterate n initial).denominator :=
 ⟨(iterate n initial).positive,(iterate n initial).throughOne⟩
theorem fourDistinctRanks : [initial.numerator,first.numerator,second.numerator,third.numerator]=[3,1,2,4] := rfl
theorem noReturnAtOne : iterate 1 initial≠initial := by
 intro h
 have e : (1:Nat)=3 := congrArg Part.numerator h
 exact Nat.noConfusion (Nat.succ.inj e)
theorem noReturnAtTwo : iterate 2 initial≠initial := by
 intro h
 have e : (2:Nat)=3 := congrArg Part.numerator h
 exact Nat.noConfusion (Nat.succ.inj (Nat.succ.inj e))
theorem noReturnAtThree : iterate 3 initial≠initial := by
 intro h
 have e : (4:Nat)=3 := congrArg Part.numerator h
 exact Nat.noConfusion (Nat.succ.inj (Nat.succ.inj (Nat.succ.inj e)))
theorem completeTraceLength : returnTrace.length=4 := rfl
end SFT.Biology.BoundedEcosystemOrbit
