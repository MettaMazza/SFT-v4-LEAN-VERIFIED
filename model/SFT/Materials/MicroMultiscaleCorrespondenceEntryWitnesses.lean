import SFT.Host.RationalArithmetic
import SFT.Materials.MicroMultiscaleCorrespondence
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.MicroMultiscaleCorrespondenceEntryWitnesses
open MicroMultiscaleCorrespondence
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
def witnesses : List Witness := [⟨"weighted-bulk","Two sites at response one-half and one site at response one force exact bulk response two-thirds.",test (multiscale [("a",2,1/2),("b",1,1)]) (fun x => x.response == 2/3)⟩,⟨"trace","Every feature identity, site count and exact response remains reconstructible.",test (multiscale [("a",2,1/2),("b",1,1)]) (·.retained)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroMultiscaleCorrespondenceEntryWitnesses

#print axioms SFT.Materials.MicroMultiscaleCorrespondenceEntryWitnesses.allWitnessesPass
