import SFT.Host.CollectionOperations
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.CrysStackingFaultDiffraction
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open SFT.Host.CollectionOperations
namespace SFT.Materials.CrysStackingFaultDiffractionEntryWitnesses
open CrysStackingFaultDiffraction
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
def witnesses : List Witness := [⟨"ideal-cycle","ABCABC contains no departure from the cyclic successor relation.",test (stacking ["A","B","C","A","B","C"]) (fun x => x.count.isNone)⟩,⟨"fault-consequence","ABCACB contains two exact successor departures and a different diffraction-support ledger.",test (stacking ["A","B","C","A","C","B"]) (fun x => x.count == some 2 && test (stacking ["A","B","C","A","B","C"]) (fun y => x.support != y.support))⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Materials.CrysStackingFaultDiffractionEntryWitnesses

#print axioms SFT.Materials.CrysStackingFaultDiffractionEntryWitnesses.allWitnessesPass
