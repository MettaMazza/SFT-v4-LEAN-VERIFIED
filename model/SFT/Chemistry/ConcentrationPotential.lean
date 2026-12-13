import SFT.Chemistry.CellPotentialComposition
namespace SFT.Chemistry.ConcentrationPotential
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion
set_option genInjectivity false in
inductive Layers where
 | emptyOne
 | otherEmptyOne (identity : String)
 | count (value : PositiveCount)
 | invalid

theorem _root_.SFT.Chemistry.ConcentrationPotential.Layers.otherEmptyOne.inj : ∀ {identity identity_1 : String},
  SFT.Chemistry.ConcentrationPotential.Layers.otherEmptyOne identity =
      SFT.Chemistry.ConcentrationPotential.Layers.otherEmptyOne identity_1 →
    identity = identity_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ConcentrationPotential.Layers.otherEmptyOne.inj_iff : ∀ (identity identity_1 : String),
  SFT.Chemistry.ConcentrationPotential.Layers.otherEmptyOne identity =
      SFT.Chemistry.ConcentrationPotential.Layers.otherEmptyOne identity_1 ↔
    identity = identity_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ConcentrationPotential.Layers.otherEmptyOne.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.ConcentrationPotential.Layers.count.inj : ∀ {value value_1 : SFT.Physics.CapabilityValues.PositiveCount},
  SFT.Chemistry.ConcentrationPotential.Layers.count value = SFT.Chemistry.ConcentrationPotential.Layers.count value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ConcentrationPotential.Layers.count.inj_iff : ∀ (value value_1 : SFT.Physics.CapabilityValues.PositiveCount),
  SFT.Chemistry.ConcentrationPotential.Layers.count value = SFT.Chemistry.ConcentrationPotential.Layers.count value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ConcentrationPotential.Layers.count.inj
  · rintro rfl
    rfl
def emptyLayers : Layers → Bool
 | .emptyOne=>true
 | .otherEmptyOne s=>Text.equal s "empty-One"
 | .count _ | .invalid=>false
set_option genInjectivity false in
structure GeneratedActivityState where
 halfReaction : HeldLabel
 condition : HeldLabel
 quotientOrientation : HeldLabel
 generatorLayers : Layers
 transferredCarriers : PositiveCount
 completeSpeciesPhases : List HeldLabel

theorem GeneratedActivityState.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : GeneratedActivityState.mk x0 x1 x2 x3 x4 x5 = GeneratedActivityState.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem GeneratedActivityState.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : GeneratedActivityState.mk x0 x1 x2 x3 x4 x5 = GeneratedActivityState.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact GeneratedActivityState.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def makeState (half condition orientation : HeldLabel) (layers : Layers) (carriers : DihedralTorsion.CountInput) (species : List HeldLabel) : Except String GeneratedActivityState := do
 if !Text.equal half.family "half-reaction-identity" || !Text.equal condition.family "electrochemical-condition" then throw "activity state lost half-reaction or condition"
 if !Text.equal orientation.family "activity-quotient-orientation" || !(["product-heavy","reactant-heavy","coincident"].any (Text.equal orientation.label)) then throw "activity quotient requires an exact held orientation"
 if Text.equal orientation.label "coincident" && !emptyLayers layers then throw "coincident activity support must be structural EmptyOne"
 if !Text.equal orientation.label "coincident" then
  match layers with
  | .count _=>pure ()
  | .emptyOne | .otherEmptyOne _ | .invalid=>throw "directed activity support requires positive generated layers"
 let carriers ← match carriers with
  | .count n=>pure n
  | .other=>throw "activity state requires positive transfer and complete species support"
 if species.isEmpty then throw "activity state requires positive transfer and complete species support"
 pure ⟨half,condition,orientation,layers,carriers,species⟩
set_option genInjectivity false in
structure ConcentrationPotentialShift where
 orientation : HeldLabel
 exactLayerPerCarrier : Height
 state : GeneratedActivityState

