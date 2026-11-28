import SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text

def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value

def main : IO Unit := do
 for (name,result) in [("D9e/test_grav_waves",testGravWaves),("D9g/test_forced_dimension",testForcedDimension),("D9o/test_schwarzschild",testSchwarzschild),("D9p/test_continuum_limit",testContinuumLimit),("D9l/test_nonlinear_gravity",testNonlinearGravity),("D9m/test_pn_convergence",testPnConvergence),("D9n/test_tensor_bianchi",testTensorBianchi),("D9k/test_einstein3d",testEinstein3d),("D9j/test_curved_metric",testCurvedMetric),("D9h/test_point_mass_redshift",testPointMassRedshift)] do require name (← lift result)
 require "D9q/test_quadrupole_power" testQuadrupolePower
 require "D9i/test_quadrupole" testQuadrupole
 require "presence sum preserves absence without introducing zero" ((presentSum [none,none]).isNone && samePresence (presentSum [none,some one,none]) (some one))
 require "equal gap returns structural absence" (gap (some one) (some one)).isNone
 require "empty propagation stays empty" (evolve [] 4).isEmpty
 require "two-dimensional curvature crops original boundary" (decide ((laplacian2d (sourceGrid one)).length=3 ∧ (laplacian2d (sourceGrid one)).all (fun row => row.length=3)))
 let cube ← lift (laplacian3d (sourceCube one))
 require "three-dimensional curvature preserves periodic full shape" (decide (cube.length=5 ∧ cube.all (fun plane => plane.length=5 ∧ plane.all (fun row => row.length=5))))
 require "empty cube preserves source index failure" (match laplacian3d [] with | .error _ => true | .ok _ => false)
 require "Schwarzschild horizon retains strict positive guard" (match schwarzschildA one one with | .error _ => true | .ok _ => false)
 require "spacing zero with flat curvature avoids division as source" ((← lift (secondDifferenceScaled (some one) (some one) (some one) (fraction 0 1))).isNone)
 require "spacing zero with nonflat curvature fails division" (match secondDifferenceScaled (some one) (some one) (some (fraction 2 1)) (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "flat nonlinear correction retains original None multiplication error" (match nonlinearCorrectionShrinks (sourceCube one) with | .error _ => true | .ok _ => false)
 let (_,corrections) ← lift (nonlinearCorrectionShrinks (sourceCube (add one (fraction 1 10))) (fraction 1 3) 4)
 IO.FS.writeFile "work/gravity_corrections1609.txt" (SFT.Host.Text.intercalate "\n" (corrections.map SFT.Applications.Discovery.Display.fractionText))

 for (name,result) in [("D9f/test_orbital_dimension",testOrbitalDimension),("D9d/test_inverse_square",testInverseSquare),("D9c/test_field_equation",testFieldEquation),("D9b/test_static_metric",testStaticMetric),("D9/test_gravity",testGravity)] do require name (← lift result)
 let (lo,hi) ← lift (staticFactor (fraction 9 4) 0)
 require "zero refinement preserves original initial bracket" (equal lo one && equal hi (fraction 13 4))
 require "uncertified zero-magnitude bracket retains source assertion" (match staticFactor (fraction 0 1) with | .error _ => true | .ok _ => false)
 let (lo,hi) ← lift (staticFactor (fraction 1 2))
 require "sub-One magnitude uses reciprocal lower bracket" (le (multiply lo lo) (fraction 1 2) && le (fraction 1 2) (multiply hi hi))
