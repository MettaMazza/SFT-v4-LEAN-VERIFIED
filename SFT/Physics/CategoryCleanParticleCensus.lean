import SFT.Physics.SectorInventory
namespace SFT.Physics.CategoryCleanParticleCensus

def primeSectors : List Nat := [2,3,5,7]
def newSectors : List Nat := [5,7]
def knownFermionKinds : List String := ["electron","muon","tau","electron-neutrino","muon-neutrino","tau-neutrino","up","charm","top","down","strange","bottom"]
structure Census where
 sectorCarriers : List (Nat × Nat)
 gaugeCarriers : Nat
 predictedNewGaugeCarriers : Nat
 nonsectorBosons : List String
 knownFermionKinds : List String
 knownFermionKindCount : Nat
 smithionKindCount : Nat
 categoryCleanTotal : Nat

def categoryCleanParticleCensus : Census :=
 let carriers := primeSectors.map (fun p => (p,p*p-1))
 let gauge := (carriers.map Prod.snd).sum
 let bosons := ["photon","graviton","Higgs"]
 let smithions := 2*3*newSectors.length
 ⟨carriers,gauge,24+48,bosons,knownFermionKinds,knownFermionKinds.length,
  smithions,gauge+bosons.length+knownFermionKinds.length+smithions⟩

theorem originalLadder : PrimeSectorLadder.primeSectorLadder = .ok primeSectors :=
 PrimeSectorLadder.completeLadder
theorem completeCarrierCounts : categoryCleanParticleCensus.sectorCarriers = [(2,3),(3,8),(5,24),(7,48)] := rfl
theorem exactGaugeTotal : categoryCleanParticleCensus.gaugeCarriers = 83 := rfl
theorem exactPredictedCarriers : categoryCleanParticleCensus.predictedNewGaugeCarriers = 72 := rfl
theorem exactBosons : categoryCleanParticleCensus.nonsectorBosons = ["photon","graviton","Higgs"] := rfl
theorem exactKnownKinds : categoryCleanParticleCensus.knownFermionKindCount = 12 := rfl
theorem distinctKnownKinds : knownFermionKinds.eraseDups.length = 12 := rfl
theorem exactSmithions : categoryCleanParticleCensus.smithionKindCount = 12 := rfl
theorem exactTotal : categoryCleanParticleCensus.categoryCleanTotal = 110 := rfl
theorem inventoryGaugeCorrespondence : SectorInventory.gaugeCarrierTotal = .ok categoryCleanParticleCensus.gaugeCarriers := SectorInventory.exactGaugeTotal
theorem inventoryNewCorrespondence : SectorInventory.undiscoveredGaugeCarrierCount = .ok categoryCleanParticleCensus.predictedNewGaugeCarriers := SectorInventory.exactNewCarriers
theorem inventorySmithionCorrespondence : SectorInventory.smithionKindCount = categoryCleanParticleCensus.smithionKindCount := rfl

def categoryTotal (gauge bosons fermions smithions : Nat) : Nat := gauge+bosons+fermions+smithions
theorem censusAssembly : categoryCleanParticleCensus.categoryCleanTotal = categoryTotal categoryCleanParticleCensus.gaugeCarriers categoryCleanParticleCensus.nonsectorBosons.length categoryCleanParticleCensus.knownFermionKindCount categoryCleanParticleCensus.smithionKindCount := rfl
theorem appendMember (gauge bosons fermions smithions : Nat) : categoryTotal gauge bosons fermions (smithions+1) = categoryTotal gauge bosons fermions smithions+1 := rfl
end SFT.Physics.CategoryCleanParticleCensus
