import SFT.MathematicsTranslation.QuantumStateOperations
namespace SFT.MathematicsTranslation.QuantumStateWitnesses
open QuantumStateOperations
def projections (s : Support) (n : Nat) := ((s.map (·.take n)).eraseDups,(s.map (·.drop n)).eraseDups)
def factorable (s : Support) (n : Nat) := let (l,r):=projections s n; sameSet s (l.flatMap fun a => r.map (a ++ ·))
def flip (x : String) := if x=="held" then "returned" else "held"
def component (relations : List String) : Nat → Bool
 | 1 => ["held","returned"].eraseDups.length==2
 | 2 => (productWords 3).length==8
 | 3 => (([("returned","phase-returned"),("held","phase-held")].mergeSort (fun a b => if a.1 == b.1 then a.2 ≤ b.2 else a.1 < b.1)).head?.map Prod.fst)==some "held"
 | 4 => ["source","prepared","trace"][0]? == some "source"
 | 5 => sameSet (halves.flatMap fun a => ([["held"]] : Support).map (a ++ ·)) [["held","held"],["returned","held"]]
 | 6 => projections pair 1==(halves,halves)
 | 7 => ["preparation-a","preparation-b"].eraseDups.length==2
 | 8 => (productWords 4).length==16
 | 9 => ["same","distinct"] != ["same","same"]
 | 10 => (["held","returned"].map flip)==["returned","held"]
 | 11 => flip (flip "held")=="held"
 | 12 => sameSet ["phase-held","phase-returned"] ["phase-held","phase-returned"]
 | 13 => ["path-a","path-b"].length==2
 | 14 => [("path-a","image"),("path-b","image")].eraseDups.length==2
 | 15 => !factorable pair 1
 | 16 => !factorable triple 1
 | 17 => [1,2].all fun cut => !factorable triple cut
 | 18 => ("outer-left","outer-right") != ("middle-left","middle-right")
 | 19 => !factorable triple 1
 | 20 => (pair.zipIdx.map fun (w,i) => w++["record-"++toString (i+1)]).length==2
 | 21 => (projections pair 1).1.length==2 && pair.length==2
 | 22 => [(["held"],"class-held"),(["returned"],"class-returned")].lookup ["held"]==some "class-held"
 | 23 => let t:=["class-held","class-held"];t[0]? == t[1]?
 | 24 => let t:=["word-then-phase","phase-then-word"];t[0]? != t[1]?
 | 25 => ["retained-question","held"][1]? == some "held"
 | 26 => !factorable pair 1
 | 27 => [("terminal","record-held"),("terminal","record-returned")].eraseDups.length==2
 | 28 => relations.length==28
 | _ => false
end SFT.MathematicsTranslation.QuantumStateWitnesses
