import SFT.Chemistry.SymbolicPropertyCounts
namespace SFT.Chemistry.SymbolicPropertyConnectivity
open SFT.Chemistry.MolecularGraphCarrier
-- Removing a newly discovered position carries its exact termination accounting.
def takePosition (key : Nat) (xs : List Nat) : Option {rest : List Nat // rest.length+1=xs.length} :=
 match xs with
 | []=>none
 | a::rest=>if key==a then some ⟨rest,rfl⟩ else
   match takePosition key rest with
   | none=>none
   | some tail=>some ⟨a::tail.val,congrArg Nat.succ tail.property⟩
structure State where
 unseen : List Nat
 frontier : List Nat
 visited : List Nat
def size (s : State) := s.unseen.length+s.frontier.length
def discover (key : Nat) (s : State) : State :=
 match takePosition key s.unseen with
 | none=>s
 | some tail=>⟨tail.val,key::s.frontier,key::s.visited⟩
theorem discoverySize (key : Nat) (s : State) : size (discover key s)=size s := by
 unfold discover
 split
 · rfl
 · rename_i tail h
   unfold size
   change tail.val.length+(s.frontier.length+1)=s.unseen.length+s.frontier.length
   exact Eq.trans (by rw [Nat.add_comm s.frontier.length 1,← Nat.add_assoc])
    (congrArg (fun n=>n+s.frontier.length) tail.property)
def scan : List Neighbour → State → State
 | [],s=>s
 | row::rest,s=>scan rest (discover row.1 s)
theorem scanSize (rows : List Neighbour) (s : State) : size (scan rows s)=size s := by
 induction rows generalizing s with
 | nil=>rfl
 | cons row rest ih=>exact Eq.trans (ih _) (discoverySize row.1 s)
def advance (graph : Graph) (held : Nat) (rest : List Nat) (s : State) : State :=
 scan (neighbours graph (.ofNat held)) ⟨s.unseen,rest,s.visited⟩
theorem advanceSmaller (graph : Graph) (held : Nat) (rest : List Nat) (s : State)
 (queue : s.frontier=held::rest) : size (advance graph held rest s)<size s := by
 rw [advance,scanSize]
 unfold size
 rw [queue]
 exact Nat.lt_succ_self _
def walk (graph : Graph) (s : State) : List Nat :=
 match queue:s.frontier with
 | []=>s.visited
 | held::rest=>walk graph (advance graph held rest s)
termination_by size s
decreasing_by exact advanceSmaller graph held rest s queue
def initial (graph : Graph) : State :=
 ⟨(List.range (graph.atoms.length-1)).map (fun n=>n+2),[1],[1]⟩
def connected (graph : Graph) : Bool := (walk graph (initial graph)).length==graph.atoms.length
def symbolicPropertyVector (graph : Graph) := SymbolicPropertyCounts.assemble graph (connected graph)
theorem terminalVisited (graph : Graph) (unseen visited : List Nat) : walk graph ⟨unseen,[],visited⟩=visited := by
 rw [walk]
theorem sourceStep (graph : Graph) (s : State) (held : Nat) (rest : List Nat)
 (queue : s.frontier=held::rest) : walk graph s=walk graph (advance graph held rest s) := by
 rw [walk,queue]
end SFT.Chemistry.SymbolicPropertyConnectivity
