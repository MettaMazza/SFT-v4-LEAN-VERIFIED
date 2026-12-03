import SFT.Chemistry.SmithiumLifetimeBoundary
namespace SFT.Chemistry.SmithiumLifetimeEntryWitnesses
open SmithiumLifetimeBoundary
structure Witness where
 name : String
 statement : String
 passed : Bool
def closureCheck : Bool := lifetimeIdentifiabilityRecord.doubleClosure == (126,184)
def requirementsCheck : Bool := lifetimeIdentifiabilityRecord.requiredForNumericLifetime == ["positive-transition-width","registered-time-unit"]
def haltCheck : Bool := lifetimeIdentifiabilityRecord.numericLifetime == "unselected-standing-measurement"
def witnesses : List Witness := [⟨"closure-held","The double closure is preserved.",closureCheck⟩,⟨"requirements","Both width and unit are explicitly required.",requirementsCheck⟩,⟨"halt","No false numerical lifetime is emitted.",haltCheck⟩]
theorem closureCheckPassed : closureCheck = true := rfl
theorem requirementsCheckPassed : requirementsCheck = true := rfl
theorem haltCheckPassed : haltCheck = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SmithiumLifetimeEntryWitnesses
