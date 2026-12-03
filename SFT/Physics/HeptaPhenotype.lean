import SFT.Physics.NewSectorPhenotype
namespace SFT.Physics.HeptaPhenotype
open NewSectorPhenotype LeptonIntervals
set_option maxRecDepth 100000
theorem completePairs : pairs .hepta=[(normalize 1 7 (by decide),normalize 6 7 (by decide)),(normalize 2 7 (by decide),normalize 5 7 (by decide)),(normalize 3 7 (by decide),normalize 4 7 (by decide))] := rfl
theorem completeChargeCoverage : ∀ i : Fin 6,
 ((pairs .hepta).flatMap fun (a,b)=>[a,b]).any (fun q=>q==fraction (i.val+1) .hepta)=true := by decide
theorem counts : (sectorPhenotype (.integer 7)).map (fun x=>(x.sector,x.colours,x.mediators,x.confinementPairCount))=.ok (7,7,48,3) := rfl
theorem ratios : (sectorPhenotype (.integer 7)).map (fun x=>((x.shortfall.num,x.shortfall.den),(x.coupling.num,x.coupling.den),(x.betaSlope.num,x.betaSlope.den)))=.ok ((1,7),(6,7),(6,1)) := rfl
theorem mediatorsFromGeneratedLadder : PrimeSectorLadder.mediatorCount (.integer 7)=(phenotype .hepta).map Phenotype.mediators := by
 unfold PrimeSectorLadder.mediatorCount
 rw [PrimeSectorLadder.completeLadder]
 rfl
theorem couplingFromGeneratedLadder : PrimeSectorLadder.sectorCoupling (.integer 7)=(phenotype .hepta).map Phenotype.coupling := by
 unfold PrimeSectorLadder.sectorCoupling
 rw [PrimeSectorLadder.completeLadder]
 rfl
theorem chargeKindsFromInventory : SectorInventory.chargeKindCount (.integer 7)=(phenotype .hepta).map Phenotype.colours := by
 unfold SectorInventory.chargeKindCount
 rw [PrimeSectorLadder.completeLadder]
 rfl
end SFT.Physics.HeptaPhenotype
