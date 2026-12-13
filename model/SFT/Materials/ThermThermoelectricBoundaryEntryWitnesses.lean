import SFT.Host.RationalArithmetic
import SFT.Materials.ThermThermoelectricBoundary
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.ThermThermoelectricBoundaryEntryWitnesses
open ThermThermoelectricBoundary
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
def witnesses : List Witness := [⟨"thermoelectric","Seebeck two squared times temperature three over resistivity two and conductivity three is two.",test (coupled 2 3 2 3) (fun x => x.2.2.2.2.1 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ThermThermoelectricBoundaryEntryWitnesses

#print axioms SFT.Materials.ThermThermoelectricBoundaryEntryWitnesses.allWitnessesPass
