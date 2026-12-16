import SFT.Physics.TeslaCommonModes
import SFT.Physics.WaveResonance
import SFT.Physics.ThermoFirstLaw
namespace SFT.Physics.TeslaResonantTransfer
open SFT.Foundation.ExactOperations SFT.Mathematics.FoldScalar
open GeneratorOperations (CountInput)
set_option genInjectivity false in
inductive PartInput where
 | fraction (value : Scalar)
 | other

theorem PartInput.fraction.inj {x y} (h : PartInput.fraction x = PartInput.fraction y) : x = y := by
  cases h
  rfl

theorem PartInput.fraction.inj_iff {x y} : PartInput.fraction x = PartInput.fraction y ↔ x = y :=
  ⟨PartInput.fraction.inj, congrArg PartInput.fraction⟩

def exactPositivePart : PartInput → Except String PositiveFraction
 | .fraction (.positive .forward value)=>.ok value
 | .fraction (.positive .counter _)=>.error "transfer carriers must be exact and positive"
 | .fraction .emptyOne=>.error "transfer carriers must be exact and positive"
 | .other=>.error "transfer carriers must be exact and positive"
set_option genInjectivity false in
structure Ledger where
 input : PositiveFraction
 cavity : PositiveFraction
 delivered : PositiveFraction
 loss : PositiveFraction
 reconstructed : PositiveFraction

theorem Ledger.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Ledger.mk x0 x1 x2 x3 x4 = Ledger.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Ledger.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Ledger.mk x0 x1 x2 x3 x4 = Ledger.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Ledger.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def ledger (cavity delivered loss : PositiveFraction) : Ledger :=
 let total:=sumMagnitude (sumMagnitude cavity delivered) loss
 ⟨total,cavity,delivered,loss,total⟩
def resonantTransferLedger (cavity delivered loss : PartInput) : Except String Ledger := do
 let c ← exactPositivePart cavity
 let d ← exactPositivePart delivered
 let l ← exactPositivePart loss
 pure (ledger c d l)
def connectedPathReach (input : CountInput) : Except String (List Nat) := do
 let cells ← TeslaOddQuarter.positiveCount input
 pure (SpatialStability.positiveCounts cells)
theorem positiveAccepted (value : PositiveFraction) :
 exactPositivePart (.fraction (.positive .forward value))=.ok value := rfl
theorem nonFractionRejected : exactPositivePart .other=.error "transfer carriers must be exact and positive" := rfl
theorem zeroRejected : exactPositivePart (.fraction .emptyOne)=.error "transfer carriers must be exact and positive" := rfl
theorem negativeRejected (value : PositiveFraction) : exactPositivePart (.fraction (.positive .counter value))=
 .error "transfer carriers must be exact and positive" := rfl
theorem inputReconstructed (c d l : PositiveFraction) : (ledger c d l).input=(ledger c d l).reconstructed := rfl
theorem everyDestinationRetained (c d l : PositiveFraction) :
 (ledger c d l).cavity=c ∧ (ledger c d l).delivered=d ∧ (ledger c d l).loss=l := ⟨rfl,rfl,rfl⟩
theorem exactFirstSum (c d : PositiveFraction) :
 (leftCross c d+rightCross c d)*(sumMagnitude c d).denominator=
 (sumMagnitude c d).numerator*denominator c d := sumExact c d
theorem exactCompleteSum (c d l : PositiveFraction) :
 (leftCross (sumMagnitude c d) l+rightCross (sumMagnitude c d) l)*(ledger c d l).input.denominator=
 (ledger c d l).input.numerator*denominator (sumMagnitude c d) l := sumExact (sumMagnitude c d) l
theorem inputPositive (c d l : PositiveFraction) : 0<(ledger c d l).input.numerator := (ledger c d l).input.positive
theorem acceptedPath (n : Nat) : connectedPathReach (.integer (.ofNat (n+1)))=.ok (SpatialStability.positiveCounts (n+1)) := rfl
theorem everyCellExactlyInRange (count cell : Nat) :
 cell∈SpatialStability.positiveCounts count ↔ 0<cell ∧ cell≤count := SpatialStability.positiveCountMembership count cell
theorem noRepeatedCells (count : Nat) : (SpatialStability.positiveCounts count).Nodup := SpatialStability.positiveCountUnique count
theorem exactReachCount (count : Nat) : (SpatialStability.positiveCounts count).length=count := SpatialStability.positiveCountLength count
theorem successorReach (count : Nat) : SpatialStability.positiveCounts (count+1)=SpatialStability.positiveCounts count++[count+1] := rfl
theorem phaseMatchedReturn {Driver Supported Phase : Type} (p : WaveResonance.Pair Driver Supported Phase)
 (aligned : p.driverPhase=p.supportedPhase) : WaveResonance.matchedAt p (WaveResonance.commonReturn p) :=
 WaveResonance.commonReturnMatches p aligned
theorem successorRetainsTransfer {Driver Supported Phase : Type} (p : WaveResonance.Pair Driver Supported Phase)
 (returns : List Nat) (n : Nat) : WaveResonance.transfers p (returns++[n])=
 WaveResonance.transfers p returns++[(n,p.driver,p.supported,p.driverPhase,p.supportedPhase)] :=
 WaveResonance.successorRetainsTransfers p returns n
def half : PositiveFraction := normalizePositive 1 2 (by decide) (by decide)
def third : PositiveFraction := normalizePositive 1 3 (by decide) (by decide)
def sixth : PositiveFraction := normalizePositive 1 6 (by decide) (by decide)
def quarter : PositiveFraction := normalizePositive 1 4 (by decide) (by decide)
def one : PositiveFraction := normalizePositive 1 1 (by decide) (by decide)
theorem originalReach : connectedPathReach (.integer 7)=.ok [1,2,3,4,5,6,7] := rfl
theorem originalLedgerA : (ledger half third sixth).reconstructed=one := rfl
theorem originalLedgerB : (ledger quarter half quarter).reconstructed=one := rfl
end SFT.Physics.TeslaResonantTransfer
