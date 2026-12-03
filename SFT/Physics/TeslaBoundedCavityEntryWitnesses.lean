import SFT.Physics.TeslaBoundedCavity
namespace SFT.Physics.TeslaBoundedCavityEntryWitnesses
open TeslaBoundedCavity
structure Witness where
 name : String
 statement : String
 passed : Bool
def roundCheck : Bool := roundTrip ⟨7,by decide⟩ == 14
def modesCheck : Bool := modePrefix ⟨3,by decide⟩ ⟨4,by decide⟩ == [6,12,18,24]
def successorCheck : Bool := roundTrip ⟨6,by decide⟩+2 == roundTrip ⟨7,by decide⟩
def witnesses : List Witness := [⟨"round-trip","Seven cells force a fourteen-cell least complete round trip.",roundCheck⟩,⟨"mode-prefix","The first four modes are exact positive whole repetitions.",modesCheck⟩,⟨"successor","A path successor adds exactly two traversal cells.",successorCheck⟩]
theorem roundCheckPassed : roundCheck=true := rfl
theorem modesCheckPassed : modesCheck=true := rfl
theorem successorCheckPassed : successorCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.TeslaBoundedCavityEntryWitnesses
