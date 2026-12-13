import SFT.MathematicsTranslation.CoarseObservationObservations
namespace SFT.MathematicsTranslation.CoarseObservationReconstruction
open CoarseObservation
def cells (m : Mapping) := Representation.sortWords ((m.map Prod.snd).eraseDups.map fun v => u.filter fun x => lookup m x==v)
def suff (m : Mapping) := (cells m).all fun c => (c.map (lookup target)).eraseDups.length==1
def componentAt : Nat → Bool
 | 1 => suff pairMap
 | 2 => suff pairMap && !suff one && (cells pairMap).length==2
 | 3 => cells pairMap==[["a","b"],["c","d"]] && suff pairMap
 | 4 => (cells pairMap).length==2 && Representation.sameSet (cells pairMap).flatten u
 | 5 => refines fine pairMap && refines pairMap one && !refines pairMap fine
 | 6 => lost pairMap==expected
 | 7 => suff target && !suff one
 | 8 => (cells pairMap).all fun c => (c.map fun x => lookup pairMap (lookup stepM x)).eraseDups.length==1
 | 9 => (cells pairMap).map List.length==[2,2]
 | 10 => compose pairMap [("x","One"),("y","One")]==one
 | 11 => (cells fine).all (fun c => c.length==1) && (cells pairMap).all (fun c => c.length==2)
 | _ => false
def component (i : Nat) := if i==12 then (List.range' 1 11).all componentAt else componentAt i
end SFT.MathematicsTranslation.CoarseObservationReconstruction
