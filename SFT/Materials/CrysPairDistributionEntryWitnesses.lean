import SFT.Materials.PairDistanceLaw
import SFT.Materials.CrysPairDistribution
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CrysPairDistributionEntryWitnesses
open CrysPairDistribution PairDistanceLaw
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"pair-multiplicity","Positions one, two and four reconstruct separations one, two and three with exact thirds.",test (pairDistribution [1,2,4]) (· == [(1,1/3),(2,1/3),(3,1/3)])⟩,⟨"translation-invariance","Translation preserves the complete pair distribution.",test (pairDistribution [1,3,6,10]) (fun x => test (pairDistribution [5,7,10,14]) (fun y => x == y))⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CrysPairDistributionEntryWitnesses
