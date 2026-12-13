import SFT.Host.ListIteration
import SFT.Historical.Bidirectional
import SFT.Historical.Nested
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace HistoricalDark
open HistoricalSearch HistoricalDerivation HistoricalPhase SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

def rank (x : Part) := (x.numerator,x.denominator)
def scale : Nat → Part → Option Part
 | 0,_ => none
 | 1,x => some x
 | n+2,x => (scale (n+1) x).map (rotate x)

def fibre (x : Part) (n : Nat) : Option (List Part) := do
 let xs := preimages x n
 guard (n>0 && xs.length == n)
 for y in xs do
   guard (orbit y).isSome
   guard (unison (← scale n y) x)
 return xs

def alignment (c m : Part) : Option Part := do
 (takePart one (← (takePart c m).toOption)).toOption

def mixing (p : Nat) : Option ((Nat × Nat) × (Nat × Nat)) := do
 let m ← fibre (← part? (p-1) p) 3
 let c ← fibre one 3
 let ds ← (c.zip m).mapM fun (a,b) => alignment a b
 let d ← ds.head?
 guard (ds.all (unison d))
 let v ← alignment (← (c.drop 1).head?) (← m.head?)
 guard (unison d (← part? (3*p-1) (3*p)))
 guard (unison v (← part? (2*p-1) (3*p)))
 return (rank d,rank v)

def hadrons (p : Nat) : Option (Nat × Nat × Nat) := do
 let xs ← fibre one p
 -- Recover each charge on the common grid, checking divisibility exactly.
 let mut total := 0
 for x in xs do
   let n := p*x.numerator
   guard (n%x.denominator == 0)
   total := total+n/x.denominator
 guard (2*total == p*(p+1) && total%p == 0)
 let x ← part? 1 p
 let y ← (takePart one x).toOption
 guard (unison (← sum? x y) one)
 return (xs.length,2,total/p)

def coupling (p d : Nat) := part? (p+2^d-1) (p+2^d)
def gap (i j d : Nat) : Option Part := do
 guard (i<j)
 let a ← coupling i d
 let b ← coupling j d
 let g ← (takePart b a).toOption
 guard (unison g (← part? (j-i) ((i+2^d)*(j+2^d))))
 return g

def sectors := [2,3,5,7]
def pairs := sectors.flatMap fun i => (sectors.filter (i<·)).map (i,·)
def running : Option Nat := do
 guard (pairs.length == 6)
 for p in sectors do
   for d in List.range (20) do
     let x ← coupling p d
     guard (takePart one x).toOption.isSome
     if d>0 then guard (takePart x (← coupling p (d-1))).toOption.isSome
 let mut count := 0
 for (i,j) in pairs do
   for d in List.range (11) do
     let g ← gap i j d
     if d>0 then guard (takePart (← gap i j (d-1)) g).toOption.isSome
     count := count+1
   guard (takePart (← gap i j 0) (← gap i j 10)).toOption.isSome
 return count

-- Cross multiplication for the two running fractions with denominators
-- a+1 and a+k+1. Their numerator difference is exactly k.
theorem gapNumerator (a k : Nat) :
 (a+k)*(a+1) = a*(a+k+1)+k := by
 rw [Nat.mul_add,Nat.mul_one,Nat.mul_add a (a+k),Nat.mul_one,Nat.mul_comm (a+k) a,Nat.add_assoc]

theorem growthBound (p d : Nat) : d < p+2^d :=
 Nat.lt_of_lt_of_le (HistoricalNested.growth d) (Nat.le_add_left _ _)

-- For every positive tolerance a/b, the deficit 1/(p+2^d) is below
-- that tolerance at every d ≥ b. The next theorem bounds each pair gap.
theorem unisonLimit (p a b d : Nat) (ha : 0<a) (hd : b≤d) :
 b < a*(p+2^d) := by
 have t := Nat.mul_le_mul_right (p+2^d) ha
 rw [Nat.one_mul] at t
 exact Nat.lt_of_lt_of_le (Nat.lt_of_le_of_lt hd (growthBound p d)) t

theorem gapLimit (i j a b d : Nat) (ha : 0<a) (hd : (j-i)*b≤d) :
 (j-i)*b < a*((i+2^d)*(j+2^d)) := by
 have t := Nat.mul_le_mul_left (a*(i+2^d)) (Nat.zero_lt_of_lt (growthBound j d))
 rw [Nat.mul_one,SFT.Foundation.FractionReduction.mulAssoc] at t
 exact Nat.lt_of_lt_of_le (unisonLimit i a _ d ha hd) t

-- At position k, channel and mass have common denominator 3p.
theorem separation (p k : Nat) :
 (p+1)*(k+1) = (k*(p+1)+p)+1 := by
 rw [Nat.mul_add,Nat.mul_one,Nat.mul_comm (p+1) k,Nat.add_assoc]

def chargeSum : Nat → Nat
 | 0 => 0
 | n+1 => chargeSum n + (n+1)
theorem totalCharge (p : Nat) : 2*chargeSum p = p*(p+1) := by
 induction p with
 | zero => rfl
 | succ p ih =>
   rw [chargeSum,Nat.mul_add,ih,Nat.mul_comm (p+1) (p+1+1),
       Nat.add_assoc p 1 1,Nat.mul_comm (p+2) (p+1),Nat.mul_add (p+1) p 2,
       Nat.mul_comm (p+1) p,Nat.mul_comm (p+1) 2]

theorem nextScale (p d : Nat) : p+2^d < p+2^(d+1) := by
 rw [Nat.pow_succ,Nat.mul_two]
 exact Nat.add_lt_add_left (Nat.lt_add_of_pos_right (Nat.pow_pos (by decide : 0<2))) p

theorem tighter (i j d : Nat) :
 (i+2^d)*(j+2^d) < (i+2^(d+1))*(j+2^(d+1)) := by
 exact Nat.lt_trans (Nat.mul_lt_mul_of_pos_right (nextScale i d)
   (Nat.zero_lt_of_lt (growthBound j d)))
   (Nat.mul_lt_mul_of_pos_left (nextScale j d)
    (Nat.zero_lt_of_lt (growthBound i (d+1))))

-- Collapse and whole charge also hold for this proper subset of the
-- five-colour fibre. Completeness is an extra condition in the baryon rule.
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)
theorem properSubset :
 scale 5 R(1,5)=some one ∧ scale 5 R(4,5)=some one ∧
 sum? R(1,5) R(4,5)=some one := ⟨rfl,rfl,rfl⟩
end HistoricalDark
