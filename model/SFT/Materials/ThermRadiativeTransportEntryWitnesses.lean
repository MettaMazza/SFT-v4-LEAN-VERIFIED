import SFT.Host.RationalArithmetic
import SFT.Materials.ThermRadiativeTransport
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.ThermRadiativeTransportEntryWitnesses
open ThermRadiativeTransport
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

open SFT.Materials.ThermLedgerLaws
def witnesses : List Witness := [⟨"radiative","Reflected two, transmitted three and absorbed five close incident ten.",test (radiation 10 2 3 5 "infrared-band" "toward") (fun x => x.2.2.2.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ThermRadiativeTransportEntryWitnesses

#print axioms SFT.Materials.ThermRadiativeTransportEntryWitnesses.allWitnessesPass
