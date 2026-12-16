import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.DistributedOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.DistributedObservations
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations AlgorithmOperations DistributedOperations
def events := ["p1","p2","p3"]
def fork : Edges := [("a","c"),("b","c")]
def before : Edges := [("a","b"),("b","c")]
def good : Edges := [("enter","p"),("leave","p"),("enter","q"),("leave","q")]
def bad : Edges := [("enter","p"),("enter","q")]
def chain : Graph := [("a",["b"]),("b",["c"]),("c",["d"])]
def graph : Graph := [("a",["b","c"]),("b",["d"]),("c",[])]
def splitGraph : Graph := [("a",["b"]),("b",[]),("c",["d"]),("d",[])]
def mergeEvents := ["write-a","write-b","merge"]
def precedes : Edges := [("write-a","merge"),("write-b","merge")]
def yes := ["yes","yes","yes"]
def no := ["yes","no","yes"]
def fair (trace enabled : Word) := enabled.all trace.eraseDups.contains
def observation : Nat → Bool
  | 1 => ((List.range (events.length-1)).map fun i => ((events.drop (i)).head!,(events.drop (i+1)).head!))==[("p1","p2"),("p2","p3")]
  | 2 => orders ["a","b","c"] fork==[["a","b","c"],["b","a","c"]]
  | 3 => eqSet (DistributedOperations.closure before) [("a","b"),("b","c"),("a","c")]
  | 4 => (custody [("send","m","p","q"),("receive","m","p","q")]).1
  | 5 => (sync "p" "q" "m").length==3 && (asyncExchange "p" "q" "m").1==(asyncExchange "p" "q" "m").2
  | 6 => safe false good && !safe false bad
  | 7 => progress ["a","b"] [("a",["b"])] []==some "deadlock" && progress ["a","b","a"] [("a",["b"]),("b",["a"])] []==some "livelock" && progress ["a","done"] [] ["done"]==some "progress"
  | 8 => (products ["arrived","waiting"] 2).count ["arrived","arrived"]==1
  | 9 => ((clocks [("p","send:m"),("p","local"),("q","receive:m")] [("p","q","m")]).bind (·.lookup ("q","receive:m")))==some 2
  | 10 => (["point","multicast","broadcast"].mapM (m:=Option) fun m => return (← deliver m ["p"] ["q","r","s"] "m").length)==some [1,2,3]
  | 11 => (consensus ["b","a","b"]).map Prod.fst==some ["a","a","a"]
  | 12 => [("local","a")]==[("local","a")] && ("remote-a","remote-b") != ("remote-b","remote-a")
  | 13 => overlaps (combinations 3 ["p","q","r","s"]) 2
  | 14 => ("left","right") != ("right","left") && "merged"=="merged"
  | 15 => [("suspect","q"),("basis","missed-declared-round"),("synchrony","bounded-round")].lookup "basis"==some "missed-declared-round"
  | 16 => ((replicateAll [] ["a","b"] ["p","q","r"]).1.map Prod.snd).eraseDups.length==1
  | 17 => linearizable [("write","x","a"),("read","x","a")] && !linearizable [("write","x","a"),("read","x","b")]
  | 18 => causal mergeEvents precedes
  | 19 => overlaps (combinations 2 ["p","q","r"]) 1
  | 20 => vote yes=="commit" && vote no=="abort"
  | 21 => knowledge [["a","b"],["b","c"]]==some ([["a","b"],["b","c"]],["a","b","c"],["b"])
  | 22 => radius chain "a"==[["a"],["b"],["c"],["d"]]
  | 23 => eqSet (radius graph "a").flatten ["a","b","c","d"]
  | 24 => eqSet (radius splitGraph "a").flatten ["a","b"]
  | 25 => safe false [("enter","p"),("leave","p")] && progress ["a","done"] [] ["done"]==some "progress" && fair ["send-p","send-q"] ["send-p","send-q"]
  | 26 => true
  | _ => false
end SFT.MathematicsTranslation.DistributedObservations
