import SFT.Physics.CategoryCleanParticleCensus
namespace SFT.Physics.CategoryCleanCensusEntryWitnesses
structure Witness where
 name : String
 statement : String
 passed : Bool
def sectorCheck : Bool := CategoryCleanParticleCensus.categoryCleanParticleCensus.gaugeCarriers == 83
def fermionCheck : Bool := CategoryCleanParticleCensus.categoryCleanParticleCensus.knownFermionKindCount == 12 && CategoryCleanParticleCensus.knownFermionKinds.eraseDups.length == 12
def smithionCheck : Bool := CategoryCleanParticleCensus.categoryCleanParticleCensus.smithionKindCount == 12
def totalCheck : Bool := CategoryCleanParticleCensus.categoryCleanParticleCensus.categoryCleanTotal == 110
def witnesses : List Witness := [⟨"sector-total","The four sector-carrier counts total 83.",sectorCheck⟩,⟨"known-fermions","The declared known-fermion category has twelve distinct kinds.",fermionCheck⟩,⟨"smithions","The Smithion category has twelve kinds.",smithionCheck⟩,⟨"complete","All disjoint categories total 110.",totalCheck⟩]
theorem sectorCheckPassed : sectorCheck=true := rfl
theorem fermionCheckPassed : fermionCheck=true := rfl
theorem smithionCheckPassed : smithionCheck=true := rfl
theorem totalCheckPassed : totalCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.CategoryCleanCensusEntryWitnesses
