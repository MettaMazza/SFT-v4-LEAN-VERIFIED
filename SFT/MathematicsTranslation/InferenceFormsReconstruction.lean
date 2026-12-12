import SFT.MathematicsTranslation.InferenceFormsObservations
namespace SFT.MathematicsTranslation.InferenceFormsReconstruction
open InferenceForms
def trace (es : Representation.Word) := (es.foldl (fun (s : Representation.Word × List Representation.Word) e =>
 let next := restrict s.1 e
 (next,s.2++[next])) (hs,[])).2
def t := trace ["eA","eB"]
def componentAt : Nat → Bool
 | 1 => restrict hs "eA"==["h1","h2"]
 | 2 => detection==["signal","absence","signal"]
 | 3 => choose ["h2"]==.named "h2" && choose ["h1","h2"]==.unresolved ["h1","h2"]
 | 4 => t==[["h1","h2"],["h2"]]
 | 5 => t.head! == ["h1","h2"] && t.getLast! == ["h2"]
 | 6 => transition.lookup "h2"==some ["h3"]
 | 7 => t.map List.length==[2,1]
 | 8 => ["eA","eB","eC"].map (fun e => ((support.lookup e).get!).length)==[2,1,1]
 | 9 => choose (restrict hs "eA")==.unresolved ["h1","h2"] && choose (restrict hs "eB")==.named "h2"
 | 10 => (ps.zip os).map (fun (a,b) => if a==b && b=="signal" then "TP" else if a=="signal" then "FP" else if b=="signal" then "FN" else "TN")==["TP","FP","FN","TN"]
 | 11 => restrict hs "eA"==["h1","h2"] && restrict (restrict hs "eA") "eB"==["h2"]
 | 12 => t.map (fun s => if s.length>1 then "continue" else "stop")==["continue","stop"]
 | 13 => ["h1","h2"].filter ["h2","h3"].contains==["h2"]
 | _ => false
def component (i : Nat) := if i==14 then (List.range' 1 13).all componentAt else componentAt i
end SFT.MathematicsTranslation.InferenceFormsReconstruction
