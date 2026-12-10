import SFT.Physics.MajoranaComparisonMeasurement

namespace SFT.Physics.HistoricalMajorana
open LeptonIntervals
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000

-- All squared masses are in eV². The earlier illustration takes m₁ = 0.
abbrev Triple := Rat × Rat × Rat
abbrev Band := Rat × Rat
def one : Rat := normalize 1 1 (by decide)
def earlierWeights : Triple :=
 let s := normalize 307 1000 (by decide)
 let r := normalize 22 1000 (by decide)
 (multiply (subtract one s) (subtract one r),multiply s (subtract one r),r)

def oldSolar := normalize 742 10000000 (by decide)
def newSolar := normalize 749 10000000 (by decide)
def old31 := normalize 251 100000 (by decide)
def table32 := normalize 2438 1000000 (by decide)

-- The first bit changes the solar anchor. The second changes the lightest
-- square. The third changes Δ31. The fourth changes the electron weights.
def inputs (solar light splitting mixing : Bool) : Except String (Triple × Triple) := do
 let m ← NeutrinoLadder.neutrinoMassSquares
 let w ← PMNSPhysical.pmnsCPStructure
 let s := if solar then newSolar else oldSolar
 let first := if light then multiply s m.lightest else zero
 let d31 := if splitting then multiply s (subtract m.heavy m.lightest) else old31
 return ((first,add first s,add first d31),if mixing then w.electronWeights else earlierWeights)

-- Zero is exact. The archived positive-root routine starts above zero.
-- Verify both squared inequalities before accepting any returned interval.
def term (square weight : Rat) : Except String Band := do
 let b ← if square.num.natAbs == 0 then pure (zero,zero) else NeutrinoMeasurementRoots.sqrtRefined square
 unless !weight.blt zero && !b.1.blt zero && !b.2.blt b.1 &&
     NeutrinolessBounds.squareEnclosed b square do throw "invalid root enclosure or weight"
 return (multiply weight b.1,multiply weight b.2)

def endpoints (m w : Triple) : Except String (Band × Band) := do
 let a ← term m.1 w.1
 let b ← term m.2.1 w.2.1
 let c ← term m.2.2 w.2.2
 let floor := (subtract (subtract b.1 a.2) c.2,subtract (subtract b.2 a.1) c.1)
 unless zero.blt floor.1 do throw "middle dominance not certified"
 return (floor,(add (add a.1 b.1) c.1,add (add a.2 b.2) c.2))

def route (s l d w : Bool) : Except String (Band × Band) := do
 let (m,weights) ← inputs s l d w
 endpoints m weights

-- Integer k denotes [k,k+1) in units of 0.0001 meV.
def bin (b : Band) : Except String Nat := do
 let scale := fun (q : Rat) => q.num.toNat * 10000000 / q.den
 unless !b.1.blt zero && !b.2.blt b.1 && scale b.1 == scale b.2 do throw "unresolved bin"
 return scale b.1

def bins (v : Band × Band) : Except String (Nat × Nat) := do
 return (← bin v.1,← bin v.2)

def projected : Except String Band := do
 let x ← route true true true true
 return (x.1.1,x.2.2)

theorem matchesRegisteredBounds :
 projected = MajoranaComparisonMeasurement.predictionBounds newSolar := rfl

theorem earlierEndpoints :
 (route false false false false >>= bins) = .ok (14841,36884) := rfl

-- Keep the splitting convention explicit when comparing the normal-ordering table.
def inWindow (solar denominator : Rat) : Bool :=
 (multiply (normalize 29 1000 (by decide)) denominator).blt solar &&
 solar.blt (multiply (normalize 32 1000 (by decide)) denominator)

theorem bothConventionsPass :
 inWindow newSolar table32 = true ∧ inWindow newSolar (add table32 newSolar) = true := ⟨rfl,rfl⟩

theorem modelConventions :
 subtract NeutrinoLadder.originalMassSquares.heavy NeutrinoLadder.originalMassSquares.lightest =
   normalize 100 3 (by decide) ∧
 subtract NeutrinoLadder.originalMassSquares.heavy NeutrinoLadder.originalMassSquares.middle =
   normalize 97 3 (by decide) := ⟨rfl,rfl⟩

-- Cross products preserve the sign because both denominators are positive.
theorem denominatorDirection :
 (multiply (normalize 3 100 (by decide)) table32).blt newSolar = true ∧
 newSolar.blt (multiply (normalize 3 97 (by decide)) table32) = true ∧
 newSolar.blt (multiply (normalize 3 100 (by decide)) (add table32 newSolar)) = true :=
 ⟨rfl,rfl,rfl⟩

-- A strict upper limit exactly at an endpoint needs separate treatment.
def reach (v : Band × Band) (limit : Rat) : String :=
 if limit.blt v.1.1 then "below"
 else if v.2.2.blt limit then "above"
 else if v.1.2.blt limit && limit.blt v.2.1 then "inside"
 else "boundary or unresolved"
theorem endpoints0001 : (route false false false true >>= bins) = .ok (17677,38552) := rfl

theorem endpoints0010 : (route false false true false >>= bins) = .ok (14921,36804) := rfl

theorem endpoints0011 : (route false false true true >>= bins) = .ok (17753,38475) := rfl

theorem endpoints0100 : (route false true false false >>= bins) = .ok (4916,47611) := rfl

theorem endpoints0101 : (route false true false true >>= bins) = .ok (8168,48933) := rfl

theorem endpoints0110 : (route false true true false >>= bins) = .ok (4997,47530) := rfl

theorem endpoints0111 : (route false true true true >>= bins) = .ok (8244,48856) := rfl

theorem endpoints1000 : (route true false false false >>= bins) = .ok (14962,37006) := rfl

theorem endpoints1001 : (route true false false true >>= bins) = .ok (17809,38684) := rfl

theorem endpoints1010 : (route true false true false >>= bins) = .ok (14992,36977) := rfl

theorem endpoints1011 : (route true false true true >>= bins) = .ok (17837,38656) := rfl

theorem endpoints1100 : (route true true false false >>= bins) = .ok (4991,47783) := rfl

theorem endpoints1101 : (route true true false true >>= bins) = .ok (8255,49114) := rfl

theorem endpoints1110 : (route true true true false >>= bins) = .ok (5020,47754) := rfl

theorem endpoints1111 : (route true true true true >>= bins) = .ok (8283,49086) := rfl

end SFT.Physics.HistoricalMajorana
