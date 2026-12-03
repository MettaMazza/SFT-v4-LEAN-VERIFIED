import SFT.Physics.VacuumCovariation
namespace SFT.Physics.VacuumCovariationEntryWitnesses
open VacuumCovariation VacuumLocalDrive
structure Witness where
 name : String
 statement : String
 passed : Bool
def changesCheck : Bool := match record third quarter with
 | .error _ => false
 | .ok d => d.vacuumChange.numerator==1 && d.vacuumChange.denominator==12 && d.inertiaChange.numerator==1 && d.inertiaChange.denominator==12
def initialCheck : Bool := match record twoFifths fifth with
 | .error _ => false
 | .ok d => d.initialRatio.numerator==1 && d.initialRatio.denominator==1
def drivenCheck : Bool := match record twoFifths fifth with
 | .error _ => false
 | .ok d => d.drivenRatio.numerator==1 && d.drivenRatio.denominator==1
def witnesses : List Witness := [⟨"historical-probe","One-third to one-quarter changes both carriers by one-twelfth.",changesCheck⟩,⟨"initial-unity","The initial exchange ratio remains the One.",initialCheck⟩,⟨"driven-unity","The driven exchange ratio remains the One.",drivenCheck⟩]
theorem changesPassed : changesCheck=true := rfl
theorem initialPassed : initialCheck=true := rfl
theorem drivenPassed : drivenCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.VacuumCovariationEntryWitnesses
