import SFT.Physics.CategoryCleanParticleCensus
namespace SFT.Physics.NoExtraSectorBoundary
open CategoryCleanParticleCensus
structure Boundary where
 census : Census
 lastAdmittedSector : Nat
 firstExcludedPrime : Nat
 outsideListFalsifiers : List String

def outsideListFalsifiers : List String := [
 "confirmed-fundamental-axion",
 "confirmed-fourth-or-sterile-fundamental-neutrino-kind",
 "confirmed-fundamental-supersymmetric-partner",
 "confirmed-confining-prime-sector-beyond-seven",
 "confirmed-fundamental-kind-outside-category-clean-total"]
def noExtraBoundary : Boundary :=
 ⟨categoryCleanParticleCensus,newSectors.getLast!,11,outsideListFalsifiers⟩
theorem censusRetained : noExtraBoundary.census = categoryCleanParticleCensus := rfl
theorem lastAdmitted : noExtraBoundary.lastAdmittedSector = 7 := rfl
theorem firstExcluded : noExtraBoundary.firstExcludedPrime = 11 := rfl
theorem fiveFalsifiers : noExtraBoundary.outsideListFalsifiers.length = 5 := rfl
theorem exactTotal : noExtraBoundary.census.categoryCleanTotal = 110 := rfl
theorem generatedCeiling : PrimeSectorLadder.primeSectorLadder = .ok [2,3,5,noExtraBoundary.lastAdmittedSector] := PrimeSectorLadder.completeLadder
theorem excludedPrimeProof : PrimeSectorLadder.primeNat noExtraBoundary.firstExcludedPrime = true ∧ PrimeSectorLadder.mediatorCount (.integer (.ofNat noExtraBoundary.firstExcludedPrime)) = .error "mediator count requires a generated prime sector" := PrimeSectorLadder.nextPrimeExcluded
theorem noIntermediatePrime : ([8,9,10] : List Nat).map PrimeSectorLadder.primeNat = [false,false,false] := rfl
end SFT.Physics.NoExtraSectorBoundary
