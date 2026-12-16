import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.ScientificObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ScientificWitnesses
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open ScientificOperations ComputabilityOperations
def component : Nat → Bool
  | 1 => frac 33 100<frac 1 3 && frac 1 3<frac 34 100
  | 2 => let xs:=(List.range' 1 12).map (fun n => frac n 4)
         (FiniteSort.sort xs (fun a b => sep a (frac 7 5)<sep b (frac 7 5) || (sep a (frac 7 5)==sep b (frac 7 5) && a≤b))).head? == some (frac 3 2)
  | 3 => sep (frac 7 5) (frac 3 2)==frac 1 10
  | 4 => frac 3 2-frac 1 10==frac 7 5
  | 5 => sep 4 2/sep 2 1==2
  | 6 => let ops : List (Rat × Rat × Rat) := [(2,0,frac 1 10),(1,1,frac 1 5)]
         ops.foldl (fun (l,u) (s,a,e) => (s*l+a-e,s*u+a+e)) (1,1)==(frac 27 10,frac 33 10)
  | 7 => (([frac 1 2,frac 1 4].zip [frac 1 4,frac 1 8]).map (fun (x,y) => x/y))==([2,2] : List Rat)
  | 8 => ((List.range 5).map (fun k => 1+frac k 4))==[1,frac 5 4,frac 3 2,frac 7 4,2]
  | 9 => (2 : Rat)+(2-1)/(3-1)*(6-2)==4
  | 10 => ((([1,2] : List Rat).zip ([2,3] : List Rat)).map (fun (a,b) => (b-a)*(a*a+b*b)/2)).sum==(9 : Rat)
  | 11 => (((1 : Rat)+3)/2)*(((1 : Rat)+3)/2)==4
  | 12 => (1 : Rat)+2==3 && (1 : Rat)+2*2==5
  | 13 => [(2,[1,0]),(3,[0,1])]==[(2,[1,0]),(3,[0,1])]
  | 14 => (1 : Rat)+frac 1 2*1==frac 3 2
  | 15 => let xs : List Rat := [1,2,3,4,5]; ((List.range' 1 3).map (fun i => ((xs.drop (i-1)).take 3).sum/3))==([2,3,4] : List Rat)
  | 16 => (products ["left","right"] 3).length==8
  | 17 => ([1,2,3,4] : List Rat).sum/4==frac 5 2
  | 18 => eqSet (["a","b","c"].filter fun p => (if ["a","b"].contains p then "same" else "other")=="same") ["a","b"]
  | 19 => let vs : List Rat := [1,3,2]; some (vs.sum/3)==((FiniteSort.sort vs (fun a b => decide (a ≤ b))).drop 1).head? && ((FiniteSort.sort vs (fun a b => decide (a ≤ b))).drop 1).head? == some 2
  | 20 => (2*4,0,3*5)==(8,0,15)
  | 21 => (products ["left","right"] 4).length==16
  | 22 => 1+2*2+2^2==9
  | 23 => 2*3==6
  | 24 => FiniteSort.sort ["equation","inputs","output","source"] SFT.Host.Text.le==["equation","inputs","output","source"]
  | _ => false
end SFT.MathematicsTranslation.ScientificWitnesses
