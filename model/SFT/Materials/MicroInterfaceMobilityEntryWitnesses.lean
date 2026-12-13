import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.MicroInterfaceMobility
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
namespace SFT.Materials.MicroInterfaceMobilityEntryWitnesses
open MicroInterfaceMobility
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

open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"exact-mobility","A three-cell forward displacement over two transitions at drive six forces velocity three-halves and mobility one-half.",test (motion [2,4,5] 6) (fun x => x.velocity == some (3/2) && x.mobility == some (1/2))⟩,⟨"orientation","Direction is retained as a held forward label rather than a signed scalar.",test (motion [2,4,5] 6) (fun x => x.orientation == "forward")⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroInterfaceMobilityEntryWitnesses

#print axioms SFT.Materials.MicroInterfaceMobilityEntryWitnesses.allWitnessesPass
