import SFT.Chemistry.FiniteMicrostateSupport
namespace SFT.Chemistry.TemperatureCorrespondence
open SFT.Host SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion
abbrev LabelInput := MolecularFormationEnergy.LabelInput
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
-- Source: sft/chemistry/temperature_correspondence_law_v1.py at
-- 76f1b34e9e9682989adcbb088797b4ae4ce4fcf1. PositiveRatio equality
-- compares stored positive counts, as the original frozen dataclass does.
set_option genInjectivity false in
structure ChemicalTemperatureContext where
 composition : HeldLabel
 phase : HeldLabel
 equilibriumReference : HeldLabel
 thermometricRoute : HeldLabel
 physicsTemperatureCarrier : Ratio

theorem ChemicalTemperatureContext.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : ChemicalTemperatureContext.mk x0 x1 x2 x3 x4 = ChemicalTemperatureContext.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem ChemicalTemperatureContext.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : ChemicalTemperatureContext.mk x0 x1 x2 x3 x4 = ChemicalTemperatureContext.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact ChemicalTemperatureContext.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

set_option genInjectivity false in
structure ContextFields where
 composition : LabelInput
 phase : LabelInput
 equilibriumReference : LabelInput
 thermometricRoute : LabelInput
 physicsTemperatureCarrier : Height

theorem ContextFields.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : ContextFields.mk x0 x1 x2 x3 x4 = ContextFields.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem ContextFields.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : ContextFields.mk x0 x1 x2 x3 x4 = ContextFields.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact ContextFields.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def contextField (input : LabelInput) (family : String) : Except String HeldLabel :=
 match input with
 | .other => .error "chemical temperature context lost a required held identity"
 | .held label => if Text.equal label.family family then .ok label
   else .error "chemical temperature context lost a required held identity"
def makeContext (fields : ContextFields) : Except String ChemicalTemperatureContext := do
 let composition ← contextField fields.composition "chemical-composition"
 let phase ← contextField fields.phase "phase-identity"
 let reference ← contextField fields.equilibriumReference "thermal-equilibrium-reference"
 let route ← contextField fields.thermometricRoute "thermometric-route"
 let carrier ← match fields.physicsTemperatureCarrier with
  | .ratio carrier => pure carrier
  | .emptyOne | .otherEmptyOne _ | .invalid =>
    throw "Chemistry must consume one exact positive Physics temperature carrier"
 pure ⟨composition,phase,reference,route,carrier⟩
set_option genInjectivity false in
structure CompositionTemperatureConsequence where
 composition : HeldLabel
 chemicalStateConsequence : HeldLabel
 physicsTemperatureCarrier : Ratio

