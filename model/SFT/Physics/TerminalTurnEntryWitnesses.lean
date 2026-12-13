import SFT.Physics.TerminalTurn
namespace SFT.Physics.TerminalTurnEntryWitnesses
open TerminalTurn LeptonIntervals VacuumLedgerProofs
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

def supportCheck : Bool := match terminalTurnSupport with
 | .error _ => false
 | .ok n => n == 16
def projectionCheck : Bool := match terminalTurnProjection with
 | .error _ => false
 | .ok q => q == normalize 355 113 (by decide)
def witnesses : List Witness := [⟨"terminal-support","Four terminal promotion rungs generate binary support sixteen.",supportCheck⟩,⟨"two-route-turn","The nested exact route reduces to 355/113.",projectionCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.TerminalTurnEntryWitnesses
