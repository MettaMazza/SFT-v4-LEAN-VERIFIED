import SFT.Physics.PMNSSupport
namespace SFT.Physics.PMNSWitnesses
open PMNSSupport
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def tripleCheck : Bool :=
 match squaredSupport with
 | .error _ => false
 | .ok s => decide (s.atmospheric.num=1) && s.atmospheric.den==2 && decide (s.solar.num=1) && s.solar.den==3 && decide (s.reactor.num=1) && s.reactor.den==48

def nonemptyCheck : Bool :=
 match squaredSupport with
 | .error _ => false
 | .ok s => decide (0<s.reactor.num) && decide (s.reactor.num<Int.ofNat s.reactor.den)

def towerCheck : Bool :=
 match (do
  let b ← AlphaCovers.binaryCount
  let c ← FoldFirstReturn.generatorPeriod
  AlphaCovers.positivePower (.integer (.ofNat b)) (.integer (.ofNat c))) with
 | .error _ => false
 | .ok n => n==8

theorem triplePass : tripleCheck=true := by unfold tripleCheck;rw [sourceAssembly];rfl
theorem nonemptyPass : nonemptyCheck=true := by unfold nonemptyCheck;rw [sourceAssembly];rfl
theorem towerPass : towerCheck=true := by
 unfold towerCheck
 rw [AlphaCovers.binaryCountTwo,FoldFirstReturn.generatorPeriodThree]
 rfl

def witnesses : List Witness := [⟨"triple","The three exact support parts reconstruct without target access.",tripleCheck⟩,⟨"nonempty-reactor","The reactor carrier is a strict positive part of the One.",nonemptyCheck⟩,⟨"tower","Complete binary support at generator depth is eight.",towerCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (tripleCheck && (nonemptyCheck && (towerCheck && true)))=true
 rw [triplePass,nonemptyPass,towerPass];rfl
end SFT.Physics.PMNSWitnesses
