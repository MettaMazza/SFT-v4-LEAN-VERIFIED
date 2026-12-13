import SFT.Physics.TeslaBoundedCavity
namespace SFT.Physics.TeslaBoundedCavityEntryWitnesses
open TeslaBoundedCavity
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

def roundCheck : Bool := roundTrip ⟨7,by decide⟩ == 14
def modesCheck : Bool := modePrefix ⟨3,by decide⟩ ⟨4,by decide⟩ == [6,12,18,24]
def successorCheck : Bool := roundTrip ⟨6,by decide⟩+2 == roundTrip ⟨7,by decide⟩
def witnesses : List Witness := [⟨"round-trip","Seven cells force a fourteen-cell least complete round trip.",roundCheck⟩,⟨"mode-prefix","The first four modes are exact positive whole repetitions.",modesCheck⟩,⟨"successor","A path successor adds exactly two traversal cells.",successorCheck⟩]
theorem roundCheckPassed : roundCheck=true := rfl
theorem modesCheckPassed : modesCheck=true := rfl
theorem successorCheckPassed : successorCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.TeslaBoundedCavityEntryWitnesses
