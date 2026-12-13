import SFT.Physics.LandauerDemonLedgerWitnesses
namespace SFT.Physics.LandauerValidationWitnesses
open LandauerDemonLedgerWitnesses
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

def witnesses : List Witness := [⟨"one-distinction","The admitted reset closes exactly one predecessor label.",distinctionCheck⟩,⟨"native-throw","The native two-preimage separation is exact half-One.",throwCheck⟩,⟨"closed-ledger","The demon cycle exports the distinction it gains.",ledgerCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.LandauerValidationWitnesses
