import SFT.Chemistry.SmithiumLifetimeBoundary
namespace SFT.Chemistry.SmithiumLifetimeEntryWitnesses
open SmithiumLifetimeBoundary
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

def closureCheck : Bool := lifetimeIdentifiabilityRecord.doubleClosure == (126,184)
def requirementsCheck : Bool := lifetimeIdentifiabilityRecord.requiredForNumericLifetime == ["positive-transition-width","registered-time-unit"]
def haltCheck : Bool := lifetimeIdentifiabilityRecord.numericLifetime == "unselected-standing-measurement"
def witnesses : List Witness := [⟨"closure-held","The double closure is preserved.",closureCheck⟩,⟨"requirements","Both width and unit are explicitly required.",requirementsCheck⟩,⟨"halt","No false numerical lifetime is emitted.",haltCheck⟩]
theorem closureCheckPassed : closureCheck = true := rfl
theorem requirementsCheckPassed : requirementsCheck = true := rfl
theorem haltCheckPassed : haltCheck = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SmithiumLifetimeEntryWitnesses
