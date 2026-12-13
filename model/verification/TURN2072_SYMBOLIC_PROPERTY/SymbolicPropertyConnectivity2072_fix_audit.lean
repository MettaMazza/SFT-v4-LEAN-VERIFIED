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
theorem unavailableIff (key : Nat) (xs : List Nat) : takePosition key xs=none ↔ key∉xs := by
 induction xs with
 | nil=>
  constructor
  · intro _ h; cases h
  · intro _; rfl
 | cons a rest ih=>
  cases test:key==a with
  | true=>
   have same:=Nat.eq_of_beq_eq_true test
   cases same
   constructor
   · intro h; rw [takePosition,test] at h; cases h
   · intro h; exact False.elim (h (.head _))
  | false=>
   have different : key≠a := by
    intro same; cases same
    have self : (key==key)=true := Nat.rec (motive:=fun n=>(n==n)=true) rfl (fun _ proof=>proof) key
    rw [self] at test; cases test
   constructor
   · intro h member
     have absent : takePosition key rest=none := by
      cases result:takePosition key rest with
      | none=>rfl
      | some tail=>rw [takePosition,test,result] at h; cases h
     cases member with
     | head=>exact different rfl
     | tail _ member=>exact (ih.mp absent) member
   · intro absent
     have tailAbsent : key∉rest := fun member=>absent (.tail a member)
     rw [takePosition,test,ih.mpr tailAbsent]; rfl
theorem removedPermutation (key : Nat) (xs : List Nat)
 (tail : {rest : List Nat // rest.length+1=xs.length})
 (removed : takePosition key xs=some tail) : xs.Perm (key::tail.val) := by
 induction xs with
 | nil=>cases removed
 | cons a rest ih=>
  cases test:key==a with
  | true=>
   have same:=Nat.eq_of_beq_eq_true test
   cases same
   rw [takePosition,test] at removed
   have sameTail := Option.some.inj removed
   cases sameTail
   exact List.Perm.refl _
  | false=>
   cases found:takePosition key rest with
   | none=>rw [takePosition,test,found] at removed; cases removed
   | some inner=>
    rw [takePosition,test,found] at removed
    have sameTail:=Option.some.inj removed
    cases sameTail
    exact List.Perm.trans (List.Perm.cons a (ih inner found)) (List.Perm.swap _ _ _)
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
def walkOrder : WellFoundedRelation State := invImage size Nat.lt_wfRel
def walkBody (graph : Graph) (s : State)
 (recur : (next : State) → walkOrder.rel next s → List Nat) : List Nat :=
 match queue:s.frontier with
 | []=>s.visited
 | held::rest=>recur (advance graph held rest s) (advanceSmaller graph held rest s queue)
def walk (graph : Graph) : State → List Nat := walkOrder.wf.fix (walkBody graph)
theorem walkEquation (graph : Graph) (s : State) :
 walk graph s=walkBody graph s (fun next _=>walk graph next) := by
 unfold walk
 rw [WellFounded.fix_eq]
def initial (graph : Graph) : State :=
 ⟨(List.range (graph.atoms.length-1)).map (fun n=>n+2),[1],[1]⟩
def connected (graph : Graph) : Bool := (walk graph (initial graph)).length==graph.atoms.length
def symbolicPropertyVector (graph : Graph) := SymbolicPropertyCounts.assemble graph (connected graph)
theorem terminalVisited (graph : Graph) (unseen visited : List Nat) : walk graph ⟨unseen,[],visited⟩=visited := by
 rw [walkEquation]; rfl
theorem sourceStep (graph : Graph) (s : State) (held : Nat) (rest : List Nat)
 (queue : s.frontier=held::rest) : walk graph s=walk graph (advance graph held rest s) := by
 cases s with
 | mk unseen frontier visited=>
  dsimp only at queue
  cases queue
  rw [walkEquation]; rfl
end SFT.Chemistry.SymbolicPropertyConnectivity

#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.takePosition
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.unavailableIff
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.removedPermutation
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.size
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.discover
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.discoverySize
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.scan
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.scanSize
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.advance
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.advanceSmaller
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.walkOrder
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.walkBody
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.walk
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.walkEquation
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.initial
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.connected
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.symbolicPropertyVector
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.terminalVisited
#print axioms SFT.Chemistry.SymbolicPropertyConnectivity.sourceStep
