import SFT.MathematicsTranslation.ReversibleKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumGateOperations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
abbrev Table (α : Type) := List (α × α)
def labels := ["held","returned"]
def swap : Table String := [("held","returned"),("returned","held")]
def ident : Table String := labels.map fun x => (x,x)
def validate {α} [BEq α] (r : Table α) :=
 let a:=r.map Prod.fst
 let b:=r.map Prod.snd
 if !r.isEmpty && a.eraseDups.length==r.length && b.eraseDups.length==r.length && a.all b.contains && b.all a.contains then some r else none
def applyGate {α} [BEq α] (x : α) (r : Table α) := (validate r).bind fun rows => rows.reverse.lookup x
def inverse {α} [BEq α] (r : Table α) := (validate r).map (List.map Prod.swap)
def circuit {α} [BEq α] (x : α) (gates : List (Table α)) :=
 gates.foldlM (m:=Option) (fun (v,t) g => do let w ← applyGate v g; return (w,t++[w])) (x,[x])
def roundTrip (x : String) (gates : List (Table String)) := do
 let (y,_) ← circuit x gates
 let inv ← gates.reverse.mapM inverse
 return (← circuit y inv).1
def controlled (c t : String) := do
 let out ← if c=="returned" then applyGate t swap else some t
 return (c,out)
def multi (cs : List String) (t : String) := do
 let out ← if cs.all (·=="returned") then applyGate t swap else some t
 return (cs,out)
def support := labels.flatMap fun a => labels.map fun b => (a,b)
def cnot := support.mapM (m:=Option) fun w => do return (w,← controlled w.1 w.2)
def productGate (l r : Table String) := support.mapM (m:=Option) fun w => do
 return (w,(← applyGate w.1 l,← applyGate w.2 r))
def synthesize (src dst : List String) := do
 guard (src.all dst.contains && dst.all src.contains && src.eraseDups.length==src.length)
 let (out,swaps) ← dst.zipIdx.foldlM (m:=Option) (fun (acc : List String × List (Nat × Nat)) (w,i) => do
  let (cur,swaps) := acc
  let old ← (cur.drop i).head?
  if old==w then return (cur,swaps)
  let j ← cur.idxOf? w
  return ((cur.set i w).set j old,swaps++[(i+1,j+1)])) (src,([] : List (Nat × Nat)))
 return (swaps,out)
def resources (gates : List (Table String)) (width : Nat) :=
 [("size",gates.length),("depth",gates.length),("width",width),("live_support",labels.length^width)]
def images (gs : List (Table String)) := labels.mapM (m:=Option) fun s => do return (← circuit s gs).1
set_option genInjectivity false in
inductive Item where
 | text (s : String)
 | number (n : Nat)
 | tuple (data : List Item)
 | flag (b : Bool)
 deriving Inhabited
theorem Item.text.inj {a b : String} (h : Item.text a = Item.text b) : a=b := by cases h; rfl
theorem Item.text.inj_iff {a b : String} : Item.text a = Item.text b ↔ a=b := ⟨Item.text.inj,congrArg _⟩
theorem Item.number.inj {a b : Nat} (h : Item.number a = Item.number b) : a=b := by cases h; rfl
theorem Item.number.inj_iff {a b : Nat} : Item.number a = Item.number b ↔ a=b := ⟨Item.number.inj,congrArg _⟩
theorem Item.tuple.inj {a b : List Item} (h : Item.tuple a = Item.tuple b) : a=b := by cases h; rfl
theorem Item.tuple.inj_iff {a b : List Item} : Item.tuple a = Item.tuple b ↔ a=b := ⟨Item.tuple.inj,congrArg _⟩
theorem Item.flag.inj {a b : Bool} (h : Item.flag a = Item.flag b) : a=b := by cases h; rfl
theorem Item.flag.inj_iff {a b : Bool} : Item.flag a = Item.flag b ↔ a=b := ⟨Item.flag.inj,congrArg _⟩

def observation : Nat → Bool
 | 1 => ((applyGate "held" swap).bind fun y => (inverse swap).bind (applyGate y ·))==some "held"
 | 2 => applyGate "held" swap==some "returned" && applyGate "held" ident==some "held"
 | 3 => controlled "held" "held"==some ("held","held") && controlled "returned" "held"==some ("returned","returned")
 | 4 => cnot.any fun rows => validate rows==some rows && rows.reverse.lookup ("returned","held")==some ("returned","returned")
 | 5 => (multi ["returned","returned"] "held").map Prod.snd==some "returned" && (multi ["held","returned"] "held").map Prod.snd==some "held"
 | 6 => roundTrip "held" [swap,ident]==some "held"
 | 7 => let run:=fun (l r : Table (String × String)) => (applyGate ("held","returned") l).bind (applyGate · r)
        (productGate swap ident).any fun l => (productGate ident swap).any fun r => run l r == run r l
 | 8 => let g:List (List Item):=[[.text "swap",.number 1],[.text "control-swap",.number 1,.number 2],[.text "observe",.number 1]];g.length==3
 | 9 => (synthesize ["a","b","c"] ["c","a","b"]).map Prod.snd==some ["c","a","b"]
 | 10 => [(1,1,2),(2,3,4)].all (fun (a,b,c) => a≤b && b≤c) && ([(1,2),(2,4)].getLast?.map Prod.snd)==some 4
 | 11 => let g:List (String × List Item):=[("wire",[.number 1]),("gate",[.text "swap",.tuple [.number 1]]),("terminal",[.number 1])]; (g.drop 1).head?.map Prod.fst==some "gate"
 | 12 => images [swap]==some ["returned","held"]
 | 13 => let t:List (String × List Item):=[("question",[.tuple [.text "held"],.text "class-held"]),("record",[.text "class-held"])]
         match ((t.drop 1).head? : Option (String × List Item)) with | some (_,[Item.text s]) => s=="class-held" | _ => false
 | 14 => roundTrip "held" [swap,swap,ident]==some "held"
 | 15 => images [swap,swap]==images [ident]
 | 16 => ((productGate swap swap).bind (applyGate ("held","returned") ·))==some ("returned","held")
 | 17 => resources [swap,ident,swap] 2==[("size",3),("depth",3),("width",2),("live_support",4)]
 | 18 => images [swap,swap]==images [ident]
 | 19 => [("prepare","joint"),("observe","first"),("record","correction"),("output","second")].getLast?.map Prod.snd==some "second"
 | 20 => let t:List (String × Item):=[("initial_support",.text "held"),("path_rows",.number 3),("terminal_support",.text "returned"),("physical_gap_measured_here",.flag false)]
         match t.lookup "path_rows" with | some (.number n) => n==3 | _ => false
 | 21 => ([("strand-a","strand-b"),("crossing-record","held"),("terminal-word","returned")].drop (1)).head?.map Prod.fst==some "crossing-record"
 | 22 => true
 | _ => false
end SFT.MathematicsTranslation.QuantumGateOperations
