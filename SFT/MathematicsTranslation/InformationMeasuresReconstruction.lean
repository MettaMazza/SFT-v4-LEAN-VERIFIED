import SFT.MathematicsTranslation.InformationMeasuresObservations
namespace SFT.MathematicsTranslation.InformationMeasuresReconstruction
open InformationMeasures
def labelledPairs {α} [BEq α] (fs : List α) (cs : List (List α)) :=
 let labels := (cs.zipIdx.flatMap fun (group,i) => group.map (·,i+1)).reverse
 ((pairs fs).filter fun (a,b) => labels.lookup a != labels.lookup b).eraseDups
def rp := labelledPairs forms
def cnt (c : List Word) := (rp c).length
def distance (a b : List Word) := (difference (rp a) (rp b)).length + (difference (rp b) (rp a)).length
def words := Representation.words lr
def distinct (os : List Obs) := (((words 3).map fun f => os.map fun o => (o.lookup f).get!).eraseDups.length == (words 3).length)
def componentAt : Nat → Bool
 | 1 => (pairs forms).length == cnt fine && cnt fine == 6
 | 2 => (words 3).length == (words 3).eraseDups.length && (words 3).eraseDups.length == 8
 | 3 => distinct obs && (pairs obs).all fun (a,b) => !distinct [a,b]
 | 4 => ts.length == 4 && ts.eraseDups.all grammar.contains
 | 5 => minimal ["a","b","a"] prog == ["alternate"]
 | 6 => FiniteSources.refines fine middle && FiniteSources.refines middle coarse && FiniteSources.refines fine coarse
 | 7 => 2+3 == 5 && (words 2).length*(words 3).length == (words 5).length && (words 5).length == 32
 | 8 => (labelledPairs joint (joint.map ([·]))).length == 1 && decide (1 ≤ 2)
 | 9 => cnt fine ≥ cnt middle && cnt middle ≥ cnt coarse && cnt coarse ≥ cnt one
 | 10 =>
   let complement := difference (pairs forms) (rp coarse)
   (rp coarse).all (!complement.contains ·) && cnt coarse+complement.length == 6
 | 11 => (difference (rp fine) (rp coarse)).length == 2
 | 12 => distance coarse coarse == 0 && distance coarse middle == 1
 | 13 => distance fine coarse == distance coarse fine && distance fine coarse ≤ distance fine middle+distance middle coarse
 | 14 => (cnt coarse-cnt one)+(cnt fine-cnt coarse) == cnt fine-cnt one
 | 15 => (Representation.words ("abcdefgh".toList.map String.singleton) 1).length == (words 3).length &&
   (words 3).length == 8 && ("base-eight",1) != ("two-label",3)
 | _ => false
def component (i : Nat) := if i == 16 then (List.range' 1 15).all componentAt else componentAt i
end SFT.MathematicsTranslation.InformationMeasuresReconstruction
