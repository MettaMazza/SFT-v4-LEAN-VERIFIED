import SFT.Biology.AutocatalyticIgnition
namespace SFT.Biology.AutocatalyticIgnitionEntryWitnesses
open AutocatalyticIgnition
structure Witness where
 name : String
 statement : String
 passed : Bool
def fiveRoleCheck : Bool := supported 5+1==5 && fraction (supported 5) 5 == (4,5)
def belowCheck : Bool := (belowCounts 5).all (fun k => k+1<5)
def witnesses : List Witness := [⟨"five-role","The five-role witness closes from four supported roles plus one seed.",fiveRoleCheck⟩,⟨"below","Every below-boundary five-role control remains incomplete after one supplied role.",belowCheck⟩]
theorem fiveRoleCheckPassed : fiveRoleCheck=true := rfl
theorem belowCheckPassed : belowCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.AutocatalyticIgnitionEntryWitnesses
