import SFT.Applications.Discovery.HierarchyCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.HierarchyCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "planckHierarchyForced" (← lift planckHierarchyForced)
 require "hierarchiesCollapseToOneConversion" (← lift hierarchiesCollapseToOneConversion)
 require "gravityCouplingForcedInLatticeUnits" (← lift gravityCouplingForcedInLatticeUnits)
 require "protonElectronMassRatio" (← lift protonElectronMassRatio)
 require "scaleAxisForcedUpToOneConversion" (← lift scaleAxisForcedUpToOneConversion)
 require "vacuumEnergyPositiveAndProblemDissolved" (← lift vacuumEnergyPositiveAndProblemDissolved)
 require "spatialFlatnessForced" (← lift spatialFlatnessForced)
 require "cosmicDilutionExponentsForced" (← lift cosmicDilutionExponentsForced)
 require "vacuumEquationOfStateForced" vacuumEquationOfStateForced
 let roots ← lift (requireLeptonRoots 5)
 require "three ordered positive roots" (roots.length = 3 && RelationsCallbacks.increasing roots && roots.all (fun x => less (fraction 0 1) x))
 require "original depth0 guard" (match leptonSqrtMasses 0 with | .error _ => false | .ok none => true | .ok (some _) => false)
 let (p,q) := Magnitude.sqrtRelation (fraction 2 1)
 let v ← lift (Magnitude.create p q one (fraction 2 1))
 let tight ← lift (Magnitude.tighten v 30)
 require "sqrt2 retained bracket" (← lift (Magnitude.certifies p q tight.lo tight.hi))
 require "sqrt2 exact width" (equal (subtract tight.hi tight.lo) (fraction 1 1073741824))
 require "negative refinement empty range" (← lift do let n ← Magnitude.tighten v (-1); return equal n.lo v.lo && equal n.hi v.hi)
 require "uncertified bracket rejected" (match Magnitude.create p q (fraction 2 1) (fraction 3 1) with | .error _ => true | .ok _ => false)
 let (_,above) ← lift (Magnitude.above v one)
 require "magnitude above carries refined state" above
 require "empty polynomial source error" (match Magnitude.peval ⟨none,[]⟩ one with | .error _ => true | .ok _ => false)
 require "negative exponent reciprocal" (← lift do return equal (← Magnitude.power (fraction 2 1) (-3)) (fraction 1 8))
 IO.FS.writeFile "work/lepton_roots1629.tsv" (append (intercalate "\t" (roots.map fractionText)) "\n")
