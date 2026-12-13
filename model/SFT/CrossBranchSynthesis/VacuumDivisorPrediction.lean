import SFT.CrossBranchSynthesis.PrimeVacuumIdentity
namespace SFT.CrossBranchSynthesis.VacuumDivisorPrediction
open SFT.Host PrimeVacuumIdentity
open SFT.Mathematics.OrbitOrderIdentity SFT.Mathematics.OrbitTilingCount
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Row where
 prime : Nat
 period : Nat
 primePredecessor : Nat
 divides : Bool
 deriving Repr

theorem Row.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Row.mk x0 x1 x2 x3 = Row.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Row.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Row.mk x0 x1 x2 x3 = Row.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def rows : Except String (List Row) := denominators.mapM fun p => do
 let period ← vacuumFoldPeriod (.integer (.ofNat p))
 pure ⟨p,period,p-1,(p-1)%period == 0⟩
def divisorsCheck : Bool := match rows with
 | .ok rs => rs.all Row.divides
 | .error _ => false
def identityResults : Except String (List Bool) := do
 let rs ← rows
 rs.mapM fun row => do
  let period ← vacuumFoldPeriod (.integer (.ofNat row.prime))
  let order ← multiplicativeOrderTwo (.integer (.ofNat row.prime))
  pure (period == order)
def identityCheck : Bool := match identityResults with
 | .ok results => results.all id
 | .error _ => false
def rowValue (row : Row) : Canonical.Value := .object [
 ("prime",.integer (.ofNat row.prime)),("period",.integer (.ofNat row.period)),
 ("prime_predecessor",.integer (.ofNat row.primePredecessor)),("divides",.boolean row.divides)]
def record : Canonical.Value := match rows with
 | .ok rs => .array (rs.map rowValue)
 | .error e => .text e
theorem originalDivisorsWitness : divisorsCheck=true := rfl
theorem originalIdentityWitness : identityCheck=true := rfl
theorem originalRows : rows=.ok [⟨3,2,2,true⟩,⟨5,4,4,true⟩,⟨7,3,6,true⟩,⟨11,10,10,true⟩,⟨13,12,12,true⟩,⟨17,8,16,true⟩,⟨19,18,18,true⟩] := rfl
theorem originalPrimeVacuumDivisor (n : Nat) (prime : PrimeDenominator (n+2)) (odd : (n+2)%2=1) :
 ∃ period, FirstBinaryOrder (n+2) period ∧ period ∣ (n+2)-1 ∧
 vacuumFoldPeriod (.integer (.ofNat (n+2)))=.ok period ∧
 multiplicativeOrderTwo (.integer (.ofNat (n+2)))=.ok period := by
 obtain ⟨period,first,_,order,vacuum⟩ := originalExecutablePeriodIdentity n odd
 exact ⟨period,first,primePeriodDivides (n+2) period prime odd first,vacuum,order⟩
theorem completePrimeTiling (q period : Nat) (prime : PrimeDenominator q)
 (odd : q%2=1) (first : FirstBinaryOrder q period) : ∃ count, q-1=period*count := by
 obtain ⟨count,partition⟩ := reducedResidueProduct q period prime.1 odd first
 rw [primeReducedCount q prime] at partition
 exact ⟨count,partition⟩
end SFT.CrossBranchSynthesis.VacuumDivisorPrediction
