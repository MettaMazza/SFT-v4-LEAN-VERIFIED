import SFT.Chemistry.SymbolicPropertyConnectivity
import SFT.Chemistry.CopolymerComposition
namespace SFT.Chemistry.PolymerArchitecture
open SFT.Physics.CapabilityValues
open SymbolicPropertyConnectivity (State takePosition discover discoverySize size walkOrder)
abbrev Edge := PositiveCount×PositiveCount
set_option genInjectivity false in
structure Graph where
 vertices : List HeldLabel
 edges : List Edge

theorem Graph.mk.inj {x0 x1 y0 y1} (h : Graph.mk x0 x1 = Graph.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Graph.mk.inj_iff {x0 x1 y0 y1} : Graph.mk x0 x1 = Graph.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Graph.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def normalized (e : Edge) : Nat×Nat :=
 if e.1.value≤e.2.value then (e.1.value,e.2.value) else (e.2.value,e.1.value)
def checkEdges (limit : Nat) : List Edge → List (Nat×Nat) → Except String Unit
 | [],_=>.ok ()
 | e::rest,seen=>
   if e.1.value==e.2.value || e.1.value>limit || e.2.value>limit then
    .error "polymer edge is outside its finite carrier support"
   else if seen.any (fun row=>row==normalized e) then
    .error "polymer edge identity is duplicated"
   else checkEdges limit rest (seen++[normalized e])
def makeGraph (vertices : List HeldLabel) (edges : List Edge) : Except String Graph := do
 if vertices.isEmpty then throw "polymer graph requires positive carrier support"
 checkEdges vertices.length edges []
 pure ⟨vertices,edges⟩
def positions (g : Graph) : List Nat := (List.range g.vertices.length).map Nat.succ
def incident (position : Nat) (edge : Edge) : Bool := position==edge.1.value || position==edge.2.value
def degree (g : Graph) (position : Nat) := (g.edges.filter (incident position)).length
def degrees (g : Graph) := (positions g).map (degree g)
def scanEdges (current : Nat) : List Edge → State → State
 | [],s=>s
 | e::rest,s=>
   if incident current e then
    scanEdges current rest (discover (if e.1.value==current then e.2.value else e.1.value) s)
   else scanEdges current rest s
theorem scanSize (current : Nat) (edges : List Edge) (s : State) : size (scanEdges current edges s)=size s := by
 induction edges generalizing s with
 | nil=>rfl
 | cons e rest ih=>
   unfold scanEdges
   cases h:incident current e with
   | false=>exact ih s
   | true=>exact (ih _).trans (discoverySize _ s)
def advance (g : Graph) (held : Nat) (rest : List Nat) (s : State) :=
 scanEdges held g.edges ⟨s.unseen,rest,s.visited⟩
theorem advanceSmaller (g : Graph) (held : Nat) (rest : List Nat) (s : State)
 (queue : s.frontier=held::rest) : size (advance g held rest s)<size s := by
 rw [advance,scanSize]
 unfold size
 rw [queue]
 exact Nat.lt_succ_self _
def walkBody (g : Graph) (s : State)
 (recur : (next : State) → walkOrder.rel next s → List Nat) : List Nat :=
 match queue:s.frontier with
 | []=>s.visited
 | held::rest=>recur (advance g held rest s) (advanceSmaller g held rest s queue)
def walk (g : Graph) : State → List Nat := walkOrder.wf.fix (walkBody g)
theorem walkEquation (g : Graph) (s : State) :
 walk g s=walkBody g s (fun next _=>walk g next) := by
 unfold walk
 rw [WellFounded.fix_eq]
def sorted (xs : List Nat) := MolecularGraphRefinement.sortedRows (fun a b : Nat=>a≤b) xs
def component (g : Graph) (seed : Nat) : List Nat :=
 match takePosition seed (positions g) with
 | none=>[]
 | some tail=>sorted (walk g ⟨tail.val,[seed],[seed]⟩)
def wordLE : List Nat → List Nat → Bool
 | [],[]=>true
 | [],_::_=>true
 | _::_,[]=>false
 | a::as,b::bs=>if a==b then wordLE as bs else a≤b
def components (g : Graph) :=
 MolecularGraphRefinement.sortedRows wordLE ((positions g).foldl (fun found seed=>
  if found.any (fun row=>row.any (fun n=>n==seed)) then found
  else found++[component g seed]) [])
def architectureName (g : Graph) : String :=
 let ds:=degrees g
 if (components g).length>1 then "disconnected-population"
 else
  let branchNodes:=(ds.filter (fun n=>n>2)).length
  let ends:=(ds.filter (fun n=>n==1)).length
  if branchNodes==0 && ends≤2 then "linear"
  else if branchNodes==1 && ends>2 then "star-or-single-branch-centre"
  else if branchNodes>0 && g.edges.length<g.vertices.length then "branched-acyclic"
  else "crosslinked-network"
theorem architectureNameHeld (g : Graph) : nonblank (architectureName g)=true := by
 unfold architectureName
 dsimp only
 repeat first | rfl | split
def architecture (g : Graph) : HeldLabel :=
 ⟨"polymer-architecture",architectureName g,rfl,architectureNameHeld g⟩
theorem emptyGraphRejected (edges : List Edge) : makeGraph [] edges=.error "polymer graph requires positive carrier support" := rfl
theorem terminalVisited (g : Graph) (unseen visited : List Nat) : walk g ⟨unseen,[],visited⟩=visited := by
 rw [walkEquation];rfl
theorem sourceStep (g : Graph) (s : State) (held : Nat) (rest : List Nat)
 (queue : s.frontier=held::rest) : walk g s=walk g (advance g held rest s) := by
 cases s with
 | mk unseen frontier visited=>
   dsimp only at queue
   cases queue
   rw [walkEquation];rfl
def originalGraph : Graph := ⟨[⟨"polymer-monomer","1",rfl,rfl⟩,⟨"polymer-monomer","2",rfl,rfl⟩,⟨"polymer-monomer","3",rfl,rfl⟩,⟨"polymer-monomer","4",rfl,rfl⟩,⟨"polymer-monomer","5",rfl,rfl⟩,⟨"polymer-monomer","6",rfl,rfl⟩],[(⟨1,by decide⟩,⟨2,by decide⟩),(⟨2,by decide⟩,⟨3,by decide⟩),(⟨3,by decide⟩,⟨4,by decide⟩),(⟨2,by decide⟩,⟨5,by decide⟩),(⟨3,by decide⟩,⟨6,by decide⟩)]⟩
theorem originalDegrees : degrees originalGraph=[1,3,3,1,1,1] := rfl
theorem originalDegreeAccount : (degrees originalGraph).sum=2*originalGraph.edges.length := rfl
theorem originalWalk : walk originalGraph ⟨[2,3,4,5,6],[1],[1]⟩=[6,4,5,3,2,1] := by
 rw [walkEquation]
 change walk originalGraph ⟨[3,4,5,6],[2],[2,1]⟩=_
 rw [walkEquation]
 change walk originalGraph ⟨[4,6],[5,3],[5,3,2,1]⟩=_
 rw [walkEquation]
 change walk originalGraph ⟨[4,6],[3],[5,3,2,1]⟩=_
 rw [walkEquation]
 change walk originalGraph ⟨[],[6,4],[6,4,5,3,2,1]⟩=_
 rw [walkEquation]
 change walk originalGraph ⟨[],[4],[6,4,5,3,2,1]⟩=_
 rw [walkEquation]
 change walk originalGraph ⟨[],[],[6,4,5,3,2,1]⟩=_
 exact terminalVisited _ _ _
theorem originalComponent : component originalGraph 1=[1,2,3,4,5,6] := by
 change sorted (walk originalGraph ⟨[2,3,4,5,6],[1],[1]⟩)=_
 rw [originalWalk];rfl
theorem originalComponents : components originalGraph=[[1,2,3,4,5,6]] := by
 change MolecularGraphRefinement.sortedRows wordLE ([2,3,4,5,6].foldl (fun found seed=>
  if found.any (fun row=>row.any (fun n=>n==seed)) then found
  else found++[component originalGraph seed]) [component originalGraph 1])=_
 rw [originalComponent];rfl
theorem originalArchitecture : architectureName originalGraph="branched-acyclic" := by
 unfold architectureName
 rw [originalComponents,originalDegrees];rfl
end SFT.Chemistry.PolymerArchitecture
