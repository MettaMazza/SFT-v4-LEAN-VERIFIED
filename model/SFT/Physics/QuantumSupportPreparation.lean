import SFT.Physics.SpinStatisticsCondensation
import SFT.Physics.QuantumPhysicalNoSignalling
namespace SFT.Physics.QuantumSupportPreparation
open LeptonIntervals VacuumLedgerProofs GeneratorOperations SpinStatisticsCondensation
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
abbrev Word := List String
def held : String := "held"
def returned : String := "returned"
def words : Nat → List Word
 | 0 => [[]]
 | n+1 => [held,returned].flatMap (fun label => (words n).map (List.cons label))
def binaryWords (depth : CountInput) : Except String (List Word) := do
 pure (words (← positiveWhole depth "binary depth"))
set_option genInjectivity false in
structure Preparation where
 branchCount : Nat
 depth : Nat
 trace : List Nat
 branchUnit : Rat

theorem Preparation.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Preparation.mk x0 x1 x2 x3 = Preparation.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Preparation.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Preparation.mk x0 x1 x2 x3 = Preparation.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Preparation.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def preparationDepth (branchCount : CountInput) : Except String Preparation := do
 let target ← positiveWhole branchCount "branch count"
 let d := AlphaCovers.coverDepth target
 if target<2 || 2^d != target then
  throw "binary measurement depth requires a complete nontrivial power-of-two preparation"
 let unit ← LeptonRatios.divide (wholeRatio 1) (wholeRatio target)
 pure ⟨target,d,(List.range d).map (fun i => 2^(i+1)),unit⟩
set_option genInjectivity false in
structure Partition where
 depth : Nat
 branchCount : Nat
 branchUnit : Rat
 classSizes : List Nat
 classWeights : List Rat
 weightsSumToOne : Bool
 maximalResolution : Bool

theorem Partition.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Partition.mk x0 x1 x2 x3 x4 x5 x6 = Partition.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Partition.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Partition.mk x0 x1 x2 x3 x4 x5 x6 = Partition.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Partition.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def measurementPartition (depth : CountInput) (classSizes : List CountInput) : Except String Partition := do
 let ws ← binaryWords depth
 let sizes ← classSizes.mapM (fun v => positiveWhole v "measurement class size")
 if sizes.foldl Nat.add 0 != ws.length then
  throw "measurement classes must partition complete prepared support"
 let weights ← sizes.mapM (fun n => LeptonRatios.divide (wholeRatio n) (wholeRatio ws.length))
 let preparation ← preparationDepth (.integer (.ofNat ws.length))
 let unit ← LeptonRatios.divide (wholeRatio 1) (wholeRatio ws.length)
 pure ⟨preparation.depth,ws.length,unit,sizes,weights,
  VelocityComposition.ratEqual (weights.foldl add zero) (wholeRatio 1),sizes.all (fun n => n==1)⟩
def walshPhase (point mode : Word) : Except String String := do
 if point.length != mode.length || point.isEmpty then
  throw "Walsh phase requires equal nonempty binary words"
 let flips := ((point.zip mode).filter (fun (a,b) => a==returned && b==returned)).length
 pure (if flips%2==0 then held else returned)
def imbalance (heldCount returnedCount : Nat) : Option Nat :=
 if heldCount==returnedCount then none
 else some (if heldCount>returnedCount then heldCount-returnedCount else returnedCount-heldCount)
def magnitude : Option Nat → Nat
 | none => 0
 | some n => n
theorem originalEightBranchPreparation : preparationDepth (.integer 8)=.ok ⟨8,3,[2,4,8],normalize 1 8 (by decide)⟩ := rfl
theorem originalNontrivialGuard : preparationDepth (.integer 1)=.error "binary measurement depth requires a complete nontrivial power-of-two preparation" := rfl
theorem originalNonDyadicGuard : preparationDepth (.integer 6)=.error "binary measurement depth requires a complete nontrivial power-of-two preparation" := rfl
end SFT.Physics.QuantumSupportPreparation
