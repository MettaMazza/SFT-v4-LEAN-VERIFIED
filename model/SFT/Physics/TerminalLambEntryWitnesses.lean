import SFT.Physics.TerminalLamb
namespace SFT.Physics.TerminalLambEntryWitnesses
open TerminalLamb LeptonIntervals VacuumLedgerProofs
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

def heavySupportCheck : Bool :=
 match depthThreeHeavyComplement,predecessorUpSupport with
 | .ok h,.ok s => (@decide (h=53) (Int.decEq h 53)) && s==64
 | .error _,.error _ => false
 | .error _,.ok _ => false
 | .ok _,.error _ => false
def bridgeCheck : Bool :=
 match AlphaCovers.binaryCount with
 | .error _ => false
 | .ok b => match depthThreeHeavyComplement with
   | .error _ => false
   | .ok h => match FoldFirstReturn.generatorPeriod with
     | .error _ => false
     | .ok c => @decide (Int.ofNat b*h+Int.ofNat c=109) (Int.decEq _ 109)
def carrierCheck : Bool := (normalize 1 (10^7) (by decide)).blt terminalLambExpected && terminalLambExpected.blt (normalize 1 (10^6) (by decide))
def witnesses : List Witness := [⟨"heavy-support","Depth three and predecessor-up support force 53 and 64.",heavySupportCheck⟩,⟨"bridge","Binary heavy support plus generator closes at 109.",bridgeCheck⟩,⟨"positive-terminal-carrier","The terminal Lamb/Rydberg ratio is one exact positive part.",carrierCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.TerminalLambEntryWitnesses
