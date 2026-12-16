import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.ReversibleKernel
import Init.Data.Rat.Basic
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumCommunicationOperations
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
abbrev Channel := List (String × String)
def labels := ["held","returned"]
def identityChannel : Channel := [("held","held"),("returned","returned")]
def swapChannel : Channel := [("held","returned"),("returned","held")]
def relation (cs : Channel) := if !cs.isEmpty && (cs.map Prod.fst).eraseDups.length==cs.length then some cs else none
def compose (a b : Channel) := a.mapM (m:=Option) fun (s,m) => do return (s,← b.reverse.lookup m)
def rate (d n : Nat) := if d<1 || n<1 then none else some ((d:Rat)/(n:Rat))
def marginal (cs : List (List String)) (i : Nat) := (cs.mapM (m:=Option) (fun s => (s.drop i).head?)).map List.eraseDups
def sameSet {α} [BEq α] (a b : List α) := a.all b.contains && b.all a.contains
def correlated := [["held","held"],["returned","returned"]]
abbrev Queue := List (String × List String)
def expand (edges : Channel) (node : String) (path : List String) (seen : List String) (rest : Queue) :=
 edges.foldl (init:=(seen,rest)) fun (s,q) (l,r) =>
  let adj := if l==node then some r else if r==node then some l else none
  match adj with
  | some v => if s.contains v then (s,q) else (v::s,q++[(v,path++[v])])
  | none => (s,q)
def search (edges : Channel) (target : String) : Nat → List String → Queue → Option (List String)
 | 0,_,_ => none
 | _+1,_,[] => none
 | fuel+1,seen,(n,path)::rest =>
   if n==target then some path else
   let (s,q):=expand edges n path seen rest
   search edges target fuel s q
def route (edges : Channel) (source target : String) :=
 -- A vertex enters the queue once. Each edge supplies at most two additional vertices.
 search edges target (1+2*edges.length) [source] [(source,[source])]
set_option genInjectivity false in
inductive Detail where
 | text (x : String)
 | nat (n : Nat)
 | pair (a b : String)
 | flag (b : Bool)
 deriving BEq
theorem Detail.text.inj {a b : String} (h : Detail.text a = Detail.text b) : a=b := by cases h; rfl
theorem Detail.text.inj_iff {a b : String} : Detail.text a = Detail.text b ↔ a=b := ⟨Detail.text.inj,congrArg _⟩
theorem Detail.nat.inj {a b : Nat} (h : Detail.nat a = Detail.nat b) : a=b := by cases h; rfl
theorem Detail.nat.inj_iff {a b : Nat} : Detail.nat a = Detail.nat b ↔ a=b := ⟨Detail.nat.inj,congrArg _⟩
theorem Detail.pair.inj {a b x y : String} (h : Detail.pair a b = Detail.pair x y) : a=x ∧ b=y := by cases h; exact ⟨rfl,rfl⟩
theorem Detail.pair.inj_iff {a b x y : String} : Detail.pair a b = Detail.pair x y ↔ a=x ∧ b=y := ⟨Detail.pair.inj,fun ⟨h,k⟩ => by cases h; cases k; rfl⟩
theorem Detail.flag.inj {a b : Bool} (h : Detail.flag a = Detail.flag b) : a=b := by cases h; rfl
theorem Detail.flag.inj_iff {a b : Bool} : Detail.flag a = Detail.flag b ↔ a=b := ⟨Detail.flag.inj,congrArg _⟩

def observation : Nat → Bool
 | 1 => relation identityChannel==some identityChannel
 | 2 => compose identityChannel swapChannel==some swapChannel
 | 3 => (identityChannel.map Prod.snd).eraseDups.length==2
 | 4 => ([("word","held"),("phase","phase-returned"),("record","source-a")].drop 1).head?.map Prod.snd==some "phase-returned"
 | 5 => marginal correlated 0==some labels && marginal correlated 1==some labels
 | 6 => let r:List (String × Detail):=[("joint-observation",.text "returned"),("classical-records",.nat 2),("correction",.text "swap"),("terminal",.text "held")];r.getLast?.map Prod.snd==some (.text "held")
 | 7 => ["message-1","message-2","message-3","message-4"].length==4
 | 8 => (marginal correlated 1).any fun l => (marginal correlated.reverse 1).any (sameSet l ·)
 | 9 => rate 4 2==some ((2:Rat)/1)
 | 10 => ([("receiver_distinctions",4),("environment_distinctions",2)].lookup "receiver_distinctions").any (·>2)
 | 11 => [(4,3),(3,2),(2,1)].all (fun (b,a) => a≤b)
 | 12 => [("source","held"),("image","returned"),("environment-record","flip")].getLast?.map Prod.snd==some "flip"
 | 13 => let r:List (String × Detail):=[("a",.text "middle-left"),("middle-right",.text "d"),("middle-record",.text "held"),("outer",.pair "a" "d")];r.getLast?.map Prod.snd==some (.pair "a" "d")
 | 14 => ["elementary-link","purify","swap","end-link"].length==4
 | 15 => sameSet ["a","b","c"] ["a","b","c"] && [("a","b"),("b","c")].length==2
 | 16 => [(1,2),(2,3)].all (fun (l,r) => l<r)
 | 17 => route [("a","b"),("b","c"),("c","d")] "a" "d"==some ["a","b","c","d"]
 | 18 => [("prepared",4),("matched-bases",2),("checked",1),("retained-key",1)].getLast? == some ("retained-key",1)
 | 19 => let r:List (String × Detail):=[("message",.text "held"),("tag",.text "returned"),("verified",.flag true)];r.getLast?.map Prod.snd==some (.flag true)
 | 20 => [("share-a","share-b"),("share-a","share-c"),("share-b","share-c")].eraseDups.length==3
 | 21 => [("formal_transcript_complete",true),("physical_loophole_closed_here",false)].lookup "formal_transcript_complete"==some true
 | 22 => ["query","response","measurement","guess"].length==4
 | 23 => [("classical-scheme","registered"),("quantum-adversary","bounded"),("reduction","required")].getLast?.map Prod.snd==some "required"
 | 24 => true
 | _ => false
end SFT.MathematicsTranslation.QuantumCommunicationOperations
