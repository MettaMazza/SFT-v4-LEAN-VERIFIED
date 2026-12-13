import SFT.Physics.InteractionUnification
import SFT.Physics.StrongCarrierMasslessConfinedGeneral
namespace SFT.Physics.YangMillsSingletGap
open LeptonIntervals VacuumLedgerProofs GeneratorOperations
open SFT.Mathematics.LimitComputations (equalRat)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def one : Rat := wholeRatio 1
def foldPart : FoldFirstReturn.Input → Except String Rat
 | .nonFraction => .error "Fold action requires one positive exact part of the One"
 | .fraction q => if !zero.blt q || one.blt q then
   .error "Fold action requires one positive exact part of the One"
  else .ok (InteractionUnification.foldPart q)
set_option genInjectivity false in
structure Partition where
 coupling : Rat
 gap : Rat
 complete : Bool
 gapToCoupling : Bool
 couplingToGap : Bool
 firstReturnPeriod : Nat

theorem Partition.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Partition.mk x0 x1 x2 x3 x4 x5 = Partition.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Partition.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Partition.mk x0 x1 x2 x3 x4 x5 = Partition.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Partition.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def strongGapPartition : Except String Partition := do
 let table ← InteractionUnification.baseSectorTable (.integer 3)
 let gapFold ← foldPart (.fraction table.massShortfall)
 let couplingFold ← foldPart (.fraction table.coupling)
 pure ⟨table.coupling,table.massShortfall,equalRat (add table.coupling table.massShortfall) one,
 equalRat gapFold table.coupling,equalRat couplingFold table.massShortfall,2⟩
set_option genInjectivity false in
structure SingletSupport where
 leastSingletConstituents : Nat
 completeFibreConstituents : Nat
 singletSupports : List Nat
 leastSingletIsNonemptyComposite : Bool
 isolatedColourObservationRecord : List Rat
 vacuumExcitationRecord : List Rat

theorem SingletSupport.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : SingletSupport.mk x0 x1 x2 x3 x4 x5 = SingletSupport.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem SingletSupport.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : SingletSupport.mk x0 x1 x2 x3 x4 x5 = SingletSupport.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact SingletSupport.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def physicalSingletSupport : Except String SingletSupport := do
 let pair ← SectorInventory.antipodalPairCount (.integer 3)
 let fibre ← SectorInventory.singletConstituentCount (.integer 3)
 pure ⟨pair,fibre,[pair,fibre],decide (1<pair),[],[]⟩
set_option genInjectivity false in
structure Row where
 depth : Nat
 normalizedSingletGap : Rat
 confinementWork : Rat
 physicalSupport : Nat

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

def gapRows (depth : Nat) (partition : Partition) (singlet : SingletSupport) : List Row :=
 (List.range depth).map (fun i => ⟨i+1,partition.gap,multiply partition.coupling (wholeRatio (i+1)),singlet.leastSingletConstituents⟩)
def distinctGaps : List Row → Bool
 | [] => false
 | row::rows => rows.all (fun r => equalRat r.normalizedSingletGap row.normalizedSingletGap)
set_option genInjectivity false in
structure Trace where
 rows : List Row
 gap : Rat
 coupling : Rat
 allGapsPositive : Bool
 gapDepthInvariant : Bool
 workPositiveAndIncreasing : Bool
 leastPhysicalStateIsSinglet : Bool
 isolatedColourObservationRecord : List Rat
 vacuumExcitationRecord : List Rat
 localCarrierMassLabel : List Rat
 localCarrierOneSpeed : Bool
 localCarrierConfined : Bool
 localMasslessnessNotPhysicalGaplessness : Bool
 completedInfinityUsed : Bool
 fittedOrMeasuredValueUsed : Bool

theorem Trace.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14} (h : Trace.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 = Trace.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Trace.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14} : Trace.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 = Trace.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 := by
  constructor
  · exact Trace.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩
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
    cases h10
    cases h11
    cases h12
    cases h13
    cases h14
    rfl

