import SFT.Chemistry.AnalyticalAccuracy
namespace SFT.Chemistry.ResolvedRovibronic
open SFT.Host SFT.Physics.CapabilityValues
open AnalyticalAccuracy (PositiveRatio ratio rational)
-- Original rovibronic_joint_law_v1.ExactCoordinate.
set_option genInjectivity false in
inductive Coordinate where
 | emptyOne (identity : String)
 | positive (value : PositiveRatio)

theorem _root_.SFT.Chemistry.ResolvedRovibronic.Coordinate.emptyOne.inj : ∀ {identity identity_1 : String},
  SFT.Chemistry.ResolvedRovibronic.Coordinate.emptyOne identity =
      SFT.Chemistry.ResolvedRovibronic.Coordinate.emptyOne identity_1 →
    identity = identity_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ResolvedRovibronic.Coordinate.emptyOne.inj_iff : ∀ (identity identity_1 : String),
  SFT.Chemistry.ResolvedRovibronic.Coordinate.emptyOne identity =
      SFT.Chemistry.ResolvedRovibronic.Coordinate.emptyOne identity_1 ↔
    identity = identity_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ResolvedRovibronic.Coordinate.emptyOne.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.ResolvedRovibronic.Coordinate.positive.inj : ∀ {value value_1 : SFT.Chemistry.AnalyticalAccuracy.PositiveRatio},
  SFT.Chemistry.ResolvedRovibronic.Coordinate.positive value =
      SFT.Chemistry.ResolvedRovibronic.Coordinate.positive value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ResolvedRovibronic.Coordinate.positive.inj_iff : ∀ (value value_1 : SFT.Chemistry.AnalyticalAccuracy.PositiveRatio),
  SFT.Chemistry.ResolvedRovibronic.Coordinate.positive value =
      SFT.Chemistry.ResolvedRovibronic.Coordinate.positive value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ResolvedRovibronic.Coordinate.positive.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure State where
 carrier : HeldLabel
 isotopeSupport : List HeldLabel
 electronicState : HeldLabel
 spinMultiplicity : PositiveCount
 vibrationalCoordinate : Coordinate
 rotationalCoordinate : Coordinate
 transitionRecord : HeldLabel
 sourceRecord : HeldLabel

theorem State.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : State.mk x0 x1 x2 x3 x4 x5 x6 x7 = State.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem State.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : State.mk x0 x1 x2 x3 x4 x5 x6 x7 = State.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact State.mk.inj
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


def construct (s : State) : Except String State := do
 if !Text.equal s.carrier.family "molecular-carrier" || s.isotopeSupport.isEmpty ||
  !(s.isotopeSupport.all fun x => Text.equal x.family "molecular-isotope") then
  throw "resolved state requires carrier and isotope support"
 if !Text.equal s.electronicState.family "molecular-electronic-state" then
  throw "electronic state erased"
 if !Text.equal s.transitionRecord.family "molecular-transition-record" ||
  !Text.equal s.sourceRecord.family "resolved-spectrum-record" then
  throw "resolved records must remain held"
 pure s

-- Typed encoding of the two dataclass repr alternatives; retain unreduced counts.
set_option genInjectivity false in
inductive CoordinateKey where
 | emptyOne (identity : String)
 | positive (numerator denominator : Nat)

theorem _root_.SFT.Chemistry.ResolvedRovibronic.CoordinateKey.emptyOne.inj : ∀ {identity identity_1 : String},
  SFT.Chemistry.ResolvedRovibronic.CoordinateKey.emptyOne identity =
      SFT.Chemistry.ResolvedRovibronic.CoordinateKey.emptyOne identity_1 →
    identity = identity_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ResolvedRovibronic.CoordinateKey.emptyOne.inj_iff : ∀ (identity identity_1 : String),
  SFT.Chemistry.ResolvedRovibronic.CoordinateKey.emptyOne identity =
      SFT.Chemistry.ResolvedRovibronic.CoordinateKey.emptyOne identity_1 ↔
    identity = identity_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ResolvedRovibronic.CoordinateKey.emptyOne.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.ResolvedRovibronic.CoordinateKey.positive.inj : ∀ {numerator denominator numerator_1 denominator_1 : Nat},
  SFT.Chemistry.ResolvedRovibronic.CoordinateKey.positive numerator denominator =
      SFT.Chemistry.ResolvedRovibronic.CoordinateKey.positive numerator_1 denominator_1 →
    numerator = numerator_1 ∧ denominator = denominator_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ResolvedRovibronic.CoordinateKey.positive.inj_iff : ∀ (numerator denominator numerator_1 denominator_1 : Nat),
  SFT.Chemistry.ResolvedRovibronic.CoordinateKey.positive numerator denominator =
      SFT.Chemistry.ResolvedRovibronic.CoordinateKey.positive numerator_1 denominator_1 ↔
    numerator = numerator_1 ∧ denominator = denominator_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ResolvedRovibronic.CoordinateKey.positive.inj
  · rintro ⟨rfl, rfl⟩
    rfl
