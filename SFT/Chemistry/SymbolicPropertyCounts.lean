import SFT.Chemistry.MolecularGraphWordOrder
namespace SFT.Chemistry.SymbolicPropertyCounts
open SFT.Host SFT.Chemistry.MolecularGraphCarrier
abbrev Counts := List (String × Nat)
def reading (key : String) : Counts → Nat
 | []=>0
 | (name,n)::rest=>if Text.equal key name then n else reading key rest
def increment (key : String) : Counts → Counts
 | []=>[(key,1)]
 | (name,n)::rest=>if Text.equal key name then (name,n+1)::rest else (name,n)::increment key rest
def set (key : String) (value : Nat) : Counts → Counts
 | []=>[(key,value)]
 | (name,n)::rest=>if Text.equal key name then (name,value)::rest else (name,n)::set key value rest
def atomKey (atom : Atom) : String := Text.append "atom:" atom.element
def bondKey (bond : Bond) : String := Text.append "bond-order:" (toString bond.order.value)
def accumulated (graph : Graph) : Counts :=
 graph.bonds.foldl (fun rows bond=>increment (bondKey bond) rows)
  (graph.atoms.foldl (fun rows atom=>increment (atomKey atom) rows) [])
def insert (row : String × Nat) : Counts → Counts
 | []=>[row]
 | first::rest=>if Text.le row.1 first.1 then row::first::rest else first::insert row rest
def sorted : Counts → Counts
 | []=>[]
 | first::rest=>insert first (sorted rest)
def assemble (graph : Graph) (connected : Bool) : Counts :=
 sorted (set "connected-components" (if connected then 1 else graph.atoms.length) (accumulated graph))
theorem incrementReading (key : String) (rows : Counts) :
 reading key (increment key rows)=reading key rows+1 := by
 induction rows with
 | nil=>change (if Text.equal key key then 1 else 0)=1
        rw [SFT.Chemistry.MolecularGraphWordOrder.textEqualReflexive]; rfl
 | cons first rest ih=>
  obtain ⟨name,n⟩ := first
  cases h:Text.equal key name with
  | false=>change reading key (if Text.equal key name then (name,n+1)::rest else (name,n)::increment key rest)=_;
           rw [h]; change (if Text.equal key name then n else reading key (increment key rest))=_
           rw [h,ih]; unfold reading; rw [h]; cases rest <;> rfl
  | true=>change reading key (if Text.equal key name then (name,n+1)::rest else (name,n)::increment key rest)=_
          rw [h]; change (if Text.equal key name then n+1 else reading key rest)=_
          rw [h]; unfold reading; rw [h]; rfl
theorem setReading (key : String) (value : Nat) (rows : Counts) : reading key (set key value rows)=value := by
 induction rows with
 | nil=>change (if Text.equal key key then value else 0)=value
        rw [SFT.Chemistry.MolecularGraphWordOrder.textEqualReflexive]; rfl
 | cons first rest ih=>
  obtain ⟨name,n⟩ := first
  cases h:Text.equal key name with
  | false=>change reading key (if Text.equal key name then (name,value)::rest else (name,n)::set key value rest)=_
           rw [h]; change (if Text.equal key name then n else reading key (set key value rest))=_
           rw [h]; exact ih
  | true=>change reading key (if Text.equal key name then (name,value)::rest else (name,n)::set key value rest)=_
          rw [h]; change (if Text.equal key name then value else reading key rest)=_
          rw [h]; rfl
theorem connectedReading (graph : Graph) : assemble graph true=sorted (set "connected-components" 1 (accumulated graph)) := rfl
theorem disconnectedReading (graph : Graph) : assemble graph false=sorted (set "connected-components" graph.atoms.length (accumulated graph)) := rfl
end SFT.Chemistry.SymbolicPropertyCounts
