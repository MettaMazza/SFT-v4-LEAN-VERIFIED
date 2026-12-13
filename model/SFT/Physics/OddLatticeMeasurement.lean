import SFT.Physics.OddLatticeAllRegion
namespace SFT.Physics.OddLatticeMeasurement
open LeptonIntervals GeneratorOperations
set_option maxHeartbeats 100000000
set_option maxRecDepth 100000
def legacyFold (part : Rat) : Except String Rat := do
 let one := normalize 1 1 (by decide)
 if !zero.blt part || one.blt part then throw "legacy replication requires an exact positive part"
 let doubled := add part part
 pure (if one.blt doubled then subtract doubled one else doubled)
def observationCount : CountInput → Except String Nat
 | .integer (.ofNat (n+1)) => .ok (n+1)
 | .integer (.ofNat 0) | .integer (.negSucc _) | .boolean _ => .error "released observation inputs must be positive whole counts"
def independentObservation (memberCount stepCount regionCount : CountInput) : Except String (List Nat) := do
 let n ← observationCount memberCount
 let steps ← observationCount stepCount
 let r ← observationCount regionCount
 if h : 0<n then
  let initial := (List.range n).map (fun i => normalize (.ofNat (i+1)) n h)
  let points ← (List.range steps).foldlM (fun points _ => points.mapM legacyFold) initial
  let labels := points.map (fun p => let q := p.num.toNat*r/p.den; if q==r then 1 else q+1)
  pure ((List.range r).map (fun i => (labels.filter (fun label => label==i+1)).length))
 else throw "released observation inputs must be positive whole counts"
set_option genInjectivity false in
structure Analysis where
 memberCount : Int
 stepCount : Int
 regionCount : Int
 completeRecurrenceVector : List Nat
 firstStepVector : List Nat
 depthInvariant : Bool
 allRegionsOccupied : Bool
 completeMemberTotalRetained : Bool
 exactBalanceSpanIsOne : Bool
 legacyAcceptanceRulePassed : Bool

theorem Analysis.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Analysis.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact Analysis.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    rfl

def exactMeasurementAnalysis (members steps regions : Int) : Except String Analysis := do
 let vector ← independentObservation (.integer members) (.integer steps) (.integer regions)
 let first ← independentObservation (.integer members) (.integer 1) (.integer regions)
 match vector with
 | [] => throw "ValueError"
 | a::tail =>
  let occupied := vector.all (fun n => 1≤n)
  pure ⟨members,steps,regions,vector,first,vector==first,occupied,
   decide (Int.ofNat (vector.foldl (·+·) 0)=members),
   tail.foldl Nat.max a == tail.foldl Nat.min a + 1,occupied⟩
end SFT.Physics.OddLatticeMeasurement
