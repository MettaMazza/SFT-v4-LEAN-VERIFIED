import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.AlgorithmOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.DistributedOperations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation ComputabilityOperations AlgorithmOperations
def closure (r : Edges) :=
  let step := fun (s : Edges) => (s++(s.flatMap fun (a,b) => s.filterMap fun (c,d) =>
    if b==c && a != d then some (a,d) else none)).eraseDups
  ((nodes r).length^2).repeat step r.eraseDups
def orders (events : Word) (r : Edges) := (arrangements events.length events).filter fun w =>
  (closure r).all fun (a,b) => w.idxOf a < w.idxOf b
abbrev Packet := String × String × String
def custody (ms : List (String × Packet)) :=
  let select := fun k => ((ms.filter (·.1==k)).map Prod.snd).eraseDups
  let sends:=select "send"; let recvs:=select "receive"
  (recvs.all sends.contains,sends,recvs)
def sync (s r p : String) := [("send",s,r,p),("receive",r,s,p),("ack",r,s,p)]
def asyncExchange (s r p : String) := let q:=[(s,r,p)]; (q,q.take q.length)
def safe (discardOther : Bool) (trace : Edges) := Id.run do
  let mut active : Word := []
  for (op,p) in trace do
    if op=="enter" then
      unless active.isEmpty do return false
      active:=[p]
    else if discardOther || op=="leave" then active:=active.erase p
  return true
def progress (states : Word) (g : Graph) (ends : Word) := do
  let v ← states.getLast?
  if ends.contains v then return "progress"
  if ((g.lookup v).getD []).isEmpty then return "deadlock"
  if states.eraseDups.length != states.length then return "livelock"
  return "unfinished"
def assign [BEq α] (m : List (α × β)) (k : α) (v : β) := (k,v)::m.filter (·.1 != k)
def clocks (events : Edges) (_messages : List Packet) : Option (List ((String × String) × Nat)) := do
  let mut current := events.map fun (p,_) => (p,0)
  let mut sends : List (String × Nat) := []
  let mut times : List ((String × String) × Nat) := []
  for (p,e) in events do
    let mut t := (current.lookup p).getD 0+1
    if SFT.Host.Text.isPrefix "receive:".toUTF8.data.toList e.toUTF8.data.toList then t:=(max t (← sends.lookup (String.ofList ((SFT.Host.Text.chars e).drop 8))))+1
    current:=assign current p t
    times:=assign times (p,e) t
    if SFT.Host.Text.isPrefix "send:".toUTF8.data.toList e.toUTF8.data.toList then sends:=assign sends (String.ofList ((SFT.Host.Text.chars e).drop 5)) t
  return times
def deliver (mode : String) (s r : Word) (p : String) := do
  let who ← s.head?
  let targets ← if mode=="point" then do pure [← r.head?] else some (if mode=="multicast" then r.dropLast else r)
  return targets.map fun k => (who,k,p)
def consensus (vs : Word) := do return (List.replicate vs.length (← (FiniteSort.sort vs SFT.Host.Text.le).head?),vs)
def overlaps (qs : Language) (n : Nat) := qs.all fun l => qs.all fun r => (l.filter r.contains).eraseDups.length≥n
def replicateAll (initial cmds ps : Word) := cmds.foldl (fun (states,trace) c =>
  let next := ps.foldl (fun s p => assign s p ((s.lookup p).getD []++[c])) states
  (next,trace++[next])) (ps.map (·,initial),[])
def linearizable (h : List Packet) := Id.run do
  let mut writes : Edges := []
  for (op,k,v) in h do
    if op=="write" then writes:=assign writes k v
    else if op=="read" && writes.lookup k != some v then return false
  return true
def causal (es : Word) (r : Edges) :=
  let positions := es.zipIdx.foldl (fun m (x,i) => assign m x i) []
  (closure r).all fun (a,b) => (positions.lookup a).any fun x => (positions.lookup b).any fun y => x<y
def vote (vs : Word) := if vs.all (·=="yes") then "commit" else "abort"
def knowledge (vs : Language) := do
  let rows:=vs.map List.eraseDups
  let first ← rows.head?
  return (rows,rows.flatten.eraseDups,first.filter fun x => rows.all (·.contains x))
def radius (g : Graph) (src : String) := Id.run do
  let mut seen:=[src]; let mut front:=[src]; let mut layers:=[front]
  for _ in List.range (1+(g.map (·.2.length)).sum) do
    let next := ((front.flatMap fun n => (g.lookup n).getD []).filter (!seen.contains ·)).eraseDups
    if next.isEmpty then break
    seen:=seen++next; front:=next; layers:=layers++[front]
  return layers
end SFT.MathematicsTranslation.DistributedOperations
