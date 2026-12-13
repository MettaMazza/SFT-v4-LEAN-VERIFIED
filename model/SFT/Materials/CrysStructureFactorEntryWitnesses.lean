import SFT.Host.CollectionOperations
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.CrysStructureFactor
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open SFT.Host.CollectionOperations
namespace SFT.Materials.CrysStructureFactorEntryWitnesses
open CrysStructureFactor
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
def witnesses : List Witness := [⟨"composition","Two co-positioned scatterers of weights two and three compose to intensity twenty-five.",test (structureFactor [(2,1),(3,1)] 4) (fun x => x.2.2.intensity == some 25)⟩,⟨"permutation","Finite composition is invariant to scatterer enumeration order.",test (structureFactor [(2,1),(3,2),(1,4)] 3) (fun x => test (structureFactor [(1,4),(2,1),(3,2)] 3) (fun y => x.2.2.axes == y.2.2.axes))⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.CrysStructureFactorEntryWitnesses

#print axioms SFT.Materials.CrysStructureFactorEntryWitnesses.allWitnessesPass
