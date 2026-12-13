import SFT.Chemistry.ComponentExchange
namespace SFT.Chemistry.ElectrodeReactionRate
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Foundation.ExactOperations SFT.Chemistry.DihedralTorsion
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure ElectrodeEventLedger where
 reaction : HeldLabel
 interface : HeldLabel
 condition : HeldLabel
 potentialOrientation : HeldLabel
 forwardEvents : PositiveCount
 reverseEvents : PositiveCount
 resourceIntervals : PositiveCount

theorem ElectrodeEventLedger.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : ElectrodeEventLedger.mk x0 x1 x2 x3 x4 x5 x6 = ElectrodeEventLedger.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem ElectrodeEventLedger.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : ElectrodeEventLedger.mk x0 x1 x2 x3 x4 x5 x6 = ElectrodeEventLedger.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact ElectrodeEventLedger.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

set_option genInjectivity false in
structure ElectrodeRate where
 direction : HeldLabel
 netEventRate : Height
 completeEventRate : Ratio
 ledger : ElectrodeEventLedger

theorem ElectrodeRate.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : ElectrodeRate.mk x0 x1 x2 x3 = ElectrodeRate.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem ElectrodeRate.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : ElectrodeRate.mk x0 x1 x2 x3 = ElectrodeRate.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact ElectrodeRate.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def makeLedger (reaction interface condition orientation : HeldLabel) (forward reverse intervals : CountInput) : Except String ElectrodeEventLedger := do
 if !Text.equal reaction.family "electrode-reaction" || !Text.equal interface.family "electrode-interface" ||
  !Text.equal condition.family "electrochemical-condition" || !Text.equal orientation.family "potential-orientation" then
  throw "reaction/interface/condition/potential custody required"
 let readCount := fun c=>match c with
  | CountInput.count n => Except.ok n
  | .other => Except.error "rate ledger uses positive exact counts"
 pure ⟨reaction,interface,condition,orientation,← readCount forward,← readCount reverse,← readCount intervals⟩
def electrodeRate (row : ElectrodeEventLedger) : ElectrodeRate :=
 let f := row.forwardEvents
 let r := row.reverseEvents
 let t := row.resourceIntervals
 let (direction,net) : HeldLabel×Height := if h : f.value=r.value then
   (⟨"reaction-rate-direction","balanced",rfl,rfl⟩,Height.emptyOne)
  else if higher : r.value<f.value then
   (⟨"reaction-rate-direction","forward",rfl,rfl⟩,Height.ratio ⟨⟨f.value-r.value,SFT.Foundation.ExactCast.subtractPositive _ _ higher⟩,t⟩)
  else
   (⟨"reaction-rate-direction","reverse",rfl,rfl⟩,Height.ratio ⟨⟨r.value-f.value,SFT.Foundation.ExactCast.subtractPositive _ _ (Nat.lt_of_le_of_ne (Nat.le_of_not_lt higher) h)⟩,t⟩)
 ⟨direction,net,⟨⟨f.value+r.value,Nat.add_pos_left f.positive _⟩,t⟩,row⟩
def exampleLedger (f r : Nat) : Except String ElectrodeEventLedger := do
 makeLedger (← heldLabel "electrode-reaction" "r") (← heldLabel "electrode-interface" "i")
  (← heldLabel "electrochemical-condition" "c") (← heldLabel "potential-orientation" "held")
  (.count (← count f)) (.count (← count r)) (.count (← count 2))
def witnesses : Except String (List Bool) := do
 let fractionEquals := fun (height : Height) (n d : Nat) => match height with
  | .ratio r => r.numerator.value*d == n*r.denominator.value
  | .emptyOne | .otherEmptyOne _ | .invalid => false
 let a := electrodeRate (← exampleLedger 5 1)
 let b := electrodeRate (← exampleLedger 1 5)
 let c := electrodeRate (← exampleLedger 3 3)
 let d := electrodeRate (← exampleLedger 6 1)
 pure [Text.equal a.direction.label "forward",Text.equal b.direction.label "reverse",
  fractionEquals a.netEventRate 2 1,equalHeight c.netEventRate .emptyOne,
  fractionEquals (.ratio a.completeEventRate) 3 1,Text.equal a.ledger.reaction.label "r",
  Text.equal a.ledger.condition.label "c",fractionEquals d.netEventRate 5 2]
theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ElectrodeReactionRate
