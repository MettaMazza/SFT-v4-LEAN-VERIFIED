import SFT.Chemistry.MolecularGraphRuntime
import SFT.Chemistry.MolecularGraphWordOrder
namespace SFT.Chemistry.ConstitutionalIsomer
open SFT.Host MolecularGraphCarrier MolecularGraphEnumeration
open SFT.Physics.CapabilityValues
abbrev Edge := PositiveCount × PositiveCount
-- Original VALENCE_LIMITS, including its default for other held elements.
def valenceLimit (element : String) : Nat :=
 if Text.equal element "H" then 1 else if Text.equal element "B" then 3
 else if Text.equal element "C" then 4 else if Text.equal element "N" then 3
 else if Text.equal element "O" then 2 else if Text.equal element "F" then 1
 else if Text.equal element "P" then 5 else if Text.equal element "S" then 6
 else if Text.equal element "Cl" then 1 else if Text.equal element "Br" then 1
 else if Text.equal element "I" then 1 else 4
def carrierPositions (n : Nat) : List PositiveCount :=
 (List.range n).map fun i=>⟨i+1,Nat.succ_le_succ (Nat.zero_le i)⟩
def edgePairs : List PositiveCount → List Edge
 | []=>[]
 | first::rest=>(rest.map fun next=>(first,next))++edgePairs rest
-- The original nonnegative bit test, expressed by its exact quotient/remainder.
def bitSelected (mask index : Nat) : Bool := mask / 2^index % 2 == 1
def selectedEdges (edges : List Edge) (mask : Nat) : List Edge :=
 (edges.zipIdx).filterMap fun (edge,index)=>if bitSelected mask index then some edge else none
def degree (edges : List Edge) (position : PositiveCount) : Nat :=
 (edges.filter fun edge=>position.value==edge.1.value || position.value==edge.2.value).length
def valenceAdmitted (elements : List String) (edges : List Edge) : Bool :=
 (carrierPositions elements.length).all fun position=>
 degree edges position ≤ valenceLimit ((atIndex elements (position.value-1)).getD "")
def masks (edgeCount : Nat) : List Nat := (List.range (2^edgeCount)).drop 1
def graphForEdges (elements : List String) (edges : List Edge) : Except String Graph := do
 let atoms ← elements.mapM fun element=>constructAtom element
 let bonds ← edges.mapM fun (left,right)=>constructBond left right ⟨1,by decide⟩
 constructGraph atoms bonds
-- Exact source loop state: boundary remains a stack, with pop at the end.
set_option genInjectivity false in
structure ConnectedState where
 visited : List Nat
 boundary : List Nat

theorem ConnectedState.mk.inj {x0 x1 y0 y1} (h : ConnectedState.mk x0 x1 = ConnectedState.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem ConnectedState.mk.inj_iff {x0 x1 y0 y1} : ConnectedState.mk x0 x1 = ConnectedState.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact ConnectedState.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def initialConnected : ConnectedState := ⟨[1],[1]⟩
def visitNeighbours : List Neighbour → ConnectedState → ConnectedState
 | [],state=>state
 | (neighbour,_,_)::rest,state=>
  if state.visited.any (fun old=>old==neighbour) then visitNeighbours rest state
  else visitNeighbours rest ⟨state.visited++[neighbour],state.boundary++[neighbour]⟩
def connectedStep (graph : Graph) (state : ConnectedState) : ConnectedState :=
 match state.boundary.reverse with
 | []=>state
 | current::rest=>visitNeighbours (neighbours graph (Int.ofNat current)) ⟨state.visited,rest.reverse⟩
def connectedSteps (graph : Graph) : Nat → ConnectedState → ConnectedState
 | 0,state=>state
 | n+1,state=>connectedSteps graph n (connectedStep graph state)
def connectedResult (graph : Graph) (state : ConnectedState) : Option Bool :=
 if state.boundary.isEmpty then some (state.visited.length==graph.atoms.length) else none
partial def connectedLoop (graph : Graph) (state : ConnectedState) : Bool :=
 match connectedResult graph state with
 | some result=>result
 | none=>connectedLoop graph (connectedStep graph state)
def connected (graph : Graph) : Bool := connectedLoop graph initialConnected
-- Source mask guards precede graph construction and connectivity.
def candidate (elements : List String) (edges : List Edge) (mask : Nat) : Except String (Option Graph) := do
 let chosen := selectedEdges edges mask
 if chosen.length != elements.length-1 then return none
 if !valenceAdmitted elements chosen then return none
 let graph ← graphForEdges elements chosen
 if connected graph then return some graph else return none
abbrev Representatives := List (Code × Graph)
def codeEqual (a b : Code) : Bool := codeLE a b && codeLE b a
def retainFirst (rows : Representatives) (code : Code) (graph : Graph) : Representatives :=
 if rows.any (fun row=>codeEqual row.1 code) then rows else rows++[(code,graph)]
def insertRepresentative (row : Code × Graph) : Representatives → Representatives
 | []=>[row]
 | first::rest=>if codeLE row.1 first.1 then row::first::rest else first::insertRepresentative row rest
def sortRepresentatives : Representatives → Representatives
 | []=>[]
 | first::rest=>insertRepresentative first (sortRepresentatives rest)
def collect (elements : List String) (edges : List Edge) : List Nat → Representatives → Except String Representatives
 | [],rows=>pure rows
 | mask::rest,rows=>do
  match ← candidate elements edges mask with
  | none=>collect elements edges rest rows
  | some graph=>
   let code ← MolecularGraphRuntime.canonicalGraphCode graph
   collect elements edges rest (retainFirst rows code graph)
def enumerateConstitutionalGraphs (elements : List String) : Except String (List Graph) := do
 if elements.isEmpty then throw "constitutional census requires held atoms"
 let edges := edgePairs (carrierPositions elements.length)
 let rows ← collect elements edges (masks edges.length) []
 pure ((sortRepresentatives rows).map Prod.snd)

theorem emptySupportRejected : enumerateConstitutionalGraphs []=
 .error "constitutional census requires held atoms" := rfl
theorem oneCarrierNoMasks : masks (edgePairs (carrierPositions 1)).length=[] := rfl
theorem sameCodeRetainsFirst (rows : Representatives) (code : Code) (graph : Graph)
 (present : rows.any (fun row=>codeEqual row.1 code)=true) : retainFirst rows code graph=rows := by
 unfold retainFirst
 rw [if_pos present]
theorem newCodeAddsRepresentative (rows : Representatives) (code : Code) (graph : Graph)
 (absent : rows.any (fun row=>codeEqual row.1 code)=false) :
 retainFirst rows code graph=rows++[(code,graph)] := by
 unfold retainFirst
 rw [absent]; rfl
theorem codeEqualityExact (a b : Code) : codeEqual a b=true ↔ a=b := by
 constructor
 · intro h
   have both : codeLE a b=true ∧ codeLE b a=true := by
    cases x : codeLE a b <;> cases y : codeLE b a <;> rw [codeEqual,x,y] at h <;> cases h
    exact ⟨rfl,rfl⟩
   exact MolecularGraphWordOrder.codeOrder.antisymmetric _ _ both.1 both.2
 · intro h; cases h
   unfold codeEqual
   rw [MolecularGraphWordOrder.codeOrder.reflexive]; rfl

theorem stoppedConnectivityPersists (graph : Graph) (state : ConnectedState)
 (stopped : state.boundary=[]) : connectedStep graph state=state := by
 unfold connectedStep
 rw [stopped]
 rfl
theorem connectedTraceAppend (graph : Graph) (n m : Nat) (state : ConnectedState) :
 connectedSteps graph (n+m) state=connectedSteps graph m (connectedSteps graph n state) := by
 induction n generalizing state with
 | zero=>rw [Nat.zero_add]; rfl
 | succ n ih=>rw [Nat.succ_add]; exact ih (connectedStep graph state)
end SFT.Chemistry.ConstitutionalIsomer
