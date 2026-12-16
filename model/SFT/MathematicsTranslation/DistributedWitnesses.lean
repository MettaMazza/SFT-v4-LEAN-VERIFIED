import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.DistributedObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.DistributedWitnesses
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations AlgorithmOperations DistributedOperations DistributedObservations
def component : Nat → Bool
  | 1 => events.zip events.tail==[("p1","p2"),("p2","p3")]
  | 2 => orders ["a","b","c"] fork==[["a","b","c"],["b","a","c"]]
  | 3 => eqSet (DistributedOperations.closure before) [("a","b"),("b","c"),("a","c")]
  | 4 => let t : List (String × Packet) := [("send","m","p","q"),("receive","m","p","q")]; (t.drop 0).head!.2==(t.drop 1).head!.2
  | 5 => let q:=[("p","q","m")]; ["send","receive","ack"].length==3 && q.take 1==[("p","q","m")]
  | 6 => safe true good && !safe true bad
  | 7 => let g : Graph := [("b",[])]; (g.lookup "b").any List.isEmpty && ["a","b","a"].length != ["a","b","a"].eraseDups.length && ["done"].contains "done"
  | 8 => ((products ["arrived","waiting"] 2).filter (·==["arrived","arrived"])).length==1
  | 9 => let t:=max 1 1+1; 1<t && t==2
  | 10 => let rs:=["q","r","s"]; ((rs.take 1).length,rs.dropLast.length,rs.length)==(1,2,3)
  | 11 => let vs:=["b","a","b"]; (FiniteSort.sort vs SFT.Host.Text.le).head?.any fun v => vs.contains v && List.replicate vs.length v==["a","a","a"]
  | 12 => [("local","a")]==[("local","a")] && ("remote","a") != ("remote","b")
  | 13 => overlaps (combinations 3 ["p","q","r","s"]) 2
  | 14 => ("left","right") != ("right","left") && ["merged","merged"].eraseDups.length==1
  | 15 => let r:=["suspect-q","missed-declared-round","bounded-round"]; r.length==3 && (r.drop 1).head? == some "missed-declared-round"
  | 16 => ((["p","q","r"].map (fun k => (k,["a","b"]))).map Prod.snd).eraseDups.length==1
  | 17 => let f := fun (t : List Packet) => (t.drop 0).head!.2.2==(t.drop 1).head!.2.2
          f [("write","x","a"),("read","x","a")] && !f [("write","x","a"),("read","x","b")]
  | 18 => precedes.all fun (a,b) => mergeEvents.idxOf a<mergeEvents.idxOf b
  | 19 => let qs:=combinations 2 ["p","q","r"]; qs.all fun a => qs.all fun b => a.any b.contains
  | 20 => vote (List.replicate 3 "yes")=="commit" && vote no=="abort"
  | 21 => let l:=["a","b"]; let r:=["b","c"]; eqSet (l++r) ["a","b","c"] && eqSet (l.filter r.contains) ["b"]
  | 22 => radius chain "a"==[["a"],["b"],["c"],["d"]]
  | 23 => eqSet (localRounds graph "a").getLast! ["a","b","c","d"]
  | 24 => eqSet (localRounds splitGraph "a").getLast! ["a","b"]
  | 25 => ["p"].eraseDups.length==1 && ["done"].contains "done" && ["send-p","send-q"].all ["send-p","send-q"].contains
  | _ => false
end SFT.MathematicsTranslation.DistributedWitnesses
