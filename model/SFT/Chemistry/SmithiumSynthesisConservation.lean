import SFT.Chemistry.Smithium
import SFT.Foundation.CommonRefinement
import SFT.Foundation.ExactCast
import SFT.Mathematics.OrbitCyclotomic
namespace SFT.Chemistry.SmithiumSynthesisConservation
open SFT.Foundation
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def protonCount : Nat := 126
def neutronCount : Nat := 184
def massCount : Nat := 310
abbrev Partition := Nat × Nat × Nat × Nat

def entrance (z n : Nat) : Partition := (z,n,protonCount-z,neutronCount-n)
def positiveEntrancePartitions : List Partition :=
 (List.range (protonCount-1)).flatMap fun i =>
 (List.range (neutronCount-1)).map fun j => entrance (i+1) (j+1)

theorem predecessorCoordinate : Smithium.smithiumRecord =
 .ok ⟨protonCount,neutronCount,massCount,[(8,1,2),(5,5,6)],8,[2,3,4,5,6,7,8]⟩ := Smithium.exactRecord

theorem protonConservation (z n : Nat) (hz : z ≤ protonCount) :
 (entrance z n).1 + (entrance z n).2.2.1 = protonCount := by
 change z + (protonCount-z) = protonCount
 rw [Nat.add_comm]
 exact FractionReduction.subtractAdd _ _ hz

theorem neutronConservation (z n : Nat) (hn : n ≤ neutronCount) :
 (entrance z n).2.1 + (entrance z n).2.2.2 = neutronCount := by
 change n + (neutronCount-n) = neutronCount
 rw [Nat.add_comm]
 exact FractionReduction.subtractAdd _ _ hn

theorem massConservation (z n : Nat) (hz : z ≤ protonCount) (hn : n ≤ neutronCount) :
 ((entrance z n).1 + (entrance z n).2.2.1) +
 ((entrance z n).2.1 + (entrance z n).2.2.2) = massCount := by
 rw [protonConservation z n hz,neutronConservation z n hn]
 rfl

theorem positiveComplement (z n : Nat) (hz : z < protonCount) (hn : n < neutronCount) :
 0 < (entrance z n).2.2.1 ∧ 0 < (entrance z n).2.2.2 :=
 ⟨ExactCast.subtractPositive _ _ hz,ExactCast.subtractPositive _ _ hn⟩

theorem generatedEntrance (i j : Nat) (hi : i < 125) (hj : j < 183) :
 entrance (i+1) (j+1) ∈ positiveEntrancePartitions := by
 apply CommonRefinement.memFlatMap _ _ i _ ((SFT.Mathematics.OrbitCyclotomic.rangeMember _ _).mpr hi)
 exact Count.TraceDerivation.memMap _ j _ ((SFT.Mathematics.OrbitCyclotomic.rangeMember _ _).mpr hj)

theorem firstPartition : positiveEntrancePartitions.head? = some (1,1,125,183) := rfl

theorem distinctEntrances (z n z' n' : Nat) (h : entrance z n = entrance z' n') :
 z=z' ∧ n=n' := ⟨congrArg Prod.fst h,congrArg (fun p : Partition => p.2.1) h⟩

theorem completePositivePair (z n : Nat) (hz : 0<z) (hz' : z<protonCount)
 (hn : 0<n) (hn' : n<neutronCount) : entrance z n ∈ positiveEntrancePartitions := by
 cases z with
 | zero => cases hz
 | succ i =>
   cases n with
   | zero => cases hn
   | succ j => exact generatedEntrance i j (Nat.lt_of_succ_lt_succ hz') (Nat.lt_of_succ_lt_succ hn')

theorem rowLength (i : Nat) :
 ((List.range (neutronCount-1)).map (fun j => entrance (i+1) (j+1))).length = 183 :=
 (CommonRefinement.mapLength _ _).trans rfl

theorem entranceRowsLength (indices : List Nat) :
 (indices.flatMap (fun i => (List.range (neutronCount-1)).map (fun j => entrance (i+1) (j+1)))).length = indices.length*183 := by
 induction indices with
 | nil => rfl
 | cons i is ih =>
   change (((List.range (neutronCount-1)).map (fun j => entrance (i+1) (j+1))) ++
     is.flatMap (fun i => (List.range (neutronCount-1)).map (fun j => entrance (i+1) (j+1)))).length = _
   rw [CommonRefinement.appendLength,rowLength,ih]
   change 183 + is.length*183 = (is.length+1)*183
   rw [Nat.succ_mul,Nat.add_comm]

theorem exactCardinality : positiveEntrancePartitions.length = 22875 :=
 (entranceRowsLength (List.range (protonCount-1))).trans rfl

theorem everyGeneratedHasOrigins (p : Partition) (h : p ∈ positiveEntrancePartitions) :
 ∃ i j, i<125 ∧ j<183 ∧ entrance (i+1) (j+1) = p := by
 obtain ⟨i,hi,row⟩ := CommonRefinement.memFlatMapOrigin _ _ p h
 obtain ⟨j,hj,eq⟩ := Count.TraceDerivation.memMapPreimage _ _ _ row
 exact ⟨i,j,(SFT.Mathematics.OrbitCyclotomic.rangeMember _ _).mp hi,
   (SFT.Mathematics.OrbitCyclotomic.rangeMember _ _).mp hj,eq⟩

theorem allGeneratedConserve (p : Partition) (h : p ∈ positiveEntrancePartitions) :
 p.1+p.2.2.1 = protonCount ∧ p.2.1+p.2.2.2 = neutronCount ∧
 (p.1+p.2.2.1)+(p.2.1+p.2.2.2) = massCount := by
 obtain ⟨i,j,hi,hj,eq⟩ := everyGeneratedHasOrigins p h
 cases eq
 have zi : i+1 ≤ protonCount := Nat.le_of_lt (Nat.succ_lt_succ hi)
 have nj : j+1 ≤ neutronCount := Nat.le_of_lt (Nat.succ_lt_succ hj)
 exact ⟨protonConservation _ _ zi,neutronConservation _ _ nj,massConservation _ _ zi nj⟩

theorem allGeneratedPositive (p : Partition) (h : p ∈ positiveEntrancePartitions) :
 0<p.1 ∧ 0<p.2.1 ∧ 0<p.2.2.1 ∧ 0<p.2.2.2 := by
 obtain ⟨i,j,hi,hj,eq⟩ := everyGeneratedHasOrigins p h
 cases eq
 exact ⟨Nat.zero_lt_succ i,Nat.zero_lt_succ j,
   positiveComplement (i+1) (j+1) (Nat.succ_lt_succ hi) (Nat.succ_lt_succ hj)⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 100000000 in
theorem lastPartition : positiveEntrancePartitions.getLast? = some (125,183,1,1) := by decide
end SFT.Chemistry.SmithiumSynthesisConservation
