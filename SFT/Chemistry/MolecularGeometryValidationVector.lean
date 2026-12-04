import SFT.Chemistry.SourceExtraction
namespace SFT.Chemistry.MolecularGeometryValidationVector
open SFT.Host SFT.Host.Canonical
-- Exact value-free membership from the pinned v2dependency registry.
def members : List String := ["SFT-CHEM-BOND-LENGTH-STRENGTH-001", "SFT-CHEM-COORDINATION-GEOMETRY-HELD-ORIENTATION-004", "SFT-CHEM-COORDINATION-ISOMERISM-EQUIVALENCE-005", "SFT-CHEM-COORDINATION-NUMBER-INCIDENCE-COUNT-002", "SFT-CHEM-DEFECT-NONSTOICHIOMETRY-016", "SFT-CHEM-DIHEDRAL-TORSIONAL-STATE-004", "SFT-CHEM-ELECTRON-NEUTRON-DIFFRACTION-017", "SFT-CHEM-EQUILIBRIUM-BOND-LENGTH-001", "SFT-CHEM-LIGAND-DENTICITY-CHELATION-TOPOLOGY-003", "SFT-CHEM-MOL-GEOMETRY-001", "SFT-CHEM-MOLECULAR-BOND-ANGLE-003", "SFT-CHEM-MULTIMODAL-MOLECULAR-IDENTITY-021", "SFT-CHEM-SOLID-STATE-LOCAL-COORDINATION-015", "SFT-CHEM-XRAY-DIFFRACTION-STRUCTURE-016"]
def registeredCount : Nat := 14
def targetContentPresent : Bool := false
def countCheck : Bool := members.length == registeredCount
def uniqueCheck : Bool := SourceExtraction.unique members
def valueFreeCheck : Bool := !targetContentPresent
theorem originalCountWitness : countCheck=true := rfl
theorem originalUniqueWitness : uniqueCheck=true := rfl
theorem originalValueFreeWitness : valueFreeCheck=true := rfl
theorem completeMembershipCount : members.length=14 := rfl
-- The original induction step appends the next distinct record, retaining its prefix.
theorem appendedRecordsRetainPrefix {Record : Type} (earlier later : List Record) :
 (earlier++later).take earlier.length=earlier := by
 induction earlier with
 | nil => rfl
 | cons first rest ih => exact congrArg (List.cons first) ih
end SFT.Chemistry.MolecularGeometryValidationVector
