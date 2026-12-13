import SFT.Biology.AutocatalyticIgnition
namespace SFT.Biology.AutocatalyticIgnitionEntryWitnesses
open AutocatalyticIgnition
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

def fiveRoleCheck : Bool := supported 5+1==5 && fraction (supported 5) 5 == (4,5)
def belowCheck : Bool := (belowCounts 5).all (fun k => k+1<5)
def witnesses : List Witness := [⟨"five-role","The five-role witness closes from four supported roles plus one seed.",fiveRoleCheck⟩,⟨"below","Every below-boundary five-role control remains incomplete after one supplied role.",belowCheck⟩]
theorem fiveRoleCheckPassed : fiveRoleCheck=true := rfl
theorem belowCheckPassed : belowCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.AutocatalyticIgnitionEntryWitnesses