def singletGapTrace (input : CountInput := .integer 16) : Except String Trace := do
 let depth ← match input with
  | .boolean _ => .error "positive finite depth required"
  | .integer (.negSucc _) => .error "positive finite depth required"
  | .integer (.ofNat 0) => .error "positive finite depth required"
  | .integer (.ofNat (n+1)) => .ok (n+1)
 let partition ← strongGapPartition
 let singlet ← physicalSingletSupport
 let tube ← StrongCarrierMasslessConfined.confiningTubeTrace (.integer (.ofNat (max 2 depth)))
 let localTrace ← StrongCarrierMasslessConfined.masslessCausalTrace (.integer (.ofNat (max 2 depth)))
 let rows := gapRows depth partition singlet
 pure ⟨rows,partition.gap,partition.coupling,rows.all (fun r => zero.blt r.normalizedSingletGap),
 distinctGaps rows,rows.all (fun r => zero.blt r.confinementWork) &&
 (StaticExteriorClockCertificate.successivePairs rows).all (fun p => p.1.confinementWork.blt p.2.confinementWork),
 singlet.leastSingletIsNonemptyComposite,singlet.isolatedColourObservationRecord,singlet.vacuumExcitationRecord,
 localTrace.massLabel,localTrace.allIncrementsOne,tube.isolatedColourCarrierRecord.isEmpty && tube.workStrictlyIncreases,
 localTrace.massLabel.isEmpty && singlet.leastSingletIsNonemptyComposite && zero.blt partition.gap,false,false⟩
theorem originalPartition : strongGapPartition=.ok ⟨normalize 2 3 (by decide),normalize 1 3 (by decide),true,true,true,2⟩ := rfl
theorem originalSupport : physicalSingletSupport=.ok ⟨2,3,[2,3],true,[],[]⟩ := rfl
def originalRow (k : Nat) : Row :=
 ⟨k+1,normalize 1 3 (by decide),multiply (normalize 2 3 (by decide)) (wholeRatio (k+1)),2⟩
theorem originalEveryRows (n : Nat) :
 (singletGapTrace (.integer (.ofNat (n+1)))).map Trace.rows=.ok ((List.range (n+1)).map originalRow) := by
 cases n with
 | zero => rfl
 | succ n =>
  unfold singletGapTrace
  dsimp only [Bind.bind,Except.bind]
  rw [Nat.max_eq_right (Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le n)))]
  rfl
theorem originalRowGapPositive (k : Nat) : zero.blt (originalRow k).normalizedSingletGap=true := rfl
theorem originalRowGapInvariant (k : Nat) :
 (originalRow (k+1)).normalizedSingletGap=(originalRow k).normalizedSingletGap := rfl
theorem originalRowSupport (k : Nat) : (originalRow k).physicalSupport=2 := rfl
theorem originalRowWorkPositive (k : Nat) : zero.blt (originalRow k).confinementWork=true := by
 change zero.blt (multiply (normalize 2 3 (by decide)) (wholeRatio (k+1)))=true
 rw [StrongCarrierMasslessConfinedGeneral.originalWorkRepresentation]
 exact VacuumScaleProofs.positiveNormalized _ _ (Nat.mul_pos (by decide) (Nat.zero_lt_succ _)) (by decide)
theorem originalRowWorkSuccessor (k : Nat) :
 (originalRow (k+1)).confinementWork=add (originalRow k).confinementWork (normalize 2 3 (by decide)) :=
 StrongCarrierMasslessConfinedGeneral.originalConfinementSuccessor k
theorem originalRowWorkIncreases (k : Nat) :
 (originalRow k).confinementWork.blt (originalRow (k+1)).confinementWork=true :=
 StrongCarrierMasslessConfinedGeneral.originalWorkStrictlyIncreases k
theorem originalEveryEmptyBoundary (n : Nat) :
 (singletGapTrace (.integer (.ofNat (n+1)))).map (fun t =>
 (t.isolatedColourObservationRecord,t.vacuumExcitationRecord,t.localCarrierMassLabel,t.leastPhysicalStateIsSinglet,
 t.localMasslessnessNotPhysicalGaplessness,t.completedInfinityUsed,t.fittedOrMeasuredValueUsed))=
 .ok ([],[],[],true,true,false,false) := by
 cases n with
 | zero => rfl
 | succ n =>
  unfold singletGapTrace
  dsimp only [Bind.bind,Except.bind]
  rw [Nat.max_eq_right (Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le n)))]
  rfl
end SFT.Physics.YangMillsSingletGap
