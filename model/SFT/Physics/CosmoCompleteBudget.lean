import SFT.Physics.CosmicRatios
import SFT.Physics.LeptonIntervals
namespace SFT.Physics.CosmoCompleteBudget
set_option maxRecDepth 20000
open AlphaCovers GeneratorOperations FoldFirstReturn AlphaBlocks LeptonIntervals

set_option genInjectivity false in
structure Budget where
 depth : Nat
 support : Nat
 pinned : Nat
 free : Nat
 matter : Rat
 vacuum : Rat
 baryonWithinMatter : Rat
 darkWithinMatter : Rat
 baryon : Rat
 coldDark : Rat

theorem Budget.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Budget.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Budget.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Budget.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Budget.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Budget.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact Budget.mk.inj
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


def cosmicBudgetStructure : Except String Budget := do
 let binary ← binaryCount
 let generator ← generatorPeriod
 let blocks ← fineStructureBlocks
 let depth := blocks.down
 let support ← positivePower (.integer (.ofNat binary)) (.integer (.ofNat depth))
 if positive : 0 < support then
  let pinned := binary*depth
  let free := support-pinned
  let matter := normalize (.ofNat pinned) support positive
  let vacuum := normalize (.ofNat free) support positive
  let baryonWithin := normalize (.ofNat depth) support positive
  let darkWithin := normalize (.ofNat (generator^generator)) support positive
  .ok ⟨depth,support,pinned,free,matter,vacuum,baryonWithin,darkWithin,
       multiply matter baryonWithin,multiply matter darkWithin⟩
 else .error "positive power must retain positive support"

def pair (q : Rat) := (q.num,q.den)
def record (b : Budget) := (b.depth,b.support,b.pinned,b.free,
 pair b.matter,pair b.vacuum,pair b.baryonWithinMatter,pair b.darkWithinMatter,pair b.baryon,pair b.coldDark)

theorem exactTenFields : cosmicBudgetStructure.map record =
 .ok (5,32,10,22,(5,16),(11,16),(5,32),(27,32),(25,512),(135,512)) := rfl

theorem supportPartition : cosmicBudgetStructure.map (fun b => decide (b.pinned+b.free=b.support)) = .ok true := rfl

def globalClosure : Bool := match cosmicBudgetStructure with
 | .error _ => false
 | .ok b => add b.matter b.vacuum == normalize 1 1 (by decide)
def matterClosure : Bool := match cosmicBudgetStructure with
 | .error _ => false
 | .ok b => add b.baryon b.coldDark == b.matter

theorem globalClosurePassed : globalClosure=true := rfl
theorem matterClosurePassed : matterClosure=true := rfl

def boundaryPairs : Nat → Nat
 | 0 => 0
 | n+1 => boundaryPairs n+2

theorem boundaryPairsExactly (n : Nat) : boundaryPairs n=2*n := by
 induction n with
 | zero => rfl
 | succ n ih =>
  change boundaryPairs n+2=2*n+2
  exact congrArg (fun k => k+2) ih

theorem completeBoundaryCount : boundaryPairs 5=10 := rfl

theorem inheritedWithinMatter : cosmicBudgetStructure.map (fun b => (pair b.baryonWithinMatter,pair b.darkWithinMatter)) =
 CosmicRatios.darkBaryonStructure.map (fun b => ((Int.ofNat b.baryonShare.numerator,b.baryonShare.denominator),(Int.ofNat b.darkShare.numerator,b.darkShare.denominator))) := rfl

end SFT.Physics.CosmoCompleteBudget
