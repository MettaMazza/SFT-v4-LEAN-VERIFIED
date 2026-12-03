import SFT.Physics.NoExtraSectorBoundary
namespace SFT.Physics.NoExtraBoundaryEntryWitnesses
structure Witness where
 name : String
 statement : String
 passed : Bool
def ceilingCheck : Bool := NoExtraSectorBoundary.noExtraBoundary.lastAdmittedSector == 7 && NoExtraSectorBoundary.noExtraBoundary.firstExcludedPrime == 11
def falsifiersCheck : Bool := NoExtraSectorBoundary.noExtraBoundary.outsideListFalsifiers.length == 5
def totalCheck : Bool := NoExtraSectorBoundary.noExtraBoundary.census.categoryCleanTotal == 110
def witnesses : List Witness := [⟨"ceiling","Seven is the last admitted sector and eleven the first excluded prime.",ceilingCheck⟩,⟨"falsifiers","Five explicit outside-list falsifier classes are retained.",falsifiersCheck⟩,⟨"total","The boundary retains the complete category-clean total.",totalCheck⟩]
theorem ceilingCheckPassed : ceilingCheck=true := rfl
theorem falsifiersCheckPassed : falsifiersCheck=true := rfl
theorem totalCheckPassed : totalCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.NoExtraBoundaryEntryWitnesses
