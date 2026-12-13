import SFT.Applications.Discovery.ElectromagnetismCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.ElectromagnetismCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text

def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value

def main : IO Unit := do
 for (name,result) in [("EM2/test_magnetism",testMagnetism),("EM5/test_maxwell3d",testMaxwell3d),("EM4/test_vector_maxwell",testVectorMaxwell),("EM3/test_em_waves",testEmWaves),("EM1/test_coulomb",testCoulomb)] do require name (← lift result)
 require "EM6/test_lorentz" testLorentz
 require "source planar fronts5,13,25" (decide ((← [1,2,3].mapM (fun t => lift (emWaveIsotropicFront 11 t)))=[5,13,25]))
 require "source spatial fronts7,25,63" (decide ((← [1,2,3].mapM (fun t => lift (emWaveIsotropicFront3d 9 t)))=[7,25,63]))
 require "zero-tick planar source is one centre" (decide ((← lift (emWaveIsotropicFront 11 0))=1))
 require "zero-tick spatial source is one centre" (decide ((← lift (emWaveIsotropicFront3d 9 0))=1))
 require "single-site periodic front remains one" (decide ((← lift (emWaveIsotropicFront 1 3))=1 ∧ (← lift (emWaveIsotropicFront3d 1 3))=1))
 require "empty zero-tick lattice remains empty" ((← lift (causalReached 0 0)).isEmpty && (← lift (causalReached3d 0 0)).isEmpty)
 require "empty positive-tick lattice preserves index error" (match causalReached 0 1 with | .error _ => true | .ok _ => false)
 require "empty positive-tick cube preserves index error" (match causalReached3d 0 1 with | .error _ => true | .ok _ => false)
 require "light-speed beta retains strict removal guard" (match magneticReductionFactor one with | .error _ => true | .ok _ => false)
 require "zero radius preserves original division error" (match forceMagnitude (fraction 0 1) one one with | .error _ => true | .ok _ => false)
 require "zero wave tick preserves division error" (match emWaveSpeed one (fraction 0 1) with | .error _ => true | .ok _ => false)
 require "force sense uses original equality rule for labels" (SFT.Host.Text.equal (forceSense "a" "a") "repel" && SFT.Host.Text.equal (forceSense "a" "b") "attract")
 require "absence of beta retains only electric magnitude" (samePresence (lorentzForce (fraction 2 1) (fraction 3 1) (fraction 4 1) none) (some (fraction 6 1)))
 require "presence of beta adds original magnetic magnitude" (samePresence (lorentzForce (fraction 2 1) (fraction 3 1) (fraction 4 1) (some half)) (some (fraction 10 1)))
 require "empty coupled wave retains source conservation result" (coupledStepReproducesWave [])
 let planar ← [0,1,2,3].mapM (fun t => lift (emWaveIsotropicFront 11 t))
 let spatial ← [0,1,2,3].mapM (fun t => lift (emWaveIsotropicFront3d 9 t))
 IO.FS.writeFile "work/em_fronts1610.tsv" (intercalate "\n" ((planar.zip spatial).map (fun (a,b) => intercalate "\t" [SFT.Applications.Discovery.Reports.n a,SFT.Applications.Discovery.Reports.n b])))
