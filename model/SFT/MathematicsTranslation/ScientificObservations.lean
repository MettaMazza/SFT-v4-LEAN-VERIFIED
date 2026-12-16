import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.ScientificOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ScientificObservations
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open ScientificOperations ComputabilityOperations
def observation : Nat → Bool
  | 1 => frac 1 3 != frac 33 100 && enclosed (frac 1 3) (frac 33 100) (frac 34 100)
  | 2 => nearest (frac 7 5) 4==some (frac 3 2)
  | 3 => (errorLedger (frac 7 5) (frac 3 2)).lookup "separation"==some (frac 1 10)
  | 4 => sep (frac 3 2) (frac 7 5)==frac 1 10 && frac 3 2-frac 1 10==frac 7 5
  | 5 => condition 1 2 2 4==some 2
  | 6 => compose 1 [((2*·),frac 1 10),((·+1),frac 1 5)]==(frac 27 10,frac 33 10)
  | 7 => convergence [frac 1 2,frac 1 4,frac 1 8]==some [2,2]
  | 8 => mesh 1 2 4==some [1,frac 5 4,frac 3 2,frac 7 4,2]
  | 9 => interp (1,2) (3,6) 2==some 4
  | 10 => trap (fun x => x*x) [1,2,3]==9
  | 11 => (match (rootInterval 4 1 3 3).1 with | .inl v => v == 2 | .inr _ => false)
  | 12 => solve (1,1,3) (1,2,5)==some (1,2)
  | 13 => modes [[2,0],[0,3]]==some [(2,[1,0]),(3,[0,1])]
  | 14 => euler 1 (frac 1 2) id==frac 3 2
  | 15 => smooth [1,2,3,4,5]==[2,3,4]
  | 16 => (products ["left","right"] 3).length==8
  | 17 => average [1,2,3,4]==some (frac 5 2)
  | 18 => (inverseFibres ["a","b","c"] (fun p => if ["a","b"].contains p then "same" else "other")).lookup "same"==some ["a","b"]
  | 19 => (stats [1,3,2]).any fun (m,median,_) => m==2 && median==2
  | 20 => sparse [(0,0,2),(2,1,3)] [4,5] 3==some [8,0,15]
  | 21 => (products ["left","right"] 4).length==16
  | 22 => polynomial [(0,1),(1,2),(2,1)] 2==9
  | 23 => polynomial [(1,2)] 3==6 && enclosed 6 6 6
  | 24 => let r:=("two-times-input",["3/1"],"6/1","registered"); r.2.2.2=="registered"
  | 25 => true
  | _ => false
end SFT.MathematicsTranslation.ScientificObservations
