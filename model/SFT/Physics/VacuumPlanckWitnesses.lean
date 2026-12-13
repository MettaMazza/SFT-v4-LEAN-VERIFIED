import SFT.Physics.VacuumDensity
namespace SFT.Physics.VacuumPlanckWitnesses
open VacuumDensity
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def formalFloor : Bool := match localVacuumEnergyFloor with | .error _ => false | .ok q => q.den == 2^20
def formalRadiative : Bool := radiativeLedgersClose
def formalLambda : Bool := (match normalizedCosmologicalConstant.num with | .ofNat n => n == 33 | .negSucc _ => false) && scaleCovariance
def witnesses : List Witness := [⟨"formal-floor","The local floor is exact and independently closed.",formalFloor⟩,⟨"formal-radiative","The finite complete radiative ledger closes at every generated depth.",formalRadiative⟩,⟨"formal-lambda","The normalized coefficient is exact and scale transport is covariant.",formalLambda⟩]
theorem formalFloorPassed : formalFloor=true := by decide +kernel
theorem formalRadiativePassed : formalRadiative=true := originalRadiativeLedgersClose
theorem formalLambdaPassed : formalLambda=true := by
 unfold formalLambda
 rw [originalScaleCovariance]
 decide +kernel
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (formalFloor && (formalRadiative && (formalLambda && true)))=true
 rw [formalFloorPassed,formalRadiativePassed,formalLambdaPassed]
 rfl
end SFT.Physics.VacuumPlanckWitnesses
