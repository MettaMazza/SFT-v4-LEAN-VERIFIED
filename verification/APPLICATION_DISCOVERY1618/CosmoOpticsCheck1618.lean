import SFT.Applications.Discovery.CosmoOpticsCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmoOpticsCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testViii7FateOfUniverseForced" (← lift testViii7FateOfUniverseForced)
 require "testViii6InflationEfoldsTiltForced" (← lift testViii6InflationEfoldsTiltForced)
 require "testViii5StructureFormationInstabilityForced" (← lift testViii5StructureFormationInstabilityForced)
 require "testViii4BaryogenesisMatterExcessForced" (← lift testViii4BaryogenesisMatterExcessForced)
 require "testViii3CmbAcousticPeaksForced" (← lift testViii3CmbAcousticPeaksForced)
 require "testViii2BigBangNucleosynthesisForced" (← lift testViii2BigBangNucleosynthesisForced)
 require "testViii1ThermalHistoryTemperatureScaleForced" (← lift testViii1ThermalHistoryTemperatureScaleForced)
 require "testVii8AcousticsSoundWaveForced" (← lift testVii8AcousticsSoundWaveForced)
 require "testVii7BlackbodySpectrumForced" (← lift testVii7BlackbodySpectrumForced)
 require "testVii6NonlinearOpticsSelfCouplingForced" (← lift testVii6NonlinearOpticsSelfCouplingForced)
 require "testVii5LaserStimulatedLockForced" (← lift testVii5LaserStimulatedLockForced)
 require "testVii4GeometricWaveOpticsForced" (← lift testVii4GeometricWaveOpticsForced)
 require "testVii3RefractiveIndexPhaseSpeedForced" (← lift testVii3RefractiveIndexPhaseSpeedForced)
 require "testVii2MagnetohydrodynamicsAlfvenForced" (← lift testVii2MagnetohydrodynamicsAlfvenForced)
 require "testVii1PlasmaStateFrequencyDebyeForced" (← lift testVii1PlasmaStateFrequencyDebyeForced)
 require "original efold addition produces61" (equal inflationEFolds (fraction 61 1))
 require "original spectral index193/200" (← lift do return equal (← inflationIndex) (fraction 193 200))
 require "structure-growth sequence" (← lift do return sameList (← structureFormationHistory) [fraction 1 100,fraction 1 50,fraction 1 25,fraction 2 25,fraction 4 25,fraction 8 25])
 require "helium fraction exactly one quarter" (← lift do return equal (← primordialHeliumFraction) (fraction 1 4))
 require "blackbody threshold uses populated branch" (← lift do return equal (← energyPerMode (fraction 5 1)) one)
 require "blackbody above threshold uses squared denominator" (← lift do return equal (← energyPerMode (fraction 6 1)) (fraction 5 36))
 require "thermal scale quarter gives four" (← lift do return equal (← thermalTemperature (fraction 1 4)) (fraction 4 1))
 require "sound restoring over inertia" (← lift do return equal (← soundSpeedSq (fraction 4 1) (fraction 4 1)) one)
 require "Alfven field square retained" (← lift do return equal (← alfvenSpeedSq (fraction 2 1) (fraction 4 1)) one)
 require "Debye source ratio retained" (← lift do return equal (← debyeLength (fraction 4 1) (fraction 2 1)) (fraction 2 1))
 require "matter-density zero scale guard" (match matterDensity (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "vacuum fraction propagates zero scale guard" (match vacuumFraction (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "thermal-temperature zero scale guard" (match thermalTemperature (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "sound zero-density guard" (match soundSpeedSq one (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "energy mode zero-frequency guard" (match energyPerMode (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "phase zero-index guard" (match phaseFraction (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "Alfven zero-density guard" (match alfvenSpeedSq one (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "Debye zero-density guard" (match debyeLength one (fraction 0 1) with | .error _ => true | .ok _ => false)
 let fractions ← [one,fraction 2 1,fraction 8 1].mapM (fun s => lift (vacuumFraction s))
 require "vacuum fractions at original three scales" (sameList fractions [half,fraction 8 9,fraction 512 513])
 IO.FS.writeFile "work/cosmooptics_values1618.tsv" (append (intercalate "\n" [intercalate "\t" ["efolds",fractionText inflationEFolds],intercalate "\t" ["spectral_index",fractionText (← lift inflationIndex)],intercalate "\t" ["structure_growth",intercalate "," ((← lift structureFormationHistory).map fractionText)],intercalate "\t" ["vacuum_fractions",intercalate "," (fractions.map fractionText)]]) "\n")
