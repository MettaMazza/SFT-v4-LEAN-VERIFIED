import SFT.Physics.SpacetimeAdmissibility
namespace SFT.Physics.WarpEntryWitnesses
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

def admissibleCheck : Bool := warpAdmissible (.fraction ⟨1,4,by decide,by decide⟩) (.fraction ⟨1,4,by decide,by decide⟩) true
def ledgerCheck : Bool := !warpAdmissible (.fraction ⟨1,4,by decide,by decide⟩) (.fraction ⟨1,4,by decide,by decide⟩) false
def gainCheck : Bool := !warpAdmissible (.fraction ⟨1,4,by decide,by decide⟩) (.fraction ⟨1,2,by decide,by decide⟩) true
def witnesses : List Witness := [⟨"admissible","A closed equal positive redistribution passes.",admissibleCheck⟩,⟨"ledger-rejected","An incomplete return ledger fails.",ledgerCheck⟩,⟨"gain-rejected","An unequal destination fails.",gainCheck⟩]
theorem admissibleCheckPassed : admissibleCheck=true := rfl
theorem ledgerCheckPassed : ledgerCheck=true := rfl
theorem gainCheckPassed : gainCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (admissibleCheck && ledgerCheck && gainCheck && true)=true
 rw [admissibleCheckPassed,ledgerCheckPassed,gainCheckPassed]
 rfl
end SFT.Physics.WarpEntryWitnesses
