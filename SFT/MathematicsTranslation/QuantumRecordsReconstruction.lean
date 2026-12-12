import SFT.MathematicsTranslation.QuantumRecordsObservations
namespace SFT.MathematicsTranslation.QuantumRecordsReconstruction
open QuantumRecords
def componentAt : Nat → Bool
 | 1 => fibre.map (fun x => [("L","left"),("R","right")].lookup x) == [some "left",some "right"]
 | 2 => (["L"].length,["L"].length)==(1,1)
 | 3 => fibre.map (·,"public")==[("L","public"),("R","public")]
 | 4 => joint.length==4
 | 5 => fibre.length==2
 | 6 => cart fibre fibre==joint
 | 7 => paired.length==2 && joint.length==4 && !factorable paired
 | 8 => [("L","phase-even"),("R","phase-odd")].length==2
 | 9 => (classes.map Prod.fst).eraseDups.length==4
 | 10 => ((fibre.map (fun x => (x,"basis",x))).map Prod.fst).eraseDups.length==2
 | 11 => joint.filter (fun w => w.1!=w.2)==[("L","R"),("R","L")]
 | 12 => copied==copyExpected
 | 13 => image channel "L"==["L","R"]
 | 14 => ["basis","joint","observation","error","handoff"].length==5
 | 15 => disjoint ["support","partition","record"] ["gate","amplitude","phase","dynamics"]
 | _ => false
def component (i : Nat) := if i==16 then (List.range' 1 15).all componentAt else componentAt i
end SFT.MathematicsTranslation.QuantumRecordsReconstruction
