import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.LearningObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.LearningWitnesses
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq (Sum (List String) String) where
  beq a b := match a,b with
   | .inl x,.inl y => x == y
   | .inr x,.inr y => x == y
   | _,_ => false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations LearningOperations LearningObservations
def component : Nat → Bool
  | 1 => (samples.map Prod.fst).eraseDups.length==samples.length && samples.length==4
  | 2 => family==[0,1].flatMap (fun p => ["left","right"].map (p,·))
  | 3 => risk (0,"left") samples==some 0 && risk (1,"left") samples==some (frac 1 2)
  | 4 => let gs:=[["e1","e2"],["e3"],["e4"]]
         (gs.map fun g => (samples.filter fun r => g.contains r.1).length)==[2,1,1] &&
         (AlgorithmOperations.combinations 2 gs).all fun pair => !(pair.drop 0).head!.any (pair.drop 1).head!.contains
  | 5 => let scores:=family.map (fun h => (h,risk h samples)); let vs:=scores.filterMap Prod.snd
         (vs.min?).any fun v => (family.filter (fun h => scores.lookup h==some (some v)))==[(0,"left")]
  | 6 => (samples.drop 2).all fun r => classify (0,"left") r.2.1==some r.2.2
  | 7 => (products ["left","right"] 2).length==4
  | 8 => (realized one family).any (fun x => x.length==2) && (realized three family).any (fun x => x.length<8)
  | 9 => frac ([true,true,true,false].count true) 4 == frac 3 4
  | 10 => (samples.mapM fun r => classify (0,"left") r.2.1)==some ["left","right","left","right"]
  | 11 => (frac 1 2 + frac 3 2)/2==1
  | 12 => let enough:=fun (i : Nat) => samples.all fun a => samples.all fun b => (a.2.1.drop i).head? != (b.2.1.drop i).head? || a.2.2==b.2.2
          enough 0 && !enough 1
  | 13 => (products ["a","b"] 3).length==8
  | 14 => eqSet (["left","right"].map (·,"held")) [("left","held"),("right","held")]
  | 15 => let w:=[("left",frac 1 2*frac 3 4),("right",frac 1 2*frac 1 4)]
          (w.map fun (k,v) => (k,v/(w.map Prod.snd).sum))==likes
  | 16 => let t:=(List.range 4).map (fun i => 4-i); t.getLast? == some 1 && t==[4,3,2,1]
  | 17 => let targets:=["left","right","right"]; let lhs:=((["left","left","right"].zip targets).filter (fun (a,b) => a != b)).length
          lhs==(targets.filter (· != "right")).length && lhs==1
  | 18 => !eqSet [Sum.inl ["held"],Sum.inr "left"] [Sum.inl ["held"],Sum.inr "right"]
  | 19 => let rs:=[(3,["a","c"]),(2,["a","b","c"])]; (FiniteSort.sort rs (fun a b => a.1≤b.1)).head? == some (2,["a","b","c"])
  | 20 => [frac 1 2,frac 1 3,frac 1 6].sum==1
  | 21 => (products ["cooperate","hold"] 2).length==4
  | 22 => [("observe","safe"),("rule","safe-to-act"),("act","act")].getLast? == some ("act","act")
  | 23 => near.all (fun n => (n.map Prod.fst).eraseDups.length==1) && (near.head!.map Prod.snd).eraseDups.length != 1
  | 24 => samples.all fun r => classify (0,"left") r.2.1==some r.2.2
  | 25 => [("train","left")]==[("train","left")] && [("unseen","left")] != [("unseen","right")]
  | _ => false
end SFT.MathematicsTranslation.LearningWitnesses