def coordinateKey : Coordinate → CoordinateKey
 | .emptyOne identity => .emptyOne identity
 | .positive q => .positive q.1.value q.2.value
def jointKey (s : State) : String × List String × String × Nat × CoordinateKey × CoordinateKey × String × String :=
 (s.carrier.label,s.isotopeSupport.map HeldLabel.label,s.electronicState.label,
 s.spinMultiplicity.value,coordinateKey s.vibrationalCoordinate,coordinateKey s.rotationalCoordinate,
 s.transitionRecord.label,s.sourceRecord.label)

def sourceState : Except String State := do
 construct ⟨← heldLabel "molecular-carrier" "H2",
 [← heldLabel "molecular-isotope" "protium",← heldLabel "molecular-isotope" "protium"],
 ← heldLabel "molecular-electronic-state" "X-singlet-sigma-g",← count 1,
 .positive (← ratio 4401213 1000),.positive (← ratio 608530 10000),
 ← heldLabel "molecular-transition-record" "source-absence",← heldLabel "resolved-spectrum-record" "X-row"⟩
def jointKeyWitness : Bool := match sourceState with
 | .error _ => false
 | .ok s =>
   let key := jointKey s
   let fields : List String := [key.1,Text.intercalate "," key.2.1,key.2.2.1,toString key.2.2.2.1,
    match key.2.2.2.2.1 with | .emptyOne x => x | .positive n d => Text.intercalate "/" [toString n,toString d],
    match key.2.2.2.2.2.1 with | .emptyOne x => x | .positive n d => Text.intercalate "/" [toString n,toString d],
    key.2.2.2.2.2.2.1,key.2.2.2.2.2.2.2]
   fields.length == 8

def spinWitness : Bool := match sourceState with
 | .error _ => false
 | .ok s => s.spinMultiplicity.value == 1
theorem jointKeyWitnessPassed : jointKeyWitness = true := rfl
theorem spinWitnessPassed : spinWitness = true := rfl
def erasureWitness : Bool := match (do
 let s ← sourceState
 construct { s with electronicState := ← heldLabel "wrong" "X", vibrationalCoordinate := .emptyOne "empty-One", rotationalCoordinate := .emptyOne "empty-One" }) with
 | .error _ => true
 | .ok _ => false

theorem erasureWitnessPassed : erasureWitness = true := rfl

theorem acceptedRetainsAll (s out : State) (accepted : construct s = .ok out) : out = s := by
 unfold construct at accepted
 cases h0 : (!Text.equal s.carrier.family "molecular-carrier" || s.isotopeSupport.isEmpty || !(s.isotopeSupport.all fun x => Text.equal x.family "molecular-isotope")) with
 | true =>
   rw [h0] at accepted
   exact (congrArg (fun (x : Except String State) => match x with | .error _ => s | .ok v => v) accepted).symm
 | false =>
   rw [h0] at accepted
   cases h1 : (!Text.equal s.electronicState.family "molecular-electronic-state") with
   | true =>
     rw [h1] at accepted
     exact (congrArg (fun (x : Except String State) => match x with | .error _ => s | .ok v => v) accepted).symm
   | false =>
     rw [h1] at accepted
     cases h2 : (!Text.equal s.transitionRecord.family "molecular-transition-record" || !Text.equal s.sourceRecord.family "resolved-spectrum-record") with
     | true =>
       rw [h2] at accepted
       exact (congrArg (fun (x : Except String State) => match x with | .error _ => s | .ok v => v) accepted).symm
     | false =>
       rw [h2] at accepted
       exact (congrArg (fun (x : Except String State) => match x with | .error _ => s | .ok v => v) accepted).symm
end SFT.Chemistry.ResolvedRovibronic
