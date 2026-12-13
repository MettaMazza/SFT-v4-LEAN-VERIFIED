import SFT.Physics.SpacetimeAdmissibility
namespace SFT.Physics.WormholeEntryWitnesses
open SpacetimeAdmissibility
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

def admissibleCheck : Bool := wormholeAdmissible (.fraction ⟨1,4,by decide,by decide⟩) true true
def remoteCheck : Bool := !wormholeAdmissible (.fraction ⟨1,4,by decide,by decide⟩) false true
def witnesses : List Witness := [⟨"admissible","A completely generated positive link passes the formal boundary.",admissibleCheck⟩,⟨"remote-rejected","An ungenerated remote link fails.",remoteCheck⟩]
theorem admissibleCheckPassed : admissibleCheck=true := rfl
theorem remoteCheckPassed : remoteCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (admissibleCheck && remoteCheck && true)=true
 rw [admissibleCheckPassed,remoteCheckPassed]
 rfl
end SFT.Physics.WormholeEntryWitnesses
