import SFT.Physics.SectorInventory
namespace SFT.Physics.CategoryCleanParticleCensus

def primeSectors : List Nat := [2,3,5,7]
def newSectors : List Nat := [5,7]
def knownFermionKinds : List String := ["electron","muon","tau","electron-neutrino","muon-neutrino","tau-neutrino","up","charm","top","down","strange","bottom"]
set_option genInjectivity false in
structure Census where
 sectorCarriers : List (Nat × Nat)
 gaugeCarriers : Nat
 predictedNewGaugeCarriers : Nat
 nonsectorBosons : List String
 knownFermionKinds : List String
 knownFermionKindCount : Nat
 smithionKindCount : Nat
 categoryCleanTotal : Nat

theorem Census.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Census.mk x0 x1 x2 x3 x4 x5 x6 x7 = Census.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Census.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Census.mk x0 x1 x2 x3 x4 x5 x6 x7 = Census.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Census.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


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
