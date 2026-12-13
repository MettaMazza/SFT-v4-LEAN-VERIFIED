import SFT.Chemistry.SmithiumSpectroscopicClasses
namespace SFT.Chemistry.SmithiumSeparation
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000

def oxidationStates : List Nat := SmithiumIonLadder.ionLadder.map SmithiumIonLadder.Row.positiveOxidationCount
-- Enumerating each head against its remaining suffix is exactly the source's indexed slice.
def pairwise : List Nat → List (Nat × Nat)
 | [] => []
 | a::rest => rest.map (fun b => (a,b)) ++ pairwise rest
set_option genInjectivity false in
structure Record where
 nuclearIdentity : Nat × Nat × Nat
 oxidationStates : List Nat
 pairwiseStateDistinctions : List (Nat × Nat)
 pairwiseCount : Nat
 apparatusEfficiency : String

theorem Record.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Record.mk x0 x1 x2 x3 x4 = Record.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Record.mk x0 x1 x2 x3 x4 = Record.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def separationDistinctionRecord : Record :=
 let states := oxidationStates
 let pairs := pairwise states
 ⟨(126,184,310),states,pairs,pairs.length,"unselected-standing-measurement"⟩

theorem exactStates : oxidationStates = [2,3,4,5,6,7,8] := SmithiumIonLadder.exactCharges
theorem predecessorStates : Smithium.smithiumRecord.map Smithium.Record.predictedPositiveOxidationCounts = .ok oxidationStates := SmithiumIonLadder.predecessorChargeSequence

theorem exactPairs : separationDistinctionRecord.pairwiseStateDistinctions =
 [(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(3,4),(3,5),(3,6),(3,7),(3,8),
 (4,5),(4,6),(4,7),(4,8),(5,6),(5,7),(5,8),(6,7),(6,8),(7,8)] := rfl
theorem twentyOne : separationDistinctionRecord.pairwiseCount = 21 := rfl
theorem firstPair : separationDistinctionRecord.pairwiseStateDistinctions.head? = some (2,3) := rfl
theorem lastPair : separationDistinctionRecord.pairwiseStateDistinctions.getLast? = some (7,8) := rfl

def completePairCheck : Bool :=
 let pairs := separationDistinctionRecord.pairwiseStateDistinctions
 pairs.all (fun p => 2 ≤ p.1 && p.1 < p.2 && p.2 ≤ 8) &&
 oxidationStates.all (fun a => oxidationStates.all (fun b =>
  if a < b then pairs.count (a,b) == 1 else pairs.count (a,b) == 0))
theorem allAndOnlyDistinctPairs : completePairCheck = true := by decide

theorem initialPair : pairwise [2,3] = [(2,3)] := rfl
-- At each append stage, deletion of the new endpoint recovers all prior pairs,
-- while the new endpoint's pairs are precisely one with each earlier state.
def successorCheck (n : Nat) : Bool :=
 let old := oxidationStates.take n
 let new := oxidationStates.take (n+1)
 match (oxidationStates.drop n).head? with
 | none => false
 | some q =>
  ((pairwise new).filter (fun p => p.2 != q)) == pairwise old &&
  ((pairwise new).filter (fun p => p.2 == q)) == old.map (fun p => (p,q)) &&
  (pairwise new).length == (pairwise old).length+n

theorem everyAppendStep : ([1,2,3,4,5,6] : List Nat).all successorCheck = true := by decide
theorem triangularCounts : ([2,3,4,5,6,7] : List Nat).map (fun n => (pairwise (oxidationStates.take n)).length) = [1,3,6,10,15,21] := rfl
theorem sumOfIncrements : 1+2+3+4+5+6 = separationDistinctionRecord.pairwiseCount := rfl
theorem retainedIdentity : separationDistinctionRecord.nuclearIdentity = (126,184,310) := rfl
theorem unselectedEfficiency : separationDistinctionRecord.apparatusEfficiency = "unselected-standing-measurement" := rfl
end SFT.Chemistry.SmithiumSeparation
