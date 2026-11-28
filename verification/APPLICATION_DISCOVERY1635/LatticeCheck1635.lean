import SFT.Applications.Discovery.LatticePrograms
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.LatticePrograms
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.Display
open SFT.Host.Text
def require (name : String) (ok : Bool) : IO Unit := do
 if ok then line (append "PASS " name) else throw (IO.userError (append "FAIL " name))
def lift {α : Type} (x : Except String α) : IO α := match x with | .error e => throw (IO.userError e) | .ok value => pure value
def main : IO Unit := do
 require "testLattice3d" (← lift testLattice3d)
 require "testLattice2d" (← lift testLattice2d)
 require "testLattice" (← lift testLattice)
 require "testUncertainty" testUncertainty
 require "empty ring retains coupling guard" (match step [] one with | .error _ => true | .ok _ => false)
 require "empty valid ring" (← lift do return (← step [] (fraction 1 3)).isEmpty)
 require "negative run retains input" (← lift do return sameProfile (← run [some one,none] one (-1)) [some one,none])
 require "negative source cap givesNone" (← lift do return (← firstArrival 8 4 5 (fraction 1 3) (some (-1))).isNone)
 require "Python negative destination indexing" (← lift do return (← firstArrival 8 0 (-1) (fraction 1 3)) == some 1)
 require "empty plane source index error" (match causalReached 0 1 with | .error _ => true | .ok _ => false)
 require "empty plane no ticks empty" (← lift do return (← causalReached 0 0).isEmpty)
 require "Hadamard exact2" (hadamard 2 == [[1,1],[1,-1]])
 require "original Cartesian bit order" (binaryVectors 2 == [[0,0],[0,1],[1,0],[1,1]])
 require "single-depth exhaustive supports" ((walshUncertainty 1).1 == [(1,2),(2,1)])
 require "source support inequality failure" (!(satisfiesUncertainty one one 4))
 let supports := (walshUncertainty 4).1
 IO.FS.writeFile "work/walsh_supports1635.txt" (toString supports)
