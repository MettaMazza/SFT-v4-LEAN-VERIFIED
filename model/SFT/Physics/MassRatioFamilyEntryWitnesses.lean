import SFT.Physics.MassRatioFamily
namespace SFT.Physics.MassRatioFamilyEntryWitnesses
open MassRatioFamily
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

def prefixCheck : Bool := match ([1,2,3].mapM fun d => do let r ← massRatioFamily (.integer (.ofNat d)); pure r.heavyOverLight) with
 | .error _ => false
 | .ok ratios => decide (ratios=[VacuumLedgerProofs.wholeRatio 5,VacuumLedgerProofs.wholeRatio 17,VacuumLedgerProofs.wholeRatio 53])
def witnesses : List Witness := [⟨"prefix","The exact first three ratios are five, seventeen and fifty-three.",prefixCheck⟩]
theorem prefixCheckPassed : prefixCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.MassRatioFamilyEntryWitnesses
