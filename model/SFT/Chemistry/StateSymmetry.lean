import SFT.Physics.CapabilityValues
namespace SFT.Chemistry.StateSymmetry
open SFT.Host SFT.Physics.CapabilityValues

set_option genInjectivity false in
inductive AxisRank where
 | emptyOne : String → AxisRank
 | count : PositiveCount → AxisRank

theorem _root_.SFT.Chemistry.StateSymmetry.AxisRank.emptyOne.inj : ∀ {a a_1 : String},
  SFT.Chemistry.StateSymmetry.AxisRank.emptyOne a = SFT.Chemistry.StateSymmetry.AxisRank.emptyOne a_1 → a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.StateSymmetry.AxisRank.emptyOne.inj_iff : ∀ (a a_1 : String),
  SFT.Chemistry.StateSymmetry.AxisRank.emptyOne a = SFT.Chemistry.StateSymmetry.AxisRank.emptyOne a_1 ↔ a = a_1 := by
  intros
  constructor
  · exact SFT.Chemistry.StateSymmetry.AxisRank.emptyOne.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.StateSymmetry.AxisRank.count.inj : ∀ {a a_1 : SFT.Physics.CapabilityValues.PositiveCount},
  SFT.Chemistry.StateSymmetry.AxisRank.count a = SFT.Chemistry.StateSymmetry.AxisRank.count a_1 → a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.StateSymmetry.AxisRank.count.inj_iff : ∀ (a a_1 : SFT.Physics.CapabilityValues.PositiveCount),
  SFT.Chemistry.StateSymmetry.AxisRank.count a = SFT.Chemistry.StateSymmetry.AxisRank.count a_1 ↔ a = a_1 := by
  intros
  constructor
  · exact SFT.Chemistry.StateSymmetry.AxisRank.count.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
inductive OptionalLabel where
 | emptyOne : String → OptionalLabel
 | held : HeldLabel → OptionalLabel

theorem _root_.SFT.Chemistry.StateSymmetry.OptionalLabel.emptyOne.inj : ∀ {a a_1 : String},
  SFT.Chemistry.StateSymmetry.OptionalLabel.emptyOne a = SFT.Chemistry.StateSymmetry.OptionalLabel.emptyOne a_1 →
    a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.StateSymmetry.OptionalLabel.emptyOne.inj_iff : ∀ (a a_1 : String),
  SFT.Chemistry.StateSymmetry.OptionalLabel.emptyOne a = SFT.Chemistry.StateSymmetry.OptionalLabel.emptyOne a_1 ↔
    a = a_1 := by
  intros
  constructor
  · exact SFT.Chemistry.StateSymmetry.OptionalLabel.emptyOne.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.StateSymmetry.OptionalLabel.held.inj : ∀ {a a_1 : SFT.Physics.CapabilityValues.HeldLabel},
  SFT.Chemistry.StateSymmetry.OptionalLabel.held a = SFT.Chemistry.StateSymmetry.OptionalLabel.held a_1 → a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.StateSymmetry.OptionalLabel.held.inj_iff : ∀ (a a_1 : SFT.Physics.CapabilityValues.HeldLabel),
  SFT.Chemistry.StateSymmetry.OptionalLabel.held a = SFT.Chemistry.StateSymmetry.OptionalLabel.held a_1 ↔ a = a_1 := by
  intros
  constructor
  · exact SFT.Chemistry.StateSymmetry.OptionalLabel.held.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure Signature where
 molecularCarrier : HeldLabel
 multiplicity : PositiveCount
 axisRank : AxisRank
 orientationCount : PositiveCount
 inversion : OptionalLabel
 reflection : OptionalLabel
 axisComponent : OptionalLabel
 componentKind : OptionalLabel

theorem Signature.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Signature.mk x0 x1 x2 x3 x4 x5 x6 x7 = Signature.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Signature.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Signature.mk x0 x1 x2 x3 x4 x5 x6 x7 = Signature.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Signature.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


def rightFamily (value : OptionalLabel) (family : String) : Bool :=
 match value with
 | .emptyOne _ => true
 | .held label => Text.equal label.family family

def validate (s : Signature) : Except String Signature := do
 if !Text.equal s.molecularCarrier.family "molecular-carrier" then
  throw "symmetry signature requires one molecule"
 match s.axisRank with
 | .emptyOne identity =>
  if Text.equal identity "empty-One" && !(Nat.beq s.orientationCount.value 1) then
   throw "axis-invariant support has one retained orientation"
 | .count _ =>
  if !(Nat.beq s.orientationCount.value 2) then
   throw "positive axis recurrence has the complementary orientation pair"
 if !(rightFamily s.inversion "inversion-symmetry" && rightFamily s.reflection "reflection-symmetry" &&
  rightFamily s.axisComponent "axis-component" && rightFamily s.componentKind "component-kind") then
  throw "held symmetry label has the wrong family"
 pure s

