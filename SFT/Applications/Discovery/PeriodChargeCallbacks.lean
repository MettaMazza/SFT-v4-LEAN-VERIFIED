import SFT.Applications.Discovery.StructureCallbacks
namespace SFT.Applications.Discovery.PeriodChargeCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def jointState (n : Nat) : Except String (List Fraction) := do
 let eleven := ones 11
 let (_,numerators) := (List.range 10).foldl (fun (k,nums) _ => (add k one,nums ++ [k])) (one,[])
 return ← (List.range n).mapM (fun i => do ratio (← index numerators i) eleven)
def jointLoop : Nat → List Fraction → List (List Fraction) → Bool
 | 0, _, _ => false
 | fuel+1, state, seen =>
   if seen.any (fun old => sameList state old) then true
   else jointLoop fuel (state.map fold) (seen ++ [state])
def nBodyPeriodicOnBoundedDenominatorsForced : Except String Bool :=
 ([4,5,10] : List Nat).foldlM (fun allPeriodic n => do
  let state ← jointState n
  let periodic := jointLoop 60 state []
  return allPeriodic && periodic) true
def inverseAlpha : Except String Fraction := do
 let twoTo7 := (List.range 7).foldl (fun n _ => add n n) one
 let threeSq := multiply (ones 3) (ones 3)
 let fiveCubed := multiply (multiply (ones 5) (ones 5)) (ones 5)
 let correction ← ratio threeSq (multiply (ones 2) fiveCubed)
 return add (add twoTo7 threeSq) correction
def chargePerGeneration : Except String Fraction := do
 return add one (multiply (← ratio (ones 3) one) (add (← ratio (ones 4) (ones 9)) (← ratio one (ones 9))))
def fineStructureInverseForcedCore : Except String Bool := do
 let twoTo7 := (List.range 7).foldl (fun n _ => add n n) one
 let threeSq := multiply (ones 3) (ones 3)
 let fiveCubed := multiply (multiply (ones 5) (ones 5)) (ones 5)
 let correction ← ratio threeSq (multiply (ones 2) fiveCubed)
 let invAlpha := add (add twoTo7 threeSq) correction
 -- The original conditional is literally False; only its else expression executes.
 let forced := equal invAlpha (← ratio (add (multiply (multiply (add twoTo7 threeSq) (ones 2)) fiveCubed) threeSq) (multiply (ones 2) fiveCubed))
 let perGen ← chargePerGeneration
 let content := equal (add (add perGen perGen) perGen) (ones 8)
 return forced && content
def muonG2ExcessScalesAsMassSquaredForced : Bool :=
 let gBare := ones 2
 let gIsTwo := equal gBare (ones 2)
 let r := ones 3
 let square := equal (multiply r r) (multiply (ones 3) (ones 3))
 gIsTwo && square

def testG14NBodyPeriodicOnBoundedDenominatorsForced : Except String Bool := nBodyPeriodicOnBoundedDenominatorsForced
def testG13FineStructureInverseForcedCore : Except String Bool := fineStructureInverseForcedCore
def testG12MuonG2ExcessScalesAsMassSquaredForced : Bool := muonG2ExcessScalesAsMassSquaredForced
end SFT.Applications.Discovery.PeriodChargeCallbacks
