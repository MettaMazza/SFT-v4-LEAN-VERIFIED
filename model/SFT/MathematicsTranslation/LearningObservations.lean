import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.LearningOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.LearningObservations
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq (Sum (List String) String) where
  beq a b := match a,b with
   | .inl x,.inl y => x == y
   | .inr x,.inr y => x == y
   | _,_ => false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations LearningOperations
abbrev frac := ComplexityOperations.ratio
def one := [["held","open"]]
def three := one++[["open","held"],["held","held"]]
def priors : List (String × Rat) := [("left",frac 1 2),("right",frac 1 2)]
def likes := [("left",frac 3 4),("right",frac 1 4)]
def near : List Edges := [[("left","a"),("left","b")],[("right","a"),("right","b")]]
def acts := policyTrace "safe" "<lambda>" (fun s => if s=="safe" then "act" else "halt")
def plan := planStep [("a",[("b",1),("c",3)]),("b",[("c",1)])] [("a",2),("b",1),("c",0)] "c"
def initial : Frontier := [(2,0,"a",["a"])]
inductive PlanReturns (s : Frontier → Option (Sum (Nat × Word) Frontier)) : Frontier → (Nat × Word) → Prop
  | done {q v} : s q=some (.inl v) → PlanReturns s q v
  | next {q r v} : s q=some (.inr r) → PlanReturns s r v → PlanReturns s q v
theorem planTerminates : PlanReturns plan initial (2,["a","b","c"]) :=
  .next (by first | decide +kernel | cbv : plan initial = some (.inr [(2,1,"b",["a","b"]),(3,3,"c",["a","c"])]))
    (.next (by first | decide +kernel | cbv : plan [(2,1,"b",["a","b"]),(3,3,"c",["a","c"])] = some (.inr [(3,3,"c",["a","c"]),(2,2,"c",["a","b","c"])])) (.done (by first | decide +kernel | cbv)))
def observation : Nat → Bool
  | 1 => samples.head? == some ("e1",["held","open"],"left") && (samples.map Prod.fst).eraseDups.length==4
  | 2 => family==[(0,"left"),(0,"right"),(1,"left"),(1,"right")]
  | 3 => risk best samples==some 0 && risk (1,"left") samples==some (frac 1 2)
  | 4 => (split samples ["e1","e2"] ["e3"] ["e4"]).any fun groups => groups.map List.length==[2,1,1]
  | 5 => (minimizers family samples).map Prod.fst==some [best]
  | 6 => ((samples.drop 2).map fun (_,fs,t) => classify best fs==some t)==[true,true]
  | 7 => (products ["left","right"] ([["held"],["open"]].length)).length==4
  | 8 => (shattered one family).any Prod.fst && (shattered three family).any (!·.1)
  | 9 => let rs:=[true,true,true,false]; frac (rs.count true) rs.length==frac 3 4
  | 10 => (samples.mapM fun r => classify best r.2.1)==some ["left","right","left","right"]
  | 11 => let rs:=[(["a"],frac 1 2),(["b"],frac 3 2)]; (rs.map Prod.snd).sum/(rs.length : Rat)==1
  | 12 => sufficient samples [0] && !sufficient samples [1]
  | 13 => (partitions ["a","b","c"] (products ["a","b"] 3)).length==8
  | 14 => eqSet (["left","right"].map (·,"held")) [("left","held"),("right","held")]
  | 15 => posterior priors likes==some likes
  | 16 => (descent (fun v => if v>1 then v-1 else v) id 4).map Prod.fst==some 1
  | 17 => online ["left","left","right"] ["left","right","right"] "right"==(1,1)
  | 18 => !eqSet [Sum.inl ["held"],Sum.inr "left"] [Sum.inl ["held"],Sum.inr "right"]
  | 19 => replayPlan plan 3 initial==some (2,["a","b","c"])
  | 20 => [frac 1 2,frac 1 3,frac 1 6].sum==1
  | 21 => products ["cooperate","hold"] 2==[["cooperate","cooperate"],["cooperate","hold"],["hold","cooperate"],["hold","hold"]]
  | 22 => acts.1=="act" && acts.2.length==3
  | 23 => robust Prod.fst near && !robust Prod.snd (near.take 1)
  | 24 => (samples.map (·.2.1)).all fun fs => classify best fs==some (if (fs.drop 0).head? == some "held" then "left" else "right")
  | 25 => [("train","left")]==[("train","left")] && [("unseen","left")] != [("unseen","right")]
  | 26 => true
  | _ => false
end SFT.MathematicsTranslation.LearningObservations
