import SFT.Applications.Discovery.LifeAstroCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.LifeAstroCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testXi3PredictionForwardModelForced" (← lift testXi3PredictionForwardModelForced)
 require "testXi2AttentionSelectionCapacityForced" (← lift testXi2AttentionSelectionCapacityForced)
 require "testXi1MemoryPersistingOrbitForced" (← lift testXi1MemoryPersistingOrbitForced)
 require "testX8NetworksScalingLawsForced" (← lift testX8NetworksScalingLawsForced)
 require "testX7EvolutionForcedDescentForced" (← lift testX7EvolutionForcedDescentForced)
 require "testX6OriginOfLifeThresholdForced" (← lift testX6OriginOfLifeThresholdForced)
 require "testX5HomochiralitySymmetryBreakForced" (← lift testX5HomochiralitySymmetryBreakForced)
 require "testX4GeneticCodeCombinatoricsForced" testX4GeneticCodeCombinatoricsForced
 require "testX3SelfReplicationClassicalPatternForced" (← lift testX3SelfReplicationClassicalPatternForced)
 require "testX2SelfOrganizationDissipativeForced" (← lift testX2SelfOrganizationDissipativeForced)
 require "testX1ArrowOrderToComplexityForced" (← lift testX1ArrowOrderToComplexityForced)
 require "testIx8PlanetaryResonanceTidalForced" (← lift testIx8PlanetaryResonanceTidalForced)
 require "testIx7GalacticRotationDarkForced" (← lift testIx7GalacticRotationDarkForced)
 require "testIx6GravitationalWavesChirpForced" (← lift testIx6GravitationalWavesChirpForced)
 require "testIx5BlackHolesHawkingInformationForced" (← lift testIx5BlackHolesHawkingInformationForced)
 require "testIx4SupernovaeHeavyElementsForced" (← lift testIx4SupernovaeHeavyElementsForced)
 require "testIx3DegenerateEndpointsLimitsForced" (← lift testIx3DegenerateEndpointsLimitsForced)
 require "testIx2StellarNucleosynthesisIronForced" (← lift testIx2StellarNucleosynthesisIronForced)
 require "testIx1StellarStructureMainSequenceForced" (← lift testIx1StellarStructureMainSequenceForced)
 require "prediction trajectory retains four transitions" (← lift do return sameList (← predictionTrajectory) [fraction 2 5,fraction 4 5,fraction 3 5,fraction 1 5,fraction 2 5])
 let (orbit,returned) ← lift memoryOrbit
 require "memory cycle retains three states and return" (returned && sameList orbit [fraction 3 7,fraction 6 7,fraction 5 7])
 require "memory zero-steps does not claim return" (!(memoryOrbitLoop (fraction 3 7) 0 (fraction 3 7) [fraction 3 7]).2)
 require "memory one-step retains next nonreturn state" (sameList (memoryOrbitLoop (fraction 3 7) 1 (fraction 3 7) [fraction 3 7]).1 [fraction 3 7,fraction 6 7])
 require "source replicator history" (← lift do return sameList (← evolutionHistory) [fraction 1 10,fraction 1 7,fraction 1 5,fraction 3 11,fraction 9 25])
 require "source majority amplification" (← lift do return sameList (← homochiralityFractions) [fraction 51 100,fraction 13 25,fraction 27 50,fraction 29 50,fraction 33 50])
 require "genetic word count zero length" (equal (geneticWords 0) one)
 require "genetic word count negative length" (equal (geneticWords (-2)) one)
 require "genetic word count three" (equal (geneticWords 3) (fraction 64 1))
 require "ringdown amplitudes" (← lift do return sameList (← ringdownAmplitudes) [one,half,fraction 1 4,fraction 1 8])
 require "stellar ignition negative index retains One" (equal (ignitionTemp (-3)) one)
 require "halo zero-radius denominator guard" (match haloSpeedSq (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "visible zero-radius denominator guard" (match visibleSpeedSq (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "Hawking zero-mass denominator guard" (match hawkingTemperature (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "lifetime zero-mass denominator guard" (match lifetime (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "allometric two per-mass" (← lift do return equal (← ratio (metabolicRate (ones 2)) (networkMass (ones 2))) half)
 require "allometric three per-mass" (← lift do return equal (← ratio (metabolicRate (ones 3)) (networkMass (ones 3))) (fraction 1 3))
 let histories := [("prediction",← lift predictionTrajectory),("memory",orbit),("evolution",← lift evolutionHistory),("homochirality",← lift homochiralityFractions),("ringdown",← lift ringdownAmplitudes)]
 IO.FS.writeFile "work/lifeastro_histories1618.tsv" (append (intercalate "\n" (histories.map (fun (name,values) => intercalate "\t" [name,intercalate "," (values.map fractionText)]))) "\n")
