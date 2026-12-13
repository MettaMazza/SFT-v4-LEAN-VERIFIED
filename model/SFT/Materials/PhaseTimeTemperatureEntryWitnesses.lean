import SFT.Host.CollectionOperations
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.PhaseTimeTemperature
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open SFT.Host.CollectionOperations
namespace SFT.Materials.PhaseTimeTemperatureEntryWitnesses
open PhaseTimeTemperature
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

open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"fractions","Two of eight transformed units at the second record force one-quarter.",test (thermalPath [(1,8,0,8),(2,7,2,8)]) (fun x => ((lookup x.records (1)).bind (·.2.2.2.2)) == some (1/4))⟩,⟨"absence","The display-zero input is converted to labelled structural absence in the native record.",test (thermalPath [(1,8,0,8)]) (fun x => ((lookup x.records (0)).map (·.2.2.1)) == some none)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseTimeTemperatureEntryWitnesses

#print axioms SFT.Materials.PhaseTimeTemperatureEntryWitnesses.allWitnessesPass
