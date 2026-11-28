import SFT.Applications.Discovery.PhysicsRootCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.PhysicsRootCallbacks
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.Display
open SFT.Applications.Discovery.Reports
open SFT.Host.Text

def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value

def main : IO Unit := do
 require "PH1 original182 recurrence pairs" (testFundamentalPeriod)
 require "PH1b original11by11wave grid twelve ticks" (← lift (testBeatWave))
 let thermo := testThermo
 require "PH2 original thermodynamics rows" thermo.2
 let sync ← lift (testSync)
 require "PH3 original synchronization rows" sync.2
 let quant ← lift (testQuantisation)
 require "PH4 original quantisation rows" quant.2
 require "PH4b original eight spectral levels" (testSpectrumForm)
 require "PH4c original four unit scales and six ratios" (← lift (testScaleStructure))
 require "recurrence source domain contains182pairs" (decide (defaultPeriodPairs.length=182))
 require "equal wave rates preserve One" (equal (← lift (beatFrequency (fraction 1 3) (fraction 1 3))) one)
 require "empty and single relative traces have no advance" ((← lift (relativeAdvance [])).isNone && (← lift (relativeAdvance [one])).isNone)
 require "varying relative trace has no constant advance" ((← lift (relativeAdvance [fraction 1 4,fraction 1 2,fraction 7 8])).isNone)
 require "wave initial phase overrides are preserved" (FoundationCallbacks.sameList (← lift (waveRun (fraction 1 5) (fraction 1 7) 0 (some one) (some one))) [])
 require "empty spectral count avoids evaluating missing units" (← lift (testScaleStructure [] 0))
 require "empty units with positive count raise original index failure" (match testScaleStructure [] 1 with | .error _ => true | .ok _ => false)
 require "zero scale with positive count fails division" (match testScaleStructure [fraction 0 1] 1 with | .error _ => true | .ok _ => false)
 require "zero scale with no levels succeeds without division" (← lift (testScaleStructure [fraction 0 1] 0))
 require "sync threshold guard remains strict" (match syncThreshold 1 with | .error _ => true | .ok _ => false)
 require "thermo source rejects integer below two" (!(testThermo [1]).2)
 require "quantisation source empty gap list remains uniform" (← lift (frameworkUniform 0))
 require "wave too-short source trace makes unequal pairs fail" (!(← lift (testBeatWave 2 1)))
 let thermoRows := thermo.1.map (fun r => intercalate "\t" [number r.m,number r.expansion,number r.branches,if r.matched then "True" else "False"])
 let syncRows := sync.1.map (fun r => intercalate "\t" [number r.m,fractionText r.framework,if r.matched then "True" else "False"])
 let quantRows := quant.1.map (fun r => intercalate "\t" [n r.depth,n r.count,fractionText r.spacing,if r.uniform then "True" else "False"])
 IO.FS.writeFile "work/physics_root_rows1609.tsv" (intercalate "\n" (thermoRows++syncRows++quantRows))
