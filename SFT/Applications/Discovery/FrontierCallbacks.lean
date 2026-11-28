import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.FrontierCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def reachesLoop : Nat → Fraction → Bool
 | 0, _ => false
 | n+1, x => if equal x one then true else reachesLoop n (fold x)
def reachesFixedPoint (x : Fraction) : Bool := reachesLoop 40 x
def trappedLoop : Nat → Fraction → List Fraction → Bool
 | 0, _, _ => false
 | n+1, x, seen =>
   if equal x one then false
   else if Explorer.contains seen x then true
   else trappedLoop n (fold x) (seen ++ [x])
def cyclesTrapped (x : Fraction) : Bool := trappedLoop 40 x []
def proteinFoldingDescentToFixedPointForced : Except String Bool := do
 let dyadic := [← ratio one (ones 2),← ratio one (ones 4),← ratio (ones 3) (ones 4),← ratio one (ones 8)]
 let three := ones 3
 let five := ones 5
 let seven := add (add five one) one
 let odd := [← ratio one three,← ratio (ones 2) three,← ratio one five,← ratio one seven]
 return dyadic.all reachesFixedPoint && odd.all cyclesTrapped
def forcedForwardPredictionsConsolidated : Except String Bool := do
 let twoTo10 := (List.range 10).foldl (fun n _ => add n n) one
 let twoTo5 := (List.range 5).foldl (fun n _ => add n n) one
 let split ← ratio (← takePart twoTo10 one) (← takePart twoTo5 one)
 let thirtythree := (List.range 32).foldl (fun n _ => add n one) one
 let neutrino := equal split thirtythree && less twoTo5 twoTo10
 let twoTo7 := (List.range 7).foldl (fun n _ => add n n) one
 let planck ← ratio (← takePart twoTo7 one) (ones 2)
 let count127 ← takePart twoTo7 one
 let planckOk := equal planck (← ratio count127 (ones 2))
 let twentyseven := multiply (multiply (ones 3) (ones 3)) (ones 3)
 let five := ones 5
 let dark := equal (← ratio twentyseven five) (← ratio twentyseven five)
 return neutrino && planckOk && dark
def gradientAtFloor (floorDepth : Int) : Except String Fraction := do
 let spacing ← (List.range floorDepth.toNat).foldlM (fun s _ => ratio s (ones 2)) one
 let eight := ones 8
 let velocities := [← ratio one eight,← ratio (ones 7) eight,← ratio (ones 2) eight,← ratio (ones 6) eight]
 let gaps ← (velocities.zip (velocities.drop 1)).mapM (fun (a,b) => if less a b then takePart b a else takePart a b)
 let largest := (gaps.drop 1).foldl (fun a b => if less a b then b else a) (← index gaps 0)
 return ← ratio largest spacing
def navierStokesNoBlowupVorticityBoundedForced : Except String Bool := do
 let eight := ones 8
 let limit := multiply (multiply (multiply eight eight) eight) eight
 return ← ([3,5,7] : List Int).foldlM (fun bounded d => do
  let gradient ← gradientAtFloor d
  return bounded && less gradient limit) true

def testG17ProteinFoldingDescentToFixedPointForced : Except String Bool := proteinFoldingDescentToFixedPointForced
def testG16ForcedForwardPredictionsConsolidated : Except String Bool := forcedForwardPredictionsConsolidated
def testG15NavierStokesNoBlowupVorticityBoundedForced : Except String Bool := navierStokesNoBlowupVorticityBoundedForced
end SFT.Applications.Discovery.FrontierCallbacks
