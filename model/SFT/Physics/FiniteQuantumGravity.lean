import SFT.Physics.FiniteLoopProofs
import SFT.Physics.SymmetricSourceConservation
import SFT.Physics.HorizonInformation
import SFT.Physics.LatticeOperator
namespace SFT.Physics.FiniteQuantumGravity
open LeptonIntervals VacuumLedgerProofs GeneratorOperations
open SFT.Mathematics.LimitComputations (equalRat)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def one : Rat := normalize 1 1 (by decide)
def half : Rat := normalize 1 2 (by decide)
def emptyOne : List String := ["empty-One"]
def positiveTakeWhole (whole part : CountInput) : Except String Int :=
 match whole with
 | .boolean _ => .error "positive whole take requires an ordered positive pair"
 | .integer w => match part with
  | .boolean _ => .error "positive whole take requires an ordered positive pair"
  | .integer p => if w≤p || p<1 then .error "positive whole take requires an ordered positive pair" else .ok (w-p)
def finiteLoopSum (depth : CountInput) : Except String Rat := do
 let n ← LatticeOperator.positiveCount depth "finite loop support requires positive depth"
 let pair ← FiniteLoop.appendTerms (wholeRatio 2) (n-1) half half
 pure pair.1
def doubleSupport : Nat → Nat → Nat
 | 0,support => support
 | n+1,support => doubleSupport n (support+support)
set_option genInjectivity false in
structure Model where
 carrier : String
 depth : Nat
 spatialDirections : Nat
 coordinateCount : Nat
 symmetricRank : Nat
 symmetricSlots : Nat
 conservationConstraints : Nat
 coordinateShiftRedundancies : Nat
 physicalPolarizations : Int
 massRecord : List String
 causalAdvance : Rat
 quantumSupport : Nat
 distanceFloor : Rat
 loopSum : Rat
 horizonAreaCells : Nat
 horizonRecords : Rat
 horizonQuarterLaw : Bool
 extraSpatialDirectionRecord : List String
 completedInfinityUsed : Bool

theorem Model.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18} (h : Model.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 = Model.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 ∧ x18 = y18 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Model.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18} : Model.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 = Model.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 ∧ x18 = y18 := by
  constructor
  · exact Model.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18⟩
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
    cases h15
    cases h16
    cases h17
    cases h18
    rfl

def finiteQuantumGravityModel (depth : CountInput) : Except String Model := do
 let n ← LatticeOperator.positiveCount depth "finite quantum-gravity depth must be positive"
 let spatialDirections := 3
 let timeDirections := 1
 let coordinateCount := spatialDirections+timeDirections
 let symmetricRank := 2
 let slots := coordinateCount*(coordinateCount+1)/2
 let after ← positiveTakeWhole (.integer (.ofNat slots)) (.integer (.ofNat coordinateCount))
 let polarizations ← positiveTakeWhole (.integer after) (.integer (.ofNat coordinateCount))
 let support := doubleSupport n 1
 let floor ← LeptonRatios.divide one (wholeRatio support)
 let records ← LeptonRatios.divide (wholeRatio support) (wholeRatio 4)
 let loops ← finiteLoopSum depth
 pure ⟨"single-finite-Fold-lattice",n,spatialDirections,coordinateCount,symmetricRank,slots,
  coordinateCount,coordinateCount,polarizations,emptyOne,one,support,floor,loops,support,records,
  equalRat (multiply records (wholeRatio 4)) (wholeRatio support),emptyOne,false⟩
def sameRecords : List String → List String → Bool
 | [],[] => true
 | a::as,b::bs => SFT.Host.Text.equal a b && sameRecords as bs
 | [],_::_ => false
 | _::_,[] => false
def successorPreservesModel (depth : CountInput) : Except String Bool := do
 let current ← finiteQuantumGravityModel depth
 let successor ← finiteQuantumGravityModel (.integer (.ofNat (current.depth+1)))
 pure (SFT.Host.Text.equal current.carrier successor.carrier &&
  (current.spatialDirections==successor.spatialDirections && successor.spatialDirections==3) &&
  (current.symmetricRank==successor.symmetricRank && successor.symmetricRank==2) &&
  (SFT.Mathematics.LimitComputations.equalInt current.physicalPolarizations successor.physicalPolarizations && SFT.Mathematics.LimitComputations.equalInt successor.physicalPolarizations 2) &&
  (sameRecords current.massRecord successor.massRecord && sameRecords successor.massRecord emptyOne) &&
  (equalRat current.causalAdvance successor.causalAdvance && equalRat successor.causalAdvance one) &&
  successor.quantumSupport==2*current.quantumSupport && successor.distanceFloor.blt current.distanceFloor &&
  zero.blt successor.distanceFloor && current.loopSum.blt successor.loopSum && successor.loopSum.blt one &&
  successor.horizonQuarterLaw && !successor.completedInfinityUsed)

theorem originalRankReduction :
 (do let after ← positiveTakeWhole (.integer 10) (.integer 4)
     positiveTakeWhole (.integer after) (.integer 4))=.ok 2 := rfl
theorem originalSymmetricSlots : 4*(4+1)/2=SymmetricSourceConservation.symmetricSlots.length := rfl
theorem originalDoubleSupport (depth support : Nat) : doubleSupport depth support=support*2^depth := by
 induction depth generalizing support with
 | zero => exact (Nat.mul_one support).symm
 | succ n ih =>
  change doubleSupport n (support+support)=_
  rw [ih,Nat.pow_succ]
  have twice : support+support=support*2 := (Nat.mul_two support).symm
  rw [twice,SFT.Foundation.FractionReduction.mulAssoc,Nat.mul_comm 2 (2^n)]
theorem originalSupportAtDepth (depth : Nat) : doubleSupport depth 1=2^depth :=
 (originalDoubleSupport depth 1).trans (Nat.one_mul _)
theorem originalSupportSuccessor (depth : Nat) : doubleSupport (depth+1) 1=2*doubleSupport depth 1 := by
 rw [originalSupportAtDepth,originalSupportAtDepth,Nat.pow_succ,Nat.mul_comm]
open SFT.Mathematics.DyadicClosure in
theorem originalFiniteLoop (n : Nat) : finiteLoopSum (.integer (.ofNat (n+1)))=
 .ok (natRatio (total (weights (n+1))) (2^(n+1)) (Nat.pow_pos (by decide))) := by
 unfold finiteLoopSum LatticeOperator.positiveCount
 dsimp only
 rw [if_pos (Nat.zero_lt_succ n)]
 change (do let pair ← FiniteLoop.appendTerms (wholeRatio 2) n half half; pure pair.1)=_
 rw [show half=(⟨1,2,by decide,by decide⟩ : Rat) from rfl,FiniteLoopProofs.completeLoopState]
 rfl
theorem originalDepthOne : finiteQuantumGravityModel (.integer 1)=
 .ok ⟨"single-finite-Fold-lattice",1,3,4,2,10,4,4,2,emptyOne,one,2,half,half,2,half,true,emptyOne,false⟩ := rfl
end SFT.Physics.FiniteQuantumGravity