def degeneracy (s : Signature) : PositiveCount :=
 ⟨s.multiplicity.value*s.orientationCount.value,Nat.mul_pos s.multiplicity.positive s.orientationCount.positive⟩

def labelEqual (a b : HeldLabel) : Bool := Text.equal a.family b.family && Text.equal a.label b.label

def optionalEqual : OptionalLabel → OptionalLabel → Bool
 | .emptyOne a,.emptyOne b => Text.equal a b
 | .held a,.held b => labelEqual a b
 | .emptyOne _,.held _ | .held _,.emptyOne _ => false

def axisEqual : AxisRank → AxisRank → Bool
 | .emptyOne a,.emptyOne b => Text.equal a b
 | .count a,.count b => Nat.beq a.value b.value
 | .emptyOne _,.count _ | .count _,.emptyOne _ => false

def equivalent (a b : Signature) : Bool :=
 labelEqual a.molecularCarrier b.molecularCarrier && Nat.beq a.multiplicity.value b.multiplicity.value &&
 axisEqual a.axisRank b.axisRank && Nat.beq a.orientationCount.value b.orientationCount.value &&
 optionalEqual a.inversion b.inversion && optionalEqual a.reflection b.reflection &&
 optionalEqual a.axisComponent b.axisComponent && optionalEqual a.componentKind b.componentKind

set_option genInjectivity false in
structure EquivalenceClass where
 signature : Signature
 occurrences : List HeldLabel

theorem EquivalenceClass.mk.inj {x0 x1 y0 y1} (h : EquivalenceClass.mk x0 x1 = EquivalenceClass.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem EquivalenceClass.mk.inj_iff {x0 x1 y0 y1} : EquivalenceClass.mk x0 x1 = EquivalenceClass.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact EquivalenceClass.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def uniqueLabels : List HeldLabel → Bool
 | [] => true
 | x::xs => !(xs.any (labelEqual x)) && uniqueLabels xs

def validateClass (c : EquivalenceClass) : Except String EquivalenceClass := do
 if !(Nat.beq c.occurrences.length (degeneracy c.signature).value) then
  throw "equivalence-class support must equal the forced positive degeneracy count"
 if !uniqueLabels c.occurrences || !(c.occurrences.all (fun x => Text.equal x.family "state-component")) then
  throw "state components must be unique retained occurrences"
 pure c

def buildClass (s : Signature) : Except String EquivalenceClass := do
 let occurrences ← (List.range (degeneracy s).value).mapM fun i =>
  heldLabel "state-component" (Text.append "component-" (toString (i+1)))
 validateClass ⟨s,occurrences⟩

def axisFromSymbol (symbol : String) : Except String AxisRank :=
 if Text.equal symbol "Σ" then .ok (.emptyOne "empty-One")
 else if Text.equal symbol "Π" then .ok (.count ⟨1,by decide⟩)
 else if Text.equal symbol "Δ" then .ok (.count ⟨2,by decide⟩)
 else if Text.equal symbol "Φ" then .ok (.count ⟨3,by decide⟩)
 else .error "source term symbol is outside the declared comparison grammar"

def optionalFromSource (family label : String) : Except String OptionalLabel :=
 if Text.equal label "absence" then .ok (.emptyOne "empty-One")
 else do pure (.held (← heldLabel family label))

def fromSource (molecule : String) (multiplicity : PositiveCount)
 (symbol inversion reflection component kind : String) : Except String Signature := do
 let axis ← axisFromSymbol symbol
 let carrier ← heldLabel "molecular-carrier" molecule
 let orientations : PositiveCount := match axis with
  | .emptyOne _ => ⟨1,by decide⟩
  | .count _ => ⟨2,by decide⟩
 let inversion ← optionalFromSource "inversion-symmetry" inversion
 let reflection ← optionalFromSource "reflection-symmetry" reflection
 let component ← optionalFromSource "axis-component" component
 let kind ← optionalFromSource "component-kind" kind
 validate ⟨carrier,multiplicity,axis,orientations,inversion,reflection,component,kind⟩

theorem degeneracyProduct (s : Signature) :
 (degeneracy s).value = s.multiplicity.value*s.orientationCount.value := rfl

theorem multiplicitySuccessor (m orientations : Nat) :
 (m+1)*orientations = m*orientations+orientations := Nat.succ_mul m orientations

#print axioms rightFamily
#print axioms validate
#print axioms degeneracy
#print axioms labelEqual
#print axioms optionalEqual
#print axioms axisEqual
#print axioms equivalent
#print axioms uniqueLabels
#print axioms validateClass
#print axioms buildClass
#print axioms axisFromSymbol
#print axioms optionalFromSource
#print axioms fromSource
#print axioms degeneracyProduct
#print axioms multiplicitySuccessor
end SFT.Chemistry.StateSymmetry
