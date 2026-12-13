import SFT.Chemistry.ComponentExchange
namespace SFT.Chemistry.CorrosionNetwork
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Foundation.ExactOperations SFT.Chemistry.DihedralTorsion
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure CorrosionPath where
 material : HeldLabel
 environment : HeldLabel
 reaction : HeldLabel
 direction : HeldLabel
 events : PositiveCount
 resourceIntervals : PositiveCount

theorem CorrosionPath.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : CorrosionPath.mk x0 x1 x2 x3 x4 x5 = CorrosionPath.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem CorrosionPath.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : CorrosionPath.mk x0 x1 x2 x3 x4 x5 = CorrosionPath.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact CorrosionPath.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

set_option genInjectivity false in
structure CorrosionNetworkResult where
 anodic : CorrosionPath
 cathodic : CorrosionPath
 synchronizedRate : Ratio
 excessOrientation : HeldLabel
 excessRate : Height

theorem CorrosionNetworkResult.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : CorrosionNetworkResult.mk x0 x1 x2 x3 x4 = CorrosionNetworkResult.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem CorrosionNetworkResult.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : CorrosionNetworkResult.mk x0 x1 x2 x3 x4 = CorrosionNetworkResult.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact CorrosionNetworkResult.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def makePath (material environment reaction direction : HeldLabel) (events intervals : PositiveCount) : Except String CorrosionPath := do
 if !Text.equal material.family "material" || !Text.equal environment.family "chemical-environment" ||
  !Text.equal reaction.family "corrosion-reaction" || !Text.equal direction.family "corrosion-direction" then throw "complete corrosion path custody required"
 pure ⟨material,environment,reaction,direction,events,intervals⟩
def rate (p : CorrosionPath) : PositiveFraction := normalizePositive p.events.value p.resourceIntervals.value p.events.positive p.resourceIntervals.positive
def corrosionNetwork (anodic cathodic : CorrosionPath) : Except String CorrosionNetworkResult := do
 if !equalLabel anodic.material cathodic.material || !equalLabel anodic.environment cathodic.environment ||
  !Text.equal anodic.direction.label "anodic" || !Text.equal cathodic.direction.label "cathodic" then throw "coupled anodic/cathodic paths required"
 let a := rate anodic
 let c := rate cathodic
 let synchronized := if a.numerator*c.denominator ≤ c.numerator*a.denominator then a else c
 let (side,excess) : HeldLabel×Height := if h : a.numerator*c.denominator = c.numerator*a.denominator then
   (⟨"corrosion-excess-orientation","balanced",rfl,rfl⟩,.emptyOne)
  else if higher : c.numerator*a.denominator < a.numerator*c.denominator then
   (⟨"corrosion-excess-orientation","anodic-excess",rfl,rfl⟩,.ratio (rawRatio (LeptonTake.heldRemainder a c higher)))
  else
   (⟨"corrosion-excess-orientation","cathodic-excess",rfl,rfl⟩,.ratio (rawRatio (LeptonTake.heldRemainder c a
    (Nat.lt_of_le_of_ne (Nat.le_of_not_lt higher) h))))
 pure ⟨anodic,cathodic,rawRatio synchronized,side,excess⟩
def examplePath (direction : String) (n : Nat) : Except String CorrosionPath := do
 makePath (← heldLabel "material" "iron") (← heldLabel "chemical-environment" "salt-water")
  (← heldLabel "corrosion-reaction" direction) (← heldLabel "corrosion-direction" direction) (← count n) (← count 2)
def witnesses : Except String (List Bool) := do
 let b ← corrosionNetwork (← examplePath "anodic" 4) (← examplePath "cathodic" 4)
 let a ← corrosionNetwork (← examplePath "anodic" 6) (← examplePath "cathodic" 4)
 pure [!equalLabel b.anodic.direction b.cathodic.direction,Text.equal b.anodic.material.label "iron",
  Text.equal b.anodic.environment.label "salt-water",equalHeight (.ratio b.synchronizedRate) (.ratio ⟨⟨2,by decide⟩,⟨1,by decide⟩⟩),
  equalHeight b.excessRate .emptyOne,Text.equal a.excessOrientation.label "anodic-excess",
  equalHeight a.excessRate (.ratio ⟨⟨1,by decide⟩,⟨1,by decide⟩⟩),!equalLabel b.anodic.reaction b.cathodic.reaction]
theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.CorrosionNetwork
