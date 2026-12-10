import SFT.Chemistry.SourceExtraction
namespace SFT.Chemistry.OwnershipMedicineHandoff
def paired : List String := ["SFT-CHEM-MEAS-SUBSTANCE-001", "SFT-MED-INTERVENTION-001", "SFT-MED-DOSE-001", "SFT-MED-RESPONSE-001"]
def baseCount : Nat := 1484
def uniqueOwners : Nat := 1484
def reachable : Nat := 1484
def targetPresent : Bool := false
def graphCase : Bool := false
def validRegistry : Bool :=
 !targetPresent && reachable == baseCount && (graphCase || (!paired.isEmpty && SourceExtraction.unique paired))
theorem registryBoundary : validRegistry = true := rfl
theorem distinctPair : SourceExtraction.unique paired = true := rfl
theorem retainedPrefix {α : Type} (before appended : List α) :
 (before ++ appended).take before.length = before := by
 induction before with
 | nil => rfl
 | cons x xs ih => exact congrArg (List.cons x) ih
end SFT.Chemistry.OwnershipMedicineHandoff
