import SFT.Host.ListIteration
import SFT.Historical.Collapse
import SFT.Historical.Derivation
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace HistoricalTape
open HistoricalCollapse HistoricalFidelity HistoricalDerivation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

def tape := [true,true,false,true,true,true,false]
def binary (bs : List Bool) := bs.foldl (fun n b => 2*n + if b then 1 else 0) 0
def encode (bs : List Bool) := rewind bs one

theorem exactTape (bs : List Bool) : bits bs.length (encode bs)=bs ∧
 walk bs.length (encode bs)=one := everyHistory bs one

theorem shift (n : Nat) (x : Part) : (bits (n+1) x).tail=bits n (foldPart x) := by
 rw [bits]; rfl

theorem sourceTape : binary tape=110 ∧ R(110,128)=R(55,64) ∧
 bits 7 R(55,64)=[true,true,false,true,true,false,true] ∧
 summary R(55,64) 7=some (6,1,7) ∧ unison R(55,64) R(59,128)=false := by
 repeat' first | constructor | rfl

theorem repairedTape : encode tape=R(111,128) ∧ bits 7 R(111,128)=tape := ⟨rfl,rfl⟩

theorem periodicTapes :
 bits 2 R(1,3)=[false,true] ∧ bits 3 R(1,7)=[false,false,true] ∧
 bits 4 R(1,15)=[false,false,false,true] ∧ bits 3 R(3,7)=[false,true,true] ∧
 bits 5 R(5,31)=[false,false,true,false,true] ∧
 walk 2 R(1,3)=R(1,3) ∧ walk 3 R(1,7)=R(1,7) ∧ walk 4 R(1,15)=R(1,15) ∧
 walk 3 R(3,7)=R(3,7) ∧ walk 5 R(5,31)=R(5,31) := by
 repeat' first | constructor | rfl

-- A left shift returns the right neighbour. Rule 110 also depends on
-- the other two cells, as witnessed by 111 and 011.
def rule110 (a b c : Bool) := (b || c) && !(a && b && c)

theorem localUpdate : rule110 true true true=false ∧ rule110 false true true=true :=
 ⟨rfl,rfl⟩

theorem noRightOnly (f : Bool → Bool) :
 ¬ (∀ a b c, f c = rule110 a b c) := by
 intro h
 have e : false=true := (h true true true).symm.trans (h false true true)
 cases e

-- Count states fixed after n steps and those with least period n separately.
def counts (n : Nat) : Nat × Nat := Id.run do
 let q := 2^n-1
 let mut fixed := 0
 let mut least := 0
 for p in List.range' (1) ((q+1)-(1)) do
   if hp : 0<p then
     if hq : p≤q then
       let x := normalizePart p q hp hq
       if unison (walk n x) x then fixed := fixed+1
       if summary x n == some (0,n,n) then least := least+1
 return (fixed,least)
end HistoricalTape
