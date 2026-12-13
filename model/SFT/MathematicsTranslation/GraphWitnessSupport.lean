import SFT.MathematicsTranslation.GraphOperations

namespace SFT.MathematicsTranslation.Graph.WitnessSupport
open CombEnumeration

def leftSide : List Nat := [1,2,3]
def rightSide : List Nat := [4,5,6]
def bipartite := leftSide.flatMap fun a => rightSide.map fun b => (a,b)
def matchings := ((List.range 4).flatMap fun n => choose n bipartite).filter fun s =>
  (s.map Prod.fst).eraseDups.length == s.length && s.length == (s.map Prod.snd).eraseDups.length
def covers := ((List.range 7).flatMap fun n => choose n (List.range' 1 6)).filter fun s =>
  bipartite.all fun (a,b) => s.contains a || s.contains b
def optimalMatchings := matchings.filter fun s => s.length == matchingCover.1
def optimalCovers := covers.filter fun s => s.length == matchingCover.2

theorem scalarSource :
    matchingCover = ((matchings.map List.length).max?.getD 0,
      (covers.map List.length).min?.getD 0) := rfl

theorem allMatchingWitnesses :
    optimalMatchings = (permutations 3 rightSide).map (leftSide.zip ·) := by decide +kernel

theorem allCoverWitnesses : optimalCovers = [leftSide,rightSide] := by decide +kernel

def cutTraffic (m : Nat) : Nat × Nat :=
  let side := "s" :: selected ["a","b"] m
  let flow := arcs.zip [2,1,1,1,2]
  let outbound := (flow.filter fun ((a,b,_),_) => side.contains a && !side.contains b).map Prod.snd
  let inbound := (flow.filter fun ((a,b,_),_) => !side.contains a && side.contains b).map Prod.snd
  (outbound.sum,inbound.sum)

theorem directedTraffic :
    (List.range 4).map cutTraffic = [(3,0),(3,0),(4,1),(3,0)] := by decide +kernel

def reliability (m : Nat) := connected [1,2,3] (selected [(1,2),(2,3),(1,3)] m)

theorem retainedMasks :
    (List.range 8).filter reliability = [3,5,6,7] ∧
    (List.range 8).filter (fun m => !(reliability m)) = [0,1,2,4] := by decide +kernel

open scoped SFT.Host.RationalArithmetic in
theorem reliabilityFraction : ((List.range 8).filter reliability).length / (8 : Rat) = 1/2 := by
  rw [retainedMasks.1]
  decide +kernel

end SFT.MathematicsTranslation.Graph.WitnessSupport
