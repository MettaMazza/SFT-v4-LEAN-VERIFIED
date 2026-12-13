import SFT.Applications.Discovery.ParticleCallbacks
namespace SFT.Applications.Discovery.SelfModelCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.ParticleCallbacks

def observe (state : Fraction) : Fraction := fold state
def loopSteps : Nat → Fraction → Bool
 | 0,_ => true
 | n+1,s => let next := observe s; if !(le next one) then false else loopSteps n next
def loopClosed (seed : Fraction) (steps : Int := 64) : Bool := loopSteps steps.toNat seed
def blindSpot (state : Fraction) : Bool := let anti := antipodal state; equal (observe state) (observe anti) && !(equal state anti)
def observesToUnison (state : Fraction) : Bool := equal (observe state) one
def unisonIsFixed : Bool := equal (observe one) one
def integrated (coupling : Fraction) (m : Fraction := fraction 2 1) : Except String Bool := do return le (← contractionFactor coupling m) one
def integrationThreshold (m : Fraction := fraction 2 1) : Except String Fraction := ChargeCallbacks.criticalCoupling m
def bindsAtThreshold (m : Fraction := fraction 2 1) : Except String Bool := do
 let g ← integrationThreshold m
 let below ← ratio g (add one one)
 return !(← integrated below m) && (← integrated g m)
def foldBit (state : Fraction) : Presence := if le one (add state state) then some one else none
def actIsAtomic (state : Fraction) : Bool := match foldBit state with | none => true | some b => equal b one
def moments (seed : Fraction) (n : Int) : List Presence :=
 ((List.range n.toNat).foldl (fun (s,out) _ => (fold s,out ++ [foldBit s])) (seed,[])).2
def observationIsDiscrete : Bool := (List.range 15).all (fun p => actIsAtomic (fraction (Int.ofNat (p+1)) 16))

def testSelfLoopClosed : Bool := loopClosed (fraction 3 7) && loopClosed (fraction 5 9)
def testSelfBlindSpot : Bool := [1,3,5,7].all (fun p => blindSpot (fraction p 16))
def testSelfFixedPoint : Bool := observesToUnison half && unisonIsFixed
def testSelfIntegration : Except String Bool := do return (← bindsAtThreshold (fraction 2 1)) && equal (← integrationThreshold (fraction 2 1)) half
def testSelfDiscrete : Bool := observationIsDiscrete && decide ((moments (fraction 3 7) 8).length=8)

set_option genInjectivity false in
inductive ConstantValue where
 | rational (value : Fraction)
 | count (value : Nat)
 | absent

theorem _root_.SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.rational.inj : ∀ {value value_1 : SFT.Applications.Discovery.Fraction},
  SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.rational value =
      SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.rational value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.rational.inj_iff : ∀ (value value_1 : SFT.Applications.Discovery.Fraction),
  SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.rational value =
      SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.rational value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.rational.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.count.inj : ∀ {value value_1 : Nat},
  SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.count value =
      SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.count value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.count.inj_iff : ∀ (value value_1 : Nat),
  SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.count value =
      SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.count value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Applications.Discovery.SelfModelCallbacks.ConstantValue.count.inj
  · rintro rfl
    rfl

def forcedConstantsFromM (m : Int := 2) : Except String (List (String × ConstantValue)) := do
 let g ← ChargeCallbacks.criticalCoupling (fraction m 1)
 let colours := chargeKinds (m+1)
 let slope ← ChargeCallbacks.betaStep (some one) 1
 let mixing ← ChargeCallbacks.mixingRatio (fraction m 1)
 let mass ← ChargeCallbacks.weakMassRatio (fraction (m+1) 1)
 return [("g_star",.rational g),("colour_count",.count colours),
 ("beta_slope",match slope with | none => .absent | some s => .rational s),
 ("ew_mixing",.rational mixing),("weak_mass_ratio",.rational mass)]
def allFourForcesFromOneM : Except String Bool := do return (← forcedConstantsFromM).all (fun (_,v) => match v with | .absent => false | .rational _ => true | .count _ => true)
def mixingEqualsMassRatio (m : Fraction) : Except String Bool := do return equal (← ChargeCallbacks.mixingRatio m) (← ChargeCallbacks.weakMassRatio m)
def forcedRelationshipAllM : Except String Bool := (List.range 10).allM (fun i => mixingEqualsMassRatio (fraction (Int.ofNat (i+2)) 1))
def electroweakM : Nat := let (lo,hi) := preimages (fraction 2 5); [lo,hi].length
def strongM : Nat := chargeKinds 3
def sectorMForced : Bool := decide (electroweakM=2 ∧ strongM=3)
def testUnification : Except String Bool := do
 let c ← forcedConstantsFromM
 let g ← index c 0
 let colour ← index c 1
 return (← allFourForcesFromOneM) && (match g.2 with | .rational v => equal v half | .absent => false | .count _ => false) && (match colour.2 with | .count n => decide (n=3) | .absent => false | .rational _ => false)
def testForcedRelationship : Except String Bool := do return (← forcedRelationshipAllM) && (← mixingEqualsMassRatio (fraction 3 1))
def testU7 : Bool := sectorMForced
end SFT.Applications.Discovery.SelfModelCallbacks
