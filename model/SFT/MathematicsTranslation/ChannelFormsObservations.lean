import SFT.Host.ListIndex
import SFT.MathematicsTranslation.FiniteSourcesReconstruction
namespace SFT.MathematicsTranslation.ChannelForms
set_option backward.match.sparseCases false
set_option genInjectivity false in
structure Channel (α β : Type) where
 inputs : List α
 outputs : List β
 rows : List (α × β)
theorem Channel.mk.inj {α β : Type} {i j : List α} {o p : List β} {r t : List (α × β)}
    (h : Channel.mk i o r = Channel.mk j p t) : i = j ∧ o = p ∧ r = t := by
  cases h
  exact ⟨rfl,rfl,rfl⟩

theorem Channel.mk.inj_iff {α β : Type} {i j : List α} {o p : List β} {r t : List (α × β)} :
    Channel.mk i o r = Channel.mk j p t ↔ i = j ∧ o = p ∧ r = t := by
  constructor
  · exact Channel.mk.inj
  · rintro ⟨rfl,rfl,rfl⟩
    rfl

def channel {α β} [BEq α] [BEq β] (i : List α) (o : List β) (r : List (α × β)) : Except String (Channel α β) := do
 if i.isEmpty || o.isEmpty || i.length != i.eraseDups.length || o.length != o.eraseDups.length then throw "channel carriers must be complete and canonical"
 if r.any (fun (a,b) => !i.contains a || !o.contains b) then throw "channel row outside support"
 if !i.all (fun a => r.any fun p => a==p.1) then throw "every input requires an output row"
 return ⟨i,o,r⟩
def images {α β} [BEq α] (c : Channel α β) (a : α) := c.rows.filterMap fun (x,y) => if x==a then some y else none
def deterministic {α β} [BEq α] (c : Channel α β) := c.inputs.all fun a => (images c a).length==1
def transport {α β} [BEq α] (c : Channel α β) (a : α) : Except String β :=
 match images c a with | [b] => .ok b | _ => .error "deterministic transport requires one image"
def compose {α β γ} [BEq α] [BEq β] [BEq γ] (c : Channel α β) (d : Channel β γ) := do
 if !deterministic c || !deterministic d then throw "composition witness is deterministic"
 let rows ← c.inputs.mapM fun a => do return (a,← transport d (← transport c a))
 channel c.inputs d.outputs rows
def capacity {α β γ} [BEq α] [BEq γ] (c : Channel α β) (obs : β → γ) : Except String Nat := do
 if !deterministic c then throw "capacity witness requires deterministic images"
 let ys ← c.inputs.mapM (transport c)
 return (ys.map obs).eraseDups.length
def cross {α β} (a : List α) (b : List β) := a.flatMap fun x => b.map (x,·)
def parallel {α β γ δ} [BEq α] [BEq β] [BEq γ] [BEq δ] (c : Channel α β) (d : Channel γ δ) := do
 let ins := cross c.inputs d.inputs
 let rs ← ins.mapM fun (a,b) => do return ((a,b),(← transport c a,← transport d b))
 channel ins (cross c.outputs d.outputs) rs
def uses (c : Channel String String) (w : Nat) := do
 if w<1 then throw "channel uses are positive"
 let ws := Representation.words c.inputs w
 let ys ← ws.mapM fun (x : List String) => x.mapM (transport c)
 return (ws,ys)
def abc := ["a","b","c"]
def xyz := ["x","y","z"]
def lr := ["L","R"]
def identityRows := abc.zip xyz
def ident := channel abc xyz identityRows
def mergeMap := channel abc ["x","y"] [("a","x"),("b","x"),("c","y")]
def swap := channel xyz ["u","v","w"] [("x","v"),("y","w"),("z","u")]
def binary := channel lr lr (lr.zip lr)
def mixed := [("a","x"),("b","x"),("b","y"),("c","y")]
def obs := [("x","left"),("y","left"),("z","right")]
def cascade := channel xyz ["p","q"] [("x","p"),("y","p"),("z","q")]
def paths := FiniteSourcesReconstruction.routeCensus
def relay := [("s","r1"),("s","r2"),("r1","t"),("r2","t")]
def net := [("s","a"),("s","b"),("a","t"),("b","t")]
def multiple := (cross lr lr).map fun (a,b) => ((a,b),if a==b then "same" else "different")
def broadcast := lr.map fun x => (x,(x,x))
def interference := (cross lr lr).map fun (a,b) => ((a,b),(if a==b then "L" else "R",b))
def exchange := (cross lr lr).map fun (a,b) => ((a,b),(b,a))
def survey (c : Channel String String) := c.inputs.mapM (transport c)
def cap {α β} [BEq α] [BEq β] (c : Except String (Channel α β)) := (c.bind fun h => capacity h id).toOption
def two := binary.bind (uses · 2)
def useCount := two.toOption.any fun (ws,ys) => ws.length==ys.eraseDups.length && ys.eraseDups.length==4
def sim := do
 let en ← channel ["a","b"] lr [("a","L"),("b","R")]
 let c ← binary
 let de ← channel lr ["R","L"] [("L","R"),("R","L")]
 en.inputs.mapM fun x => do transport de (← transport c (← transport en x))
def observation : Nat → Bool
 | 1 => ((channel abc ["x","y"] mixed).toOption.map Channel.rows) == some mixed
 | 2 => ident.toOption.any deterministic && (ident.bind survey).toOption == some xyz
 | 3 => (ident.bind fun c => capacity c (fun x => (obs.lookup x).get!)).toOption == some 2 && cap ident == some 3
 | 4 => cap ident==some 3 && cap mergeMap==some 2
 | 5 => cap (channel ["a","c"] ["x","z"] [("a","x"),("c","z")]) == some 2
 | 6 => (do let c ← compose (← ident) (← swap); abc.mapM (transport c)).toOption == some ["v","w","u"]
 | 7 => cap (do compose (← ident) (← cascade)) == some 2
 | 8 => let joint := do parallel (← binary) (← ident)
        cap joint==some 6 && (joint.toOption.map (fun c => c.inputs.length))==some 6
 | 9 => useCount && two.toOption.any fun (ws,ys) =>
   ((List.range 4).map fun i => ((SFT.Host.ListIndex.get! (SFT.Host.ListIndex.get! ws i) 0),(SFT.Host.ListIndex.get! (SFT.Host.ListIndex.get! ys i) 0),(SFT.Host.ListIndex.get! (SFT.Host.ListIndex.get! ws i) 1))) == [("L","L","L"),("L","L","R"),("R","R","L"),("R","R","R")]
 | 10 => multiple.length==4 && (multiple.map Prod.fst).eraseDups.length==4 && Representation.sameSet (multiple.map Prod.snd) ["same","different"]
 | 11 => broadcast == [("L",("L","L")),("R",("R","R"))]
 | 12 => paths relay "s" "t" == [["s","r1","t"],["s","r2","t"]]
 | 13 => interference.length==4 && (SFT.Host.ListIndex.get! interference 1) == (("L","R"),("R","R")) && (SFT.Host.ListIndex.get! interference 2) == (("R","L"),("R","L"))
 | 14 => exchange.length==4
 | 15 => (paths net "s" "t").length==2 && paths [("a","t"),("b","t")] "s" "t" == []
 | 16 => useCount
 | 17 => sim.toOption == some ["R","L"]
 | 18 => (List.range' 1 18).length==18 && cap ident==some 3 && cap (do parallel (← binary) (← ident)) == some 6
 | _ => false
end SFT.MathematicsTranslation.ChannelForms
