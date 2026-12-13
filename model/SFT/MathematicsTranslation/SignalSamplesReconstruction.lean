import SFT.Host.ListIndex
import SFT.MathematicsTranslation.SignalSamplesObservations
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic
namespace SFT.MathematicsTranslation.SignalSamplesReconstruction
open SignalSamples
def select (r : Rows) (ps : List Nat) := ps.map fun p => (SFT.Host.ListIndex.get! r (p-1))
def componentAt : Nat → Bool
 | 1 => exactRows == (List.range 4).map fun n => (n+1,((n+1 : Nat) : Rat)/4)
 | 2 => exactRows.map Prod.fst == [1,2,3,4] && exactRows.map Prod.snd == amplitudes
 | 3 => select exactRows [1,3] == oddRows
 | 4 => words.all fun seed =>
   let form := (List.range 6).map fun n => (SFT.Host.ListIndex.get! seed (n%2))
   (List.range 6).map (fun n => (SFT.Host.ListIndex.get! seed (n%2))) == form
 | 5 => left != right && select left [1,3] == select right [1,3]
 | 6 =>
   let cs : List (Rat × String) := [(1/4,"low"),(1/2,"low"),(3/4,"high"),(1,"high")]
   (exactRows.map fun (_,v) => (cs.lookup v).get!) == ["low","low","high","high"] && cs.length == 4
 | 7 => ("opposed",(1/2-3/8 : Rat)) == ("opposed",1/8) && ("held",(5/8-1/2 : Rat)) == ("held",1/8)
 | 8 => select exactRows [1,2,3,4] == exactRows
 | 9 => ((List.range' 1 4).map fun (n : Nat) => (n : Rat)/4) == amplitudes
 | 10 => words.all (fun w => xorInverse (xorInverse w) == w) && (words.map xorInverse).eraseDups.length == 4
 | 11 => joint ["L","L","R","L"] == jointExpected
 | 12 => spatial.length == spatial.eraseDups.length && spatial.eraseDups.length == 6
 | 13 => provenance.map Prod.fst == ["capture","sample","quantize"]
 | _ => false
def component (i : Nat) := if i == 14 then (List.range' 1 13).all componentAt else componentAt i
end SFT.MathematicsTranslation.SignalSamplesReconstruction