theorem ConcentrationPotentialShift.mk.inj {x0 x1 x2 y0 y1 y2} (h : ConcentrationPotentialShift.mk x0 x1 x2 = ConcentrationPotentialShift.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem ConcentrationPotentialShift.mk.inj_iff {x0 x1 x2 y0 y1 y2} : ConcentrationPotentialShift.mk x0 x1 x2 = ConcentrationPotentialShift.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact ConcentrationPotentialShift.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def concentrationPotentialShift (state : GeneratedActivityState) : Except String ConcentrationPotentialShift := do
 if Text.equal state.quotientOrientation.label "coincident" then
  pure ⟨⟨"potential-shift-orientation","standard-state-coincidence",rfl,rfl⟩,.emptyOne,state⟩
 else
  let layers ← match state.generatorLayers with
   | .count n=>pure n
   | .emptyOne | .otherEmptyOne _ | .invalid=>throw "directed activity support requires positive generated layers"
  let direction := if Text.equal state.quotientOrientation.label "product-heavy" then "toward-reactants" else "toward-products"
  pure ⟨← heldLabel "potential-shift-orientation" direction,.ratio ⟨layers,state.transferredCarriers⟩,state⟩
def generatedActivitySupport (state : GeneratedActivityState) : Except String PositiveCount := do
 if emptyLayers state.generatorLayers then pure ⟨1,by decide⟩
 else match state.generatorLayers with
  | .count n=>pure ⟨2^n.value,Nat.pow_pos (by decide)⟩
  | .emptyOne | .otherEmptyOne _ | .invalid=>throw "directed activity support requires positive generated layers"
def layerSeparation (first second : PositiveCount) : Layers :=
 if first.value==second.value then .emptyOne
 else if h : second.value<first.value then .count ⟨first.value-second.value,SFT.Foundation.ExactCast.subtractPositive _ _ h⟩
 else if h : first.value<second.value then .count ⟨second.value-first.value,SFT.Foundation.ExactCast.subtractPositive _ _ h⟩
 else .emptyOne
def equalLayers (a b : Layers) : Bool :=
 match a,b with
 | .count a,.count b=>a.value==b.value
 | .emptyOne,.emptyOne=>true
 | .emptyOne,.otherEmptyOne s | .otherEmptyOne s,.emptyOne=>Text.equal s "empty-One"
 | .otherEmptyOne a,.otherEmptyOne b=>Text.equal a b
 | .count _,.emptyOne | .count _,.otherEmptyOne _ | .count _,.invalid
 | .emptyOne,.count _ | .emptyOne,.invalid | .otherEmptyOne _,.count _ | .otherEmptyOne _,.invalid
 | .invalid,.emptyOne | .invalid,.otherEmptyOne _ | .invalid,.count _ | .invalid,.invalid=>false
def commonLayerSuccessorPreservesDifference (first second : GeneratedActivityState) : Except String Bool := do
 if !equalLabel first.halfReaction second.halfReaction || !equalLabel first.condition second.condition || !equalLabel first.quotientOrientation second.quotientOrientation then
  throw "successor comparison requires one half-reaction condition and orientation"
 let a ← match first.generatorLayers with
  | .count n=>pure n
  | .emptyOne | .otherEmptyOne _ | .invalid=>throw "successor comparison requires directed positive layers"
 let b ← match second.generatorLayers with
  | .count n=>pure n
  | .emptyOne | .otherEmptyOne _ | .invalid=>throw "successor comparison requires directed positive layers"
 let prior := layerSeparation a b
 pure (equalLayers (layerSeparation ⟨a.value+1,Nat.succ_pos _⟩ ⟨b.value+1,Nat.succ_pos _⟩) prior)
def exampleState (name direction : String) (layers : Layers) : Except String GeneratedActivityState := do
 makeState (← heldLabel "half-reaction-identity" "held-reaction") (← heldLabel "electrochemical-condition" "held-temperature")
  (← heldLabel "activity-quotient-orientation" direction) layers (.count ⟨2,by decide⟩) [← heldLabel "species-phase" (Text.append name "-aqueous")]
def witnesses : Except String (List Bool) := do
 let equal ← exampleState "equal" "coincident" .emptyOne
 let product ← exampleState "product" "product-heavy" (.count ⟨3,by decide⟩)
 let reactant ← exampleState "reactant" "reactant-heavy" (.count ⟨2,by decide⟩)
 let equalShift ← concentrationPotentialShift equal
 let productShift ← concentrationPotentialShift product
 let reactantShift ← concentrationPotentialShift reactant
 let exact := match productShift.exactLayerPerCarrier with | .ratio r=>r.numerator.value==3 && r.denominator.value==2 | .emptyOne | .otherEmptyOne _ | .invalid=>false
 let support ← generatedActivitySupport product
 let bad := match exampleState "bad" "coincident" (.count ⟨1,by decide⟩) with | .error _=>true | .ok _=>false
 let successor ← commonLayerSuccessorPreservesDifference (← exampleState "a" "product-heavy" (.count ⟨2,by decide⟩)) (← exampleState "b" "product-heavy" (.count ⟨5,by decide⟩))
 pure [equalHeight equalShift.exactLayerPerCarrier .emptyOne,Text.equal productShift.orientation.label "toward-reactants",Text.equal reactantShift.orientation.label "toward-products",exact,support.value==8,bad,successor]
theorem originalSevenWitnesses : witnesses=.ok [true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ConcentrationPotential
