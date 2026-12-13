import SFT.Chemistry.AdverseOutOfBoundValidationVector
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Chemistry.EmpiricalGrandLockValidationVector
-- V3 VALID-011 and VALID-012 have exactly the same full base membership.
def members : List String := AdverseOutOfBoundValidationVector.members
def registeredCount : Nat := AdverseOutOfBoundValidationVector.registeredCount
def targetContentPresent : Bool := AdverseOutOfBoundValidationVector.targetContentPresent
def countCheck : Bool := AdverseOutOfBoundValidationVector.countCheck
def uniqueCheck : Bool := AdverseOutOfBoundValidationVector.uniqueCheck
def valueFreeCheck : Bool := AdverseOutOfBoundValidationVector.valueFreeCheck
theorem originalCountWitness : countCheck=true := AdverseOutOfBoundValidationVector.originalCountWitness
theorem originalUniqueWitness : uniqueCheck=true := AdverseOutOfBoundValidationVector.originalUniqueWitness
theorem originalValueFreeWitness : valueFreeCheck=true := AdverseOutOfBoundValidationVector.originalValueFreeWitness
theorem completeMembershipCount : members.length=263 := AdverseOutOfBoundValidationVector.completeMembershipCount
theorem appendedRecordsRetainPrefix {Record : Type} (earlier later : List Record) :
 (earlier++later).take earlier.length=earlier := AdverseOutOfBoundValidationVector.appendedRecordsRetainPrefix earlier later
end SFT.Chemistry.EmpiricalGrandLockValidationVector
