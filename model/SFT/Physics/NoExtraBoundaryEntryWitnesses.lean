import SFT.Physics.NoExtraSectorBoundary
namespace SFT.Physics.NoExtraBoundaryEntryWitnesses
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

def ceilingCheck : Bool := NoExtraSectorBoundary.noExtraBoundary.lastAdmittedSector == 7 && NoExtraSectorBoundary.noExtraBoundary.firstExcludedPrime == 11
def falsifiersCheck : Bool := NoExtraSectorBoundary.noExtraBoundary.outsideListFalsifiers.length == 5
def totalCheck : Bool := NoExtraSectorBoundary.noExtraBoundary.census.categoryCleanTotal == 110
def witnesses : List Witness := [⟨"ceiling","Seven is the last admitted sector and eleven the first excluded prime.",ceilingCheck⟩,⟨"falsifiers","Five explicit outside-list falsifier classes are retained.",falsifiersCheck⟩,⟨"total","The boundary retains the complete category-clean total.",totalCheck⟩]
theorem ceilingCheckPassed : ceilingCheck=true := rfl
theorem falsifiersCheckPassed : falsifiersCheck=true := rfl
theorem totalCheckPassed : totalCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.NoExtraBoundaryEntryWitnesses
