import SFT.MathematicsTranslation.LinearIndependent
namespace SFT.MathematicsTranslation.LinearRemainingIndependent
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource
open LinearIndependent

def witness : Nat → Bool
 | 7 => ((1+2,2) : Nat × Nat) == (3,2)
 | 8 =>
   let pairs := ([1,2] : List Nat).zip [3,1]
   (pairs.map fun (x,y) => x*y).sum == 5 &&
     (pairs.map fun (x,y) => (max x y - min x y)^2).sum == 5
 | 9 =>
   let m := [[2,1],[1,2]]
   mv m [1,1] == [3,3] &&
     (((mv m [1,0]).zip [0,1]).map fun (x,y) => x+y) ==
     (((mv m [0,1]).zip [1,0]).map fun (x,y) => x+y)
 | 10 =>
   let a : Rat := 8/5
   let b : Rat := 13/8
   decide (a^2 < a+1 ∧ b^2 > b+1)
 | 11 => (([1,2] : List Nat).map fun x => ([3,4,5] : List Nat).map fun y => x*y) == [[3,4,5],[6,8,10]]
 | 12 =>
   let t : List (List (List Nat)) := [[[3,3],[4,4]],[[5,5],[6,6]]]
   ((List.range 2).map fun i => (List.range 2).map fun j => t[i]![j]!.sum) == [[6,8],[10,12]]
 | 13 =>
   let xs := [1,2]
   (xs.flatMap fun x => xs.map fun y => (x,y)).length == 4 &&
     ([(1,1),(2,2)] : List (Nat × Nat)) != [(1,2),(2,1)]
 | 14 =>
   let p := [[1,0],[0,0]]
   let q := [[0,0],[0,1]]
   (matmul p p).toOption == some p && (matmul q q).toOption == some q &&
     ((List.range 2).map fun i => (List.range 2).map fun j => 2*p[i]![j]!+q[i]![j]!) == [[2,0],[0,1]]
 | i => LinearIndependent.witness i

def reconstruct (cid : String) (sealedDoc : Value) : Except String (Value × Nat) := do
 let some i := ((cid.splitOn "-").getLast?.getD "").toNat? | throw "invalid claim suffix"
 let some relation := relations[if i == 0 then relations.length-1 else i-1]? | throw "relation index out of range"
 let (ids,survivor) := surface relation
 let received ← (← rows (← field sealedDoc "census") "candidates").mapM fun r => str r "candidate_id"
 let mut decisions : List (String × Bool) := []
 for r in ← rows sealedDoc "decisions" do
  decisions := put decisions (← str r "candidate_id") (truthy (← field r "survives"))
 let expected := ids.foldl (fun ds k => put ds k (k == survivor)) []
 let unique := (expected.filter Prod.snd).length
 let equal := decisions.length == expected.length && expected.all fun p => decisions.contains p
 let cs ← rows sealedDoc "controls"
 let mut good := true
 for c in cs do
  if good then good := truthy (← field c "passed")
 let scope ← str (← field sealedDoc "closure") "scope"
 let w := LinearRemainingIndependent.witness i
 let passed := received == ids && received.length == received.eraseDups.length && received.length == 256 &&
   equal && unique == 1 && cs.length == 4 && good && scope == "depth_independent" && w
 let cert := Value.object [("candidate_count",.integer (.ofNat 256)),
   ("unique_survivor_count",.integer (.ofNat 1)),("complete_linear_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.LinearRemainingIndependent
