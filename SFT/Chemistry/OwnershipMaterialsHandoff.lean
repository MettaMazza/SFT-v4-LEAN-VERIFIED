import SFT.Chemistry.SourceExtraction
namespace SFT.Chemistry.OwnershipMaterialsHandoff
def paired : List String := ["SFT-CHEM-POLYMER-MATERIALS-HANDOFF-013", "SFT-MAT-MEAS-COMPOSITION-001", "SFT-MAT-MEAS-PROPERTY-001"]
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
end SFT.Chemistry.OwnershipMaterialsHandoff
