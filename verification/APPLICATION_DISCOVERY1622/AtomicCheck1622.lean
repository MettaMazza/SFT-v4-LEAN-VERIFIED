import SFT.Applications.Discovery.AtomicCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.AtomicCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testIii8MolecularSpectraRotationVibrationForced" (← lift testIii8MolecularSpectraRotationVibrationForced)
 require "testIii7MolecularBondSharedOrbitForced" (← lift testIii7MolecularBondSharedOrbitForced)
 require "testIii6ZeemanStarkFieldSplittingForced" (← lift testIii6ZeemanStarkFieldSplittingForced)
 require "testIii5SelectionRulesTransitionRatesForced" (← lift testIii5SelectionRulesTransitionRatesForced)
 require "testIii4ShellStructurePeriodicTableForced" (← lift testIii4ShellStructurePeriodicTableForced)
 require "testIii3LambShiftLiveVacuumForced" (← lift testIii3LambShiftLiveVacuumForced)
 require "testIii2FineHyperfineStructureForced" (← lift testIii2FineHyperfineStructureForced)
 require "testIii1HydrogenSpectrumRydbergForced" (← lift testIii1HydrogenSpectrumRydbergForced)
 require "repulsive binding branch absent" (← lift do return match ← bindingDepth (fraction 2 5) with | none => true | some _ => false)
 require "equal attraction repulsion absent" (← lift do return match ← bindingDepth one with | none => true | some _ => false)
 require "binding at source bond and long separations" (← lift do return samePresence (← bindingDepth (fraction 2 1)) (some (fraction 1 4)) && samePresence (← bindingDepth (fraction 4 1)) (some (fraction 3 16)))
 require "binding zero denominator guard" (match bindingDepth (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "negative sublevel count empty range" (equal (sublevelCount (-2)) one)
 require "zero sublevel count One" (equal (sublevelCount 0) one)
 require "allowed downward transition" (← lift (allowed (fraction 3 1) (fraction 2 1)))
 require "equal transition rejected before guarded subtraction" (!(← lift (allowed one one)))
 require "two-unit downward transition rejected" (!(← lift (allowed (fraction 3 1) one)))
 require "zero shells preserve empty-index error" (match shellCapacity 0 with | .error _ => true | .ok _ => false)
 require "negative shells preserve empty-index error" (match shellCapacity (-2) with | .error _ => true | .ok _ => false)
 require "hydrogen zero index denominator guard" (match depth (fraction 0 1) with | .error _ => true | .ok _ => false)
 let caps ← ([1,2,3,4] : List Int).mapM (fun n => lift (shellCapacity n))
 require "shell capacities2,8,18,32" (sameList caps [fraction 2 1,fraction 8 1,fraction 18 1,fraction 32 1])
 let rotations := ([1,2,3,4] : List Nat).map (fun n => rot (fraction (Int.ofNat n) 1))
 require "rotational levels2,6,12,20" (sameList rotations [fraction 2 1,fraction 6 1,fraction 12 1,fraction 20 1])
 let depths ← ([1,2,3,4,5] : List Nat).mapM (fun n => lift (depth (fraction (Int.ofNat n) 1)))
 require "hydrogen depth ladder" (sameList depths [one,fraction 1 4,fraction 1 9,fraction 1 16,fraction 1 25])
 require "Balmer exact five thirty-sixths" (← lift do return equal (← takePart (← depth (fraction 2 1)) (← depth (fraction 3 1))) (fraction 5 36))
 IO.FS.writeFile "work/atomic_values1622.tsv" (append (intercalate "\n" [intercalate "\t" ["shell_capacities",intercalate "," (caps.map fractionText)],intercalate "\t" ["rotations",intercalate "," (rotations.map fractionText)],intercalate "\t" ["hydrogen_depths",intercalate "," (depths.map fractionText)]]) "\n")
