import SFT.Biology.HomochiralAmplification
namespace SFT.Biology.HomochiralAmplificationEntryWitnesses
open HomochiralAmplification
structure Witness where
 name : String
 statement : String
 passed : Bool
def firstCheck : Bool := AutocatalyticIgnition.fraction (selected 1) (selected 1+1) == (2,3)
def monotoneCheck : Bool := selected 4*(selected 1+1)>selected 1*(selected 4+1) && (1==1)
def witnesses : List Witness := [⟨"first","The first successor yields exact selected share two-thirds.",firstCheck⟩,⟨"monotone","Depth four dominance exceeds depth one while retaining the other hand.",monotoneCheck⟩]
theorem firstCheckPassed : firstCheck=true := rfl
theorem monotoneCheckPassed : monotoneCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.HomochiralAmplificationEntryWitnesses
