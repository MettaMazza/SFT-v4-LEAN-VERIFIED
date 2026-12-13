import SFT.Chemistry.ComponentExchange
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
namespace SFT.Chemistry.ElectrochemicalWork
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Foundation.ExactOperations SFT.Chemistry.DihedralTorsion
-- V3 electrochemical_work_law_v1.py: the seven stored account fields.
set_option genInjectivity false in
structure ElectrochemicalWorkAccount where
 cellIdentity : HeldLabel
 chemicalPath : HeldLabel
 electricalPath : HeldLabel
 condition : HeldLabel
 reactionOrientation : HeldLabel
 transferredCarriers : PositiveCount
 potentialSeparation : Height

theorem ElectrochemicalWorkAccount.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : ElectrochemicalWorkAccount.mk x0 x1 x2 x3 x4 x5 x6 = ElectrochemicalWorkAccount.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem ElectrochemicalWorkAccount.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : ElectrochemicalWorkAccount.mk x0 x1 x2 x3 x4 x5 x6 = ElectrochemicalWorkAccount.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact ElectrochemicalWorkAccount.mk.inj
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
structure ElectrochemicalWorkResult where
 orientation : HeldLabel
 workMagnitude : Height
 chemicalPath : HeldLabel
 electricalPath : HeldLabel
 transferredCarriers : PositiveCount
 condition : HeldLabel

theorem ElectrochemicalWorkResult.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : ElectrochemicalWorkResult.mk x0 x1 x2 x3 x4 x5 = ElectrochemicalWorkResult.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem ElectrochemicalWorkResult.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : ElectrochemicalWorkResult.mk x0 x1 x2 x3 x4 x5 = ElectrochemicalWorkResult.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact ElectrochemicalWorkResult.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def makeAccount (cell chemical electrical condition orientation : HeldLabel)
 (carriers : CountInput) (potential : Height) : Except String ElectrochemicalWorkAccount := do
 if !Text.equal cell.family "electrochemical-cell" then throw "electrochemical work requires one held cell identity"
 if !Text.equal chemical.family "chemical-reaction-path" || !Text.equal electrical.family "electrical-transfer-path" then
  throw "chemical and electrical transfer paths must both remain held"
 if !Text.equal condition.family "electrochemical-condition" then throw "electrochemical work requires one held condition"
 if !Text.equal orientation.family "reaction-orientation" || !(["forward","reverse","equilibrium"].any (Text.equal orientation.label)) then
  throw "reaction direction must be a held forward, reverse or equilibrium label"
 let carriers ← match carriers with
  | .count n => pure n
  | .other => throw "transferred carrier count must be exact and positive"
 if Text.equal orientation.label "equilibrium" then
  if !equalHeight potential .emptyOne then throw "equilibrium must close potential separation to EmptyOne"
 else
  match potential with
  | .ratio _ => pure ()
  | .emptyOne | .otherEmptyOne _ | .invalid => throw "directed reaction work requires positive exact potential separation"
 pure ⟨cell,chemical,electrical,condition,orientation,carriers,potential⟩
def electrochemicalWork (a : ElectrochemicalWorkAccount) : Except String ElectrochemicalWorkResult := do
 let magnitude ← if equalHeight a.potentialSeparation .emptyOne then pure Height.emptyOne else
  match a.potentialSeparation with
  | .ratio r => pure (.ratio (rawRatio (normalizePositive (r.numerator.value*a.transferredCarriers.value) r.denominator.value
     (Nat.mul_pos r.numerator.positive a.transferredCarriers.positive) r.denominator.positive)))
  | .emptyOne | .otherEmptyOne _ | .invalid => throw "'EmptyOne' object has no attribute 'fraction'"
 pure ⟨a.reactionOrientation,magnitude,a.chemicalPath,a.electricalPath,a.transferredCarriers,a.condition⟩
def reverseWorkAccount (a : ElectrochemicalWorkAccount) : Except String ElectrochemicalWorkAccount := do
 let direction ← if Text.equal a.reactionOrientation.label "forward" then pure "reverse"
  else if Text.equal a.reactionOrientation.label "reverse" then pure "forward"
  else if Text.equal a.reactionOrientation.label "equilibrium" then pure "equilibrium"
  else throw (Text.intercalate "" ["'",a.reactionOrientation.label,"'"])
 makeAccount a.cellIdentity (← heldLabel "chemical-reaction-path" (Text.append a.chemicalPath.label "-reverse"))
  (← heldLabel "electrical-transfer-path" (Text.append a.electricalPath.label "-reverse")) a.condition
  (← heldLabel "reaction-orientation" direction) (.count a.transferredCarriers) a.potentialSeparation
def exampleAccount (direction : String) (potential : Height) : Except String ElectrochemicalWorkAccount := do
 makeAccount (← heldLabel "electrochemical-cell" "test-cell") (← heldLabel "chemical-reaction-path" "chemical")
  (← heldLabel "electrical-transfer-path" "electrical") (← heldLabel "electrochemical-condition" "held-condition")
  (← heldLabel "reaction-orientation" direction) (.count (← count 2)) potential
def witnesses : Except String (List Bool) := do
 let forward ← exampleAccount "forward" (.ratio ⟨⟨3,by decide⟩,⟨2,by decide⟩⟩)
 let result ← electrochemicalWork forward
 let reverse ← reverseWorkAccount forward
 let reversed ← electrochemicalWork reverse
 let equilibrium ← electrochemicalWork (← exampleAccount "equilibrium" .emptyOne)
 let invalid := match exampleAccount "forward" .emptyOne with | .error _ => true | .ok _ => false
 let positive := match result.workMagnitude with | .ratio _ => true | .emptyOne | .otherEmptyOne _ | .invalid => false
 pure [equalHeight result.workMagnitude (.ratio ⟨⟨3,by decide⟩,⟨1,by decide⟩⟩),positive,
  equalLabel result.chemicalPath forward.chemicalPath,equalLabel result.electricalPath forward.electricalPath,
  Text.equal result.orientation.label "forward",equalHeight equilibrium.workMagnitude .emptyOne,
  Text.equal reverse.reactionOrientation.label "reverse" && equalHeight reversed.workMagnitude result.workMagnitude,invalid]
theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ElectrochemicalWork
