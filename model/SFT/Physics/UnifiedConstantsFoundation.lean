import SFT.Physics.LeptonRatios
import SFT.Physics.UnifiedConstantsHelpers
import SFT.Physics.LeptonIntervals
namespace SFT.Physics.UnifiedConstantsFoundation
open UnifiedConstantsHelpers LeptonIntervals
abbrev CountInput := GeneratorOperations.CountInput
set_option maxRecDepth 100000
set_option maxHeartbeats 8000000

def count (n : Nat) : CountInput := .integer (.ofNat n)
def fraction (n d : Nat) : Except String Rat :=
 if hd : 0<d then .ok (normalize (.ofNat n) d hd)
 else .error "Fraction denominator cannot be zero"

set_option genInjectivity false in
structure OrderVector where
 binaryFibreCount : Nat
 generatorCount : Nat
 spatialRank : Nat
 boundaryRank : Nat
 downCoverDepth : Nat
 upCoverDepth : Nat
 inverseFineStructureLeading : Rat
 chargedLeptonLeadingProduct : Rat
 downCoverConjugate : Rat
 upCoverProduct : Rat
 darkToBaryonLeading : Rat
 darkShareLeading : Rat
 hubbleLeading : Rat
 planckHierarchyExponent : Rat
 localVacuumEnergyFloor : Rat
 halfOne : Rat

theorem OrderVector.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15} (h : OrderVector.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = OrderVector.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem OrderVector.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15} : OrderVector.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = OrderVector.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 := by
  constructor
  · exact OrderVector.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩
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
    rfl


def foundationOrderVector : CountInput → Except String OrderVector
 | .boolean _ => .error "the dependency probe requires generator three or its successor"
 | .integer (.negSucc _) => .error "the dependency probe requires generator three or its successor"
 | .integer (.ofNat generator) =>
  if generator<3 then .error "the dependency probe requires generator three or its successor"
  else do
   let binary := 2
   let spatialRank := 3
   let volume ← positivePower (count generator) (count spatialRank)
   let down ← minimalBinaryCover (count volume) (count binary)
   let upVolume ← positivePower (count generator) (count (spatialRank+1))
   let up ← minimalBinaryCover (count upVolume) (count binary)
   let downSupport ← positivePower (count binary) (count down)
   let upSupport ← positivePower (count binary) (count up)
   let downPower ← positivePower (count down) (count generator)
   let cover := binary*downPower
   let boundary ← positivePower (count generator) (count binary)
   let alphaWhole ← fraction upSupport 1
   let alphaPart ← fraction (boundary*(cover+1)) cover
   let inverseAlpha := add alphaWhole alphaPart
   let generatorPower ← positivePower (count generator) (count down)
   let leptonDenominator ← positivePredecessor (count (binary*generatorPower))
   let leptonProduct ← fraction 1 leptonDenominator
   let downDenominator ← positivePredecessor (count (generator*downSupport))
   let downConjugate ← fraction 1 downDenominator
   let upDenominator ← positivePredecessor (count (generator*upSupport))
   let upProduct ← fraction 1 upDenominator
   let vacuumShare ← fraction (generator-1) generator
   let hubbleCover ← positivePower (count binary) (count spatialRank)
   let hubbleCover ← fraction hubbleCover 1
   let hubblePart ← LeptonRatios.divide vacuumShare hubbleCover
   let hubble := add (normalize 1 1 (by decide)) hubblePart
   let planckMassive ← positivePredecessor (count upSupport)
   let exponent ← fraction planckMassive binary
   let floorDenominator ← positivePower (count binary) (count (4*down))
   let floor ← fraction 1 floorDenominator
   let darkRatio ← fraction volume down
   let darkShare ← fraction volume downSupport
   let half ← fraction 1 binary
   .ok ⟨binary,generator,spatialRank,2,down,up,inverseAlpha,leptonProduct,downConjugate,upProduct,
     darkRatio,darkShare,hubble,exponent,floor,half⟩

set_option genInjectivity false in
inductive FieldValue where
 | count (value : Nat)
 | fraction (value : Rat)

theorem _root_.SFT.Physics.UnifiedConstantsFoundation.FieldValue.count.inj : ∀ {value value_1 : Nat},
  SFT.Physics.UnifiedConstantsFoundation.FieldValue.count value =
      SFT.Physics.UnifiedConstantsFoundation.FieldValue.count value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.UnifiedConstantsFoundation.FieldValue.count.inj_iff : ∀ (value value_1 : Nat),
  SFT.Physics.UnifiedConstantsFoundation.FieldValue.count value =
      SFT.Physics.UnifiedConstantsFoundation.FieldValue.count value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Physics.UnifiedConstantsFoundation.FieldValue.count.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Physics.UnifiedConstantsFoundation.FieldValue.fraction.inj : ∀ {value value_1 : Rat},
  SFT.Physics.UnifiedConstantsFoundation.FieldValue.fraction value =
      SFT.Physics.UnifiedConstantsFoundation.FieldValue.fraction value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Physics.UnifiedConstantsFoundation.FieldValue.fraction.inj_iff : ∀ (value value_1 : Rat),
  SFT.Physics.UnifiedConstantsFoundation.FieldValue.fraction value =
      SFT.Physics.UnifiedConstantsFoundation.FieldValue.fraction value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Physics.UnifiedConstantsFoundation.FieldValue.fraction.inj
  · rintro rfl
    rfl

def fieldEqual : FieldValue → FieldValue → Bool
 | .count x,y => match y with
   | .count y => x==y
   | .fraction _ => false
 | .fraction x,y => match y with
   | .count _ => false
   | .fraction y => (@decide (x.num=y.num) (Int.decEq x.num y.num)) && x.den==y.den
abbrev Fields := List (String × FieldValue)
def orderFields (v : OrderVector) : Fields := [
 ("binary_fibre_count",.count v.binaryFibreCount),("generator_count",.count v.generatorCount),
 ("spatial_rank",.count v.spatialRank),("boundary_rank",.count v.boundaryRank),
 ("down_cover_depth",.count v.downCoverDepth),("up_cover_depth",.count v.upCoverDepth),
 ("inverse_fine_structure_leading",.fraction v.inverseFineStructureLeading),
 ("charged_lepton_leading_product",.fraction v.chargedLeptonLeadingProduct),
 ("down_cover_conjugate",.fraction v.downCoverConjugate),("up_cover_product",.fraction v.upCoverProduct),
 ("dark_to_baryon_leading",.fraction v.darkToBaryonLeading),("dark_share_leading",.fraction v.darkShareLeading),
 ("hubble_leading",.fraction v.hubbleLeading),("planck_hierarchy_exponent",.fraction v.planckHierarchyExponent),
 ("local_vacuum_energy_floor",.fraction v.localVacuumEnergyFloor),("half_One",.fraction v.halfOne)]

theorem completeFoundationFields (v : OrderVector) : (orderFields v).length=16 := rfl

def heldFields : List String := ["binary_fibre_count","spatial_rank","boundary_rank","half_One"]
def dependentFields (v : OrderVector) : List String :=
 ((orderFields v).map Prod.fst).filter fun k => !(heldFields.any (SFT.Host.Text.equal k))
def lookup (fields : Fields) (key : String) : Option FieldValue :=
 (fields.find? (fun row => SFT.Host.Text.equal row.1 key)).map Prod.snd
def sameFields (keys : List String) (a b : Fields) : Bool := keys.all fun key =>
 match lookup a key with
 | none => false
 | some x => match lookup b key with
   | none => false
   | some y => fieldEqual x y
def changedFields (keys : List String) (a b : Fields) : Bool := keys.all fun key =>
 match lookup a key with
 | none => false
 | some x => match lookup b key with
   | none => false
   | some y => !(fieldEqual x y)

def sourceProbe : Except String (Bool × Bool) := do
 let generator ← FoldFirstReturn.generatorPeriod
 let leading ← foundationOrderVector (count generator)
 let successor ← foundationOrderVector (count (generator+1))
 .ok (changedFields (dependentFields leading) (orderFields leading) (orderFields successor),
      sameFields heldFields (orderFields leading) (orderFields successor))

theorem allTwelveDependents (v : OrderVector) : (dependentFields v).length=12 := rfl

theorem originalGenerator : (foundationOrderVector (count 3)).map (fun v => (orderFields v).length)=.ok 16 := rfl

theorem originalSuccessor : (foundationOrderVector (count 4)).map (fun v => (orderFields v).length)=.ok 16 := rfl

theorem originalGeneratorChangeAndHeldControls : sourceProbe=.ok (true,true) := rfl
end SFT.Physics.UnifiedConstantsFoundation
