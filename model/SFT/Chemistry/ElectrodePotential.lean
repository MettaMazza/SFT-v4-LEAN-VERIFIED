import SFT.Chemistry.ComponentExchange
namespace SFT.Chemistry.ElectrodePotential
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Foundation.ExactOperations SFT.Chemistry.DihedralTorsion
set_option genInjectivity false in
structure StandardHalfCellAccount where
 halfReaction : HeldLabel
 referenceElectrode : HeldLabel
 condition : HeldLabel
 speciesPhaseSignature : List HeldLabel
 retainedTransferWork : Ratio
 transferredCarriers : PositiveCount

theorem StandardHalfCellAccount.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : StandardHalfCellAccount.mk x0 x1 x2 x3 x4 x5 = StandardHalfCellAccount.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem StandardHalfCellAccount.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : StandardHalfCellAccount.mk x0 x1 x2 x3 x4 x5 = StandardHalfCellAccount.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact StandardHalfCellAccount.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def makeAccount (half reference condition : HeldLabel) (species : List HeldLabel)
 (work : Height) (carriers : DihedralTorsion.CountInput) : Except String StandardHalfCellAccount := do
 if !Text.equal half.family "half-reaction-identity" then throw "standard half-cell account requires a half-reaction identity"
 if !Text.equal reference.family "reference-electrode" then throw "standard half-cell account requires a held reference electrode"
 if !Text.equal condition.family "electrochemical-condition" then throw "standard half-cell account requires one held condition"
 if species.isEmpty || !(species.all fun l=>Text.equal l.family "species-phase") then throw "complete species and phases must be retained"
 if !distinctAtoms species then throw "species-phase occurrences must remain distinct"
 let work ← match work with
  | .ratio r=>pure r
  | .emptyOne | .otherEmptyOne _ | .invalid=>throw "transfer work and carrier count must be exact positive values"
 let carriers ← match carriers with
  | .count n=>pure n
  | .other=>throw "transfer work and carrier count must be exact positive values"
 pure ⟨half,reference,condition,species,work,carriers⟩
def workPerCarrier (a : StandardHalfCellAccount) : PositiveFraction :=
 normalizePositive a.retainedTransferWork.numerator.value (a.retainedTransferWork.denominator.value*a.transferredCarriers.value)
  a.retainedTransferWork.numerator.positive (Nat.mul_pos a.retainedTransferWork.denominator.positive a.transferredCarriers.positive)
set_option genInjectivity false in
structure ElectrodePotentialRelation where
 orientation : HeldLabel
 separation : Height
 subject : HeldLabel
 reference : HeldLabel
 condition : HeldLabel

theorem ElectrodePotentialRelation.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : ElectrodePotentialRelation.mk x0 x1 x2 x3 x4 = ElectrodePotentialRelation.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem ElectrodePotentialRelation.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : ElectrodePotentialRelation.mk x0 x1 x2 x3 x4 = ElectrodePotentialRelation.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact ElectrodePotentialRelation.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def electrodePotentialRelation (subject reference : StandardHalfCellAccount) : Except String ElectrodePotentialRelation := do
 if !equalLabel subject.referenceElectrode reference.referenceElectrode then throw "electrode potential comparison changed reference electrode"
 if !equalLabel subject.condition reference.condition then throw "electrode potential comparison changed condition"
 let a := workPerCarrier subject
 let b := workPerCarrier reference
 let (direction,separation) ← if a.numerator*b.denominator==b.numerator*a.denominator then
   pure ("coincident-with-reference",Height.emptyOne)
  else if rising : b.numerator*a.denominator<a.numerator*b.denominator then
   pure ("subject-above-reference",Height.ratio (rawRatio (LeptonTake.heldRemainder a b rising)))
  else if falling : a.numerator*b.denominator<b.numerator*a.denominator then
   pure ("subject-below-reference",Height.ratio (rawRatio (LeptonTake.heldRemainder b a falling)))
  else throw "an SFT count must be a positive counted value"
 pure ⟨← heldLabel "electrode-potential-orientation" direction,separation,subject.halfReaction,reference.halfReaction,subject.condition⟩
def commonWorkSuccessorPreservesRelation (subject reference : StandardHalfCellAccount) (extension : Ratio) : Except String Bool := do
 if subject.transferredCarriers.value != reference.transferredCarriers.value then throw "common-work successor requires equal transfer counts"
 let prior ← electrodePotentialRelation subject reference
 let count := subject.transferredCarriers
 let e := fraction extension
 let added := normalizePositive (e.numerator*count.value) e.denominator (Nat.mul_pos e.positive count.positive) (Nat.pos_of_ne_zero e.denominatorNonzero)
 let extend := fun (row : StandardHalfCellAccount)=>{row with retainedTransferWork:=rawRatio (AlphaRatio.add (fraction row.retainedTransferWork) added)}
 let result ← electrodePotentialRelation (extend subject) (extend reference)
 pure (equalLabel result.orientation prior.orientation)
def exampleAccount (name : String) (n : Nat) : Except String StandardHalfCellAccount := do
 makeAccount (← heldLabel "half-reaction-identity" name) (← heldLabel "reference-electrode" "held-reference")
  (← heldLabel "electrochemical-condition" "standard-condition")
  [← heldLabel "species-phase" (Text.append name "-aqueous"),← heldLabel "species-phase" (Text.append name "-solid")]
  (.ratio ⟨← count n,← count 1⟩) (.count (← count 1))
def witnesses : Except String (List Bool) := do
 let reference ← exampleAccount "reference" 3
 let high ← exampleAccount "high" 5
 let low ← exampleAccount "low" 1
 let equal ← electrodePotentialRelation (← exampleAccount "equal" 3) reference
 let above ← electrodePotentialRelation high reference
 let below ← electrodePotentialRelation low reference
 let positive := fun h=>match h with | Height.ratio _=>true | .emptyOne | .otherEmptyOne _ | .invalid=>false
 let bad := match electrodePotentialRelation {low with condition:=⟨"electrochemical-condition","other",rfl,rfl⟩} reference with | .error _=>true | .ok _=>false
 let successor ← commonWorkSuccessorPreservesRelation high reference ⟨⟨2,by decide⟩,⟨1,by decide⟩⟩
 pure [Text.equal above.orientation.label "subject-above-reference",Text.equal below.orientation.label "subject-below-reference",
  positive above.separation && positive below.separation,equalHeight equal.separation .emptyOne,equalLabel equal.reference reference.halfReaction,
  equalLabel equal.condition reference.condition,bad,successor]
theorem originalEightWitnesses : witnesses=.ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ElectrodePotential
