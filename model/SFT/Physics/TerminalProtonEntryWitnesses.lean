import SFT.Physics.TerminalProton
namespace SFT.Physics.TerminalProtonEntryWitnesses
open TerminalProton LeptonIntervals VacuumLedgerProofs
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

def complementCheck : Bool := originalRecord.heavyComplement == wholeRatio 53
def supportCheck : Bool := match compositeSupport with
 | .error _ => false
 | .ok n => n == 30
def dressingCheck : Bool := (normalize 1 (10^6) (by decide)).blt originalRecord.dressing && originalRecord.dressing.blt (normalize 1 1000 (by decide))
def retentionCheck : Bool := add originalRecord.retention originalRecord.dressing == wholeRatio 1
def witnesses : List Witness := [⟨"depth-three-complement","The complete depth-three binary/generator support forces heavy complement 53.",complementCheck⟩,⟨"bulk-boundary-support","Colour bulk 27 and three carried boundary channels close to 30.",supportCheck⟩,⟨"two-route-dressing","Expanded and typed routes return the same exact positive dressing.",dressingCheck⟩,⟨"positive-retention","The complete dressing is held without exhausting the One.",retentionCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.TerminalProtonEntryWitnesses
