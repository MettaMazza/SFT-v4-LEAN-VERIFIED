import SFT.Host.ListIteration
import SFT.Historical.Nested
import SFT.Historical.Correspondence
import SFT.Historical.Bidirectional
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace HistoricalNumbers
open HistoricalCorrespondence HistoricalFidelity HistoricalSearch SFT.Foundation.ExactOperations

def collatz (n : Nat) := if n%2==0 then n/2 else 3*n+1
def trajectory (start limit : Nat) : Option (Nat × Nat) := Id.run do
 let mut n := start
 let mut peak := n
 for i in List.range (limit+1) do
   if n==1 then return some (i,peak)
   n := collatz n
   peak := max peak n
 return none

theorem contractionControl :
 3*4 < 4*4 ∧ collatz 3=10 ∧ collatz (collatz 3)=5 ∧
 collatz 5=16 ∧ collatz (collatz 5)=8 ∧ collatz 8=4 ∧
 collatz 1=4 ∧ collatz 4=2 ∧ collatz 2=1 := by
 decide

def descent (limit : Nat) : Option ((Nat × Nat) × (Nat × Nat)) := do
 let mut longest := (0,0)
 let mut highest := (0,0)
 for n in List.range' (1) ((limit+1)-(1)) do
   let (s,p) ← trajectory n 1000000
   if s>longest.2 then longest := (n,s)
   if p>highest.2 then highest := (n,p)
 return (longest,highest)

def sieve (n : Nat) : Array Bool := Id.run do
 let mut prime := Array.replicate (n+1) true
 prime := prime.set! 0 false
 if n>0 then prime := prime.set! 1 false
 for p in List.range' (2) ((n+1)-(2)) do
   if p*p>n then break
   if prime[p]! then
     let mut k := p*p
     for _ in List.range ((n-p*p)/p+1) do
       prime := prime.set! k false
       k := k+p
 return prime

def pairCounts (n : Nat) : Array Nat × Nat := Id.run do
 let prime := sieve n
 let ps := ((List.range (n+1)).filter fun i => prime[i]!).toArray
 let mut counts := Array.replicate (n+1) 0
 let mut twins := 0
 for i in List.range (ps.size) do
   let p := ps[i]!
   if p≥3 && p+2≤n && prime[p+2]! then twins := twins+1
   if 2*p>n then continue
   for j in List.range' (i) ((ps.size)-(i)) do
     let e := p+ps[j]!
     if e>n then break
     if e%2==0 then counts := counts.modify e Nat.succ
 return (counts,twins)

-- A reflection-invariant pair need not be pointwise fixed.
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)
theorem mirror :
 takePart one R(1,2)=.ok R(1,2) ∧ takePart one R(1,3)=.ok R(2,3) ∧
 takePart one R(2,3)=.ok R(1,3) ∧ unison R(1,3) R(1,2)=false := by
 repeat' first | constructor | rfl

theorem fixedAxis (p q : Nat) (h : p≤q) (fixed : q-p=p) : 2*p=q := by
 have e := SFT.Foundation.FractionReduction.subtractAdd q p h
 rw [fixed] at e
 rw [Nat.mul_comm,Nat.mul_two,e]

theorem finiteFloor : diluteN 7 one=R(1,128) ∧ diluteN 8 one=R(1,256) ∧
 takePart R(1,128) R(1,256)=.ok R(1,256) := ⟨rfl,rfl,rfl⟩

theorem noUniformFloor (b d : Nat) (h : b≤d) : b<2^d :=
 Nat.lt_of_le_of_lt h (HistoricalNested.growth d)
end HistoricalNumbers
