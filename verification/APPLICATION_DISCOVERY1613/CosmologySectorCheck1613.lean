import SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testB16SingleRulerProvablyFree" (← lift testB16SingleRulerProvablyFree)
 require "testViii12MatterFractionTowerForced" (← lift testViii12MatterFractionTowerForced)
 require "testViii11MatterFractionEvolutionForced" (← lift testViii11MatterFractionEvolutionForced)
 require "testViii10DecelerationParameterForced" (← lift testViii10DecelerationParameterForced)
 require "testViii9AccelerationTransitionForced" (← lift testViii9AccelerationTransitionForced)
 require "testViii8ExpansionHistoryForced" (← lift testViii8ExpansionHistoryForced)
 require "testB7nTwoNewPrimeChargeForces" (← lift testB7nTwoNewPrimeChargeForces)
 require "testB9nFiveForceFlavourRatioForced" (← lift testB9nFiveForceFlavourRatioForced)
 require "testB8nUnifiedForceLawForced" (← lift testB8nUnifiedForceLawForced)
 require "testB6nPrimeSectorLadderBoundedAtSeven" (← lift testB6nPrimeSectorLadderBoundedAtSeven)
 require "testB5nPrimeSectorConfiningLadder" (← lift testB5nPrimeSectorConfiningLadder)
 require "testB4nHalfOneUnifiesAllSectors" (← lift testB4nHalfOneUnifiesAllSectors)
 let (tower,vacuum,matter) ← lift towerPartition
 require "generated tower32" (equal tower (fraction 32 1))
 require "generated vacuum11/16" (equal vacuum (fraction 11 16))
 require "generated matter5/16" (equal matter (fraction 5 16))
 let (leadingVac,leadingMat) ← lift leadingSplit
 require "leading split retained separately" (equal leadingVac (fraction 2 3) && equal leadingMat (fraction 1 3))
 require "leading E2 at factor2 is10/3" (equal (expansionE2 leadingVac leadingMat (fraction 2 1)) (fraction 10 3))
 require "leading Omega at factor3 is27/29" (equal (← lift (omegaMatter leadingVac leadingMat (fraction 3 1))) (fraction 27 29))
 require "twofold has no interior standing mode" ((← lift (standingModes 2)).isEmpty)
 require "tripling enumeration half-One" (sameList (← lift (standingModes 3)) [half])
 require "fivefold enumeration quarter half threequarters" (sameList (← lift (standingModes 5)) [fraction 1 4,half,fraction 3 4])
 require "sevenfold enumerates all five interior modes" (sameList (← lift (standingModes 7)) [fraction 1 6,fraction 1 3,half,fraction 2 3,fraction 5 6])
 require "unit fold retains span guard" (match standingModes 1 with | .error _ => true | .ok _ => false)
 require "strict separation equal inputs retains guard" (match strictSeparation half half with | .error _ => true | .ok _ => false)
 require "elevenfold pairs all close" (← lift (pairsToUnison 11))
 require "first anchor is binary" (equal (← lift (index boundedSectors 0)) (fraction 2 1))
 require "last anchor is seven" (equal (← lift (index boundedSectors 3)) (fraction 7 1))
 let rows ← [2,3,5,7].mapM (fun m => do
  let modes ← lift (standingModes m)
  pure (intercalate "\t" [Reports.n m,intercalate "," (modes.map fractionText)]))
 IO.FS.writeFile "work/sector_modes1613.tsv" (append (intercalate "\n" rows) "\n")
 IO.FS.writeFile "work/cosmology_partition1613.tsv" (append (intercalate "\t" [fractionText tower,fractionText vacuum,fractionText matter,fractionText leadingVac,fractionText leadingMat]) "\n")
