import SFT.Host.CollectionOperations
import SFT.Host.RationalArithmetic
import SFT.Host.IntegerEquality
import SFT.Materials.CrysTwinDomain
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.RationalArithmetic
open SFT.Host.CollectionOperations
namespace SFT.Materials.CrysTwinDomainEntryWitnesses
open CrysTwinDomain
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

open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"involution","Applying the exact twin operation twice reconstructs every original point.",test (twin [[1,2,3],[2,2,4]]) (fun x => x.involution)⟩,⟨"domain-separation","An asymmetric point and its twin remain distinct while a diagonal point is shared.",test (twin [[1,2,3],[2,2,4]]) (fun x => x.specific == [(1,2,3),(2,1,3)] && x.shared == [(2,2,4)])⟩]
attribute [local instance] SFT.Materials.CrystallographyLaws.pairOrder
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CrysTwinDomainEntryWitnesses

#print axioms SFT.Materials.CrysTwinDomainEntryWitnesses.allWitnessesPass