theorem CompositionTemperatureConsequence.mk.inj {x0 x1 x2 y0 y1 y2} (h : CompositionTemperatureConsequence.mk x0 x1 x2 = CompositionTemperatureConsequence.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem CompositionTemperatureConsequence.mk.inj_iff {x0 x1 x2 y0 y1 y2} : CompositionTemperatureConsequence.mk x0 x1 x2 = CompositionTemperatureConsequence.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact CompositionTemperatureConsequence.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def makeConsequence (composition consequence : LabelInput) (carrier : Height) :
 Except String CompositionTemperatureConsequence := do
 let composition ← match composition with
  | .other => throw "temperature consequence requires held chemical composition"
  | .held label =>
    if Text.equal label.family "chemical-composition" then pure label
    else throw "temperature consequence requires held chemical composition"
 let consequence ← match consequence with
  | .other => throw "temperature consequence requires a held chemical-state result"
  | .held label =>
    if Text.equal label.family "composition-dependent-temperature-consequence" then pure label
    else throw "temperature consequence requires a held chemical-state result"
 let carrier ← match carrier with
  | .ratio carrier => pure carrier
  | .emptyOne | .otherEmptyOne _ | .invalid =>
    throw "temperature consequence must retain the Physics carrier unchanged"
 pure ⟨composition,consequence,carrier⟩
set_option genInjectivity false in
inductive ContextInput where
 | context (value : ChemicalTemperatureContext)
 | other

theorem _root_.SFT.Chemistry.TemperatureCorrespondence.ContextInput.context.inj : ∀ {value value_1 : SFT.Chemistry.TemperatureCorrespondence.ChemicalTemperatureContext},
  SFT.Chemistry.TemperatureCorrespondence.ContextInput.context value =
      SFT.Chemistry.TemperatureCorrespondence.ContextInput.context value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.TemperatureCorrespondence.ContextInput.context.inj_iff : ∀ (value value_1 : SFT.Chemistry.TemperatureCorrespondence.ChemicalTemperatureContext),
  SFT.Chemistry.TemperatureCorrespondence.ContextInput.context value =
      SFT.Chemistry.TemperatureCorrespondence.ContextInput.context value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.TemperatureCorrespondence.ContextInput.context.inj
  · rintro rfl
    rfl
def equalCarrier (a b : Ratio) : Bool :=
 a.numerator.value == b.numerator.value && a.denominator.value == b.denominator.value
def equalContext (a b : ChemicalTemperatureContext) : Bool :=
 equalLabel a.composition b.composition && equalLabel a.phase b.phase &&
 equalLabel a.equilibriumReference b.equilibriumReference &&
 equalLabel a.thermometricRoute b.thermometricRoute &&
 equalCarrier a.physicsTemperatureCarrier b.physicsTemperatureCarrier
def consumePhysicsTemperatureCarrier (input : ContextInput) : Except String Ratio :=
 match input with
 | .context context => .ok context.physicsTemperatureCarrier
 | .other => .error "chemical temperature correspondence requires a complete context"
def commonThermalEquilibriumCarrier (left right : ContextInput) : Except String Ratio :=
 match left,right with
 | .context left,.context right =>
   if !equalLabel left.equilibriumReference right.equilibriumReference then
    .error "contexts do not share the same held equilibrium reference"
   else if !equalCarrier left.physicsTemperatureCarrier right.physicsTemperatureCarrier then
    .error "equilibrium cannot admit route- or composition-specific temperature rescaling"
   else .ok left.physicsTemperatureCarrier
 | .other,.other | .other,.context _ | .context _,.other =>
   .error "thermal equilibrium requires two complete chemical contexts"
def attachCompositionConsequence (input : ContextInput) (consequence : LabelInput) :
 Except String CompositionTemperatureConsequence :=
 match input with
 | .other => .error "'NoneType' object has no attribute 'composition'"
 | .context context => makeConsequence (.held context.composition) consequence
   (.ratio context.physicsTemperatureCarrier)
set_option genInjectivity false in
inductive ContextsInput where
 | tuple (values : List ContextInput)
 | other

theorem _root_.SFT.Chemistry.TemperatureCorrespondence.ContextsInput.tuple.inj : ∀ {values values_1 : List SFT.Chemistry.TemperatureCorrespondence.ContextInput},
  SFT.Chemistry.TemperatureCorrespondence.ContextsInput.tuple values =
      SFT.Chemistry.TemperatureCorrespondence.ContextsInput.tuple values_1 →
    values = values_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.TemperatureCorrespondence.ContextsInput.tuple.inj_iff : ∀ (values values_1 : List SFT.Chemistry.TemperatureCorrespondence.ContextInput),
  SFT.Chemistry.TemperatureCorrespondence.ContextsInput.tuple values =
      SFT.Chemistry.TemperatureCorrespondence.ContextsInput.tuple values_1 ↔
    values = values_1 := by
  intros
  constructor
  · exact SFT.Chemistry.TemperatureCorrespondence.ContextsInput.tuple.inj
  · rintro rfl
    rfl
def equalContexts : List ChemicalTemperatureContext → List ChemicalTemperatureContext → Bool
 | [],[] => true
 | first::rest,next::tail => equalContext first next && equalContexts rest tail
 | [],_::_ | _::_,[] => false
def appendCompositionPreservesCommonCarrier (input : ContextsInput) (extension : ContextInput) :
 Except String Bool := do
 let raw ← match input with
  | .other | .tuple [] => throw "temperature correspondence requires nonempty finite context support"
  | .tuple (first::rest) => pure (first::rest)
 if raw.any (fun item => match item,extension with
   | .context a,.context b => equalContext a b
   | .other,.other => true
   | .other,.context _ | .context _,.other => false) then
  throw "composition extension must be new"
 let first ← match raw with
  | .context first::_ => pure first
  | .other::_ => throw "'NoneType' object has no attribute 'physics_temperature_carrier'"
  | [] => throw "temperature correspondence requires nonempty finite context support"
 let contexts ← raw.mapM fun item => match item with
  | .context value =>
   if !equalCarrier value.physicsTemperatureCarrier first.physicsTemperatureCarrier ||
     !equalLabel value.equilibriumReference first.equilibriumReference then
    throw "existing chemical contexts do not share one equilibrium carrier"
   else pure value
  | .other => throw "'NoneType' object has no attribute 'physics_temperature_carrier'"
 let extension ← match extension with
  | .context value => pure value
  | .other => throw "'NoneType' object has no attribute 'physics_temperature_carrier'"
 if !equalCarrier extension.physicsTemperatureCarrier first.physicsTemperatureCarrier ||
   !equalLabel extension.equilibriumReference first.equilibriumReference then
  throw "new composition attempted to rescale the common temperature carrier"
 let extended := contexts++[extension]
 pure (equalContexts (extended.take (extended.length-1)) contexts &&
  extended.all (fun item => equalCarrier item.physicsTemperatureCarrier first.physicsTemperatureCarrier))
theorem consumedCarrierUnchanged (context : ChemicalTemperatureContext) :
consumePhysicsTemperatureCarrier (.context context)=.ok context.physicsTemperatureCarrier := rfl
theorem equilibriumReturnsOriginalCarrier (left right : ChemicalTemperatureContext)
(reference : equalLabel left.equilibriumReference right.equilibriumReference=true)
(carrier : equalCarrier left.physicsTemperatureCarrier right.physicsTemperatureCarrier=true) :
commonThermalEquilibriumCarrier (.context left) (.context right)=.ok left.physicsTemperatureCarrier := by
 dsimp only [commonThermalEquilibriumCarrier]
 rw [reference,carrier]
 rfl
def argon : ChemicalTemperatureContext := ⟨⟨"chemical-composition","argon",rfl,rfl⟩,⟨"phase-identity","gas",rfl,rfl⟩,⟨"thermal-equilibrium-reference","held-common-reference",rfl,rfl⟩,⟨"thermometric-route","acoustic",rfl,rfl⟩,⟨⟨5,by decide⟩,⟨3,by decide⟩⟩⟩
def resistor : ChemicalTemperatureContext := ⟨⟨"chemical-composition","resistor-material",rfl,rfl⟩,⟨"phase-identity","condensed",rfl,rfl⟩,⟨"thermal-equilibrium-reference","held-common-reference",rfl,rfl⟩,⟨"thermometric-route","Johnson-noise",rfl,rfl⟩,⟨⟨5,by decide⟩,⟨3,by decide⟩⟩⟩
def water : ChemicalTemperatureContext := ⟨⟨"chemical-composition","water",rfl,rfl⟩,⟨"phase-identity","liquid",rfl,rfl⟩,⟨"thermal-equilibrium-reference","held-common-reference",rfl,rfl⟩,⟨"thermometric-route","contact-equilibrium",rfl,rfl⟩,⟨⟨5,by decide⟩,⟨3,by decide⟩⟩⟩
def mismatched : ChemicalTemperatureContext := ⟨⟨"chemical-composition","tampered",rfl,rfl⟩,⟨"phase-identity","gas",rfl,rfl⟩,⟨"thermal-equilibrium-reference","held-common-reference",rfl,rfl⟩,⟨"thermometric-route","tampered",rfl,rfl⟩,⟨⟨7,by decide⟩,⟨4,by decide⟩⟩⟩
def consequenceLabel : HeldLabel := ⟨"composition-dependent-temperature-consequence","argon-state-order",rfl,rfl⟩
theorem originalUnchangedWitness : consumePhysicsTemperatureCarrier (.context argon)=.ok argon.physicsTemperatureCarrier := rfl
theorem originalEquilibriumWitness : commonThermalEquilibriumCarrier (.context argon) (.context resistor)=.ok argon.physicsTemperatureCarrier := rfl
theorem originalConsequenceWitness : attachCompositionConsequence (.context argon) (.held consequenceLabel)=.ok ⟨argon.composition,consequenceLabel,argon.physicsTemperatureCarrier⟩ := rfl
theorem originalRescalingRejected : commonThermalEquilibriumCarrier (.context argon) (.context mismatched)=.error "equilibrium cannot admit route- or composition-specific temperature rescaling" := rfl
theorem originalAppendWitness : appendCompositionPreservesCommonCarrier (.tuple [.context argon,.context resistor]) (.context water)=.ok true := rfl
end SFT.Chemistry.TemperatureCorrespondence
