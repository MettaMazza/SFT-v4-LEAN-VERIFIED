import SFT.Applications.Discovery.QuantumFieldCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.QuantumFieldCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testVi7NeutrinoOscillationBeatForced" (← lift testVi7NeutrinoOscillationBeatForced)
 require "testVi6CpViolationForcedPhaseForced" (← lift testVi6CpViolationForcedPhaseForced)
 require "testVi5VacuumPolarizationScreeningForced" (← lift testVi5VacuumPolarizationScreeningForced)
 require "testVi4RenormalizationFiniteFloorForced" (← lift testVi4RenormalizationFiniteFloorForced)
 require "testVi3RunningCouplingsConvergenceForced" (← lift testVi3RunningCouplingsConvergenceForced)
 require "testVi2DecayWidthsBranchingForced" (← lift testVi2DecayWidthsBranchingForced)
 require "effective charge zero distance guard" (match effectiveCharge (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "negative depth retains empty range" (equal (twoToD (-2)) one)
 require "zero depth retains One" (equal (twoToD 0) one)
 require "five doublings give32" (equal (twoToD 5) (fraction 32 1))
 let (terms,k) ← lift flooredLoopTerms
 require "twenty terms and next index21" (decide (terms.length=20) && equal k (fraction 21 1))
 require "first term One and final1/400" (equal (← lift (index terms 0)) one && equal (← lift (index terms 19)) (fraction 1 400))
 require "negative-depth coupling preserves source domain" (← lift do return equal (← coupling (fraction 2 1) (-1)) (fraction 2 3))
 require "guarded take rejects equal source and One" (match coupling (fraction 0 1) 0 with | .error _ => true | .ok _ => false)
 let depths := [1,2,3,4,5]
 let matchesExisting ← depths.allM (fun d => lift do return equal (← coupling (fraction 2 1) (Int.ofNat d)) (← RelationsCallbacks.couplingRunning (fraction 2 1) d) && equal (← gap (Int.ofNat d)) (← RelationsCallbacks.couplingGap d))
 require "coupling and gap agree with retained implementation" matchesExisting
 let gaps ← depths.mapM (fun d => lift (gap (Int.ofNat d)))
 require "exact gaps" (sameList gaps [fraction 1 20,fraction 1 42,fraction 1 110,fraction 1 342,fraction 1 1190])
 IO.FS.writeFile "work/quantumfield_values1619.tsv" (append (intercalate "\n" [intercalate "\t" ["terms",intercalate "," (terms.map fractionText)],intercalate "\t" ["next_index",fractionText k],intercalate "\t" ["gaps",intercalate "," (gaps.map fractionText)]]) "\n")
