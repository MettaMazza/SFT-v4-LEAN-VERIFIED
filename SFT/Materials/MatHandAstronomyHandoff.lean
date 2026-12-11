import SFT.Chemistry.SourceExtraction
namespace SFT.Materials.MatHandAstronomyHandoff
open SFT.Chemistry
def paired : List String := ["SFT-MAT-EXT-RADIATION-RESPONSE-007", "SFT-ASTRO-SPECTRUM-001", "SFT-ASTRO-SOURCE-001"]
def baseCount : Nat := 1681
def uniqueOwners : Nat := 1681
def reachable : Nat := 1681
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
end SFT.Materials.MatHandAstronomyHandoff
