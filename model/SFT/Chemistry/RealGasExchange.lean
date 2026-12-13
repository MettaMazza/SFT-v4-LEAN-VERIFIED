import SFT.Chemistry.InternalEnergyComposition
namespace SFT.Chemistry.RealGasExchange
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion
abbrev LabelInput := MolecularFormationEnergy.LabelInput
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
-- Pinned real_gas_exchange_law_v1.py: original constructors and operations.
set_option genInjectivity false in
structure GasCompositionCoordinate where
 componentIdentity : HeldLabel
 coordinate : Height

theorem GasCompositionCoordinate.mk.inj {x0 x1 y0 y1} (h : GasCompositionCoordinate.mk x0 x1 = GasCompositionCoordinate.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem GasCompositionCoordinate.mk.inj_iff {x0 x1 y0 y1} : GasCompositionCoordinate.mk x0 x1 = GasCompositionCoordinate.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact GasCompositionCoordinate.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
inductive CoordinateInput where
 | coordinate (value : GasCompositionCoordinate)
 | other

theorem _root_.SFT.Chemistry.RealGasExchange.CoordinateInput.coordinate.inj : ∀ {value value_1 : SFT.Chemistry.RealGasExchange.GasCompositionCoordinate},
  SFT.Chemistry.RealGasExchange.CoordinateInput.coordinate value =
      SFT.Chemistry.RealGasExchange.CoordinateInput.coordinate value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.RealGasExchange.CoordinateInput.coordinate.inj_iff : ∀ (value value_1 : SFT.Chemistry.RealGasExchange.GasCompositionCoordinate),
  SFT.Chemistry.RealGasExchange.CoordinateInput.coordinate value =
      SFT.Chemistry.RealGasExchange.CoordinateInput.coordinate value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.RealGasExchange.CoordinateInput.coordinate.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
inductive CountInput where
 | count (value : PositiveCount)
 | other

theorem _root_.SFT.Chemistry.RealGasExchange.CountInput.count.inj : ∀ {value value_1 : SFT.Physics.CapabilityValues.PositiveCount},
  SFT.Chemistry.RealGasExchange.CountInput.count value = SFT.Chemistry.RealGasExchange.CountInput.count value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.RealGasExchange.CountInput.count.inj_iff : ∀ (value value_1 : SFT.Physics.CapabilityValues.PositiveCount),
  SFT.Chemistry.RealGasExchange.CountInput.count value = SFT.Chemistry.RealGasExchange.CountInput.count value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.RealGasExchange.CountInput.count.inj
  · rintro rfl
    rfl
def makeCoordinate (component : LabelInput) (coordinate : Height) : Except String GasCompositionCoordinate := do
 let component ← match component with
  | .held label => if Text.equal label.family "chemical-component" then pure label else throw "gas coordinate lost its component identity"
  | .other => throw "gas coordinate lost its component identity"
 match coordinate with
 | .invalid => throw "gas coordinate must be an exact positive part or structural absence"
 | .ratio value =>
  if value.numerator.value>value.denominator.value then throw "gas composition coordinate exceeds the One"
  pure ⟨component,coordinate⟩
 | .emptyOne | .otherEmptyOne _ => pure ⟨component,coordinate⟩
set_option genInjectivity false in
structure GasComponentExchangeAccount where
 componentIdentity : HeldLabel
 gasPhaseIdentity : HeldLabel
 environmentIdentity : HeldLabel
 composition : List GasCompositionCoordinate
 accessibleExchangeSupport : PositiveCount
 referenceExchangeSupport : PositiveCount
 independentlyComposedSupport : PositiveCount

theorem GasComponentExchangeAccount.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : GasComponentExchangeAccount.mk x0 x1 x2 x3 x4 x5 x6 = GasComponentExchangeAccount.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem GasComponentExchangeAccount.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : GasComponentExchangeAccount.mk x0 x1 x2 x3 x4 x5 x6 = GasComponentExchangeAccount.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact GasComponentExchangeAccount.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def accountField (input : LabelInput) (family : String) : Except String HeldLabel :=
 match input with
 | .held label => if Text.equal label.family family then .ok label else .error "gas exchange account lost a held identity"
 | .other => .error "gas exchange account lost a held identity"
def supportCount (input : CountInput) : Except String PositiveCount :=
 match input with
 | .count n => .ok n
 | .other => .error "gas exchange support must be exact positive counts"
def makeAccount (component phase environment : LabelInput) (composition : List CoordinateInput)
 (accessible reference independent : CountInput) : Except String GasComponentExchangeAccount := do
 let component ← accountField component "chemical-component"
 let phase ← accountField phase "chemical-phase"
 let environment ← accountField environment "chemical-environment"
 if composition.isEmpty then throw "gas exchange account requires the complete composition"
 let composition ← composition.mapM fun row => match row with
  | .coordinate c => pure c
  | .other => throw "gas exchange account requires the complete composition"
 if !distinctAtoms (composition.map GasCompositionCoordinate.componentIdentity) then
  throw "gas composition duplicated a component"
 let accessible ← supportCount accessible
 let reference ← supportCount reference
 let independent ← supportCount independent
 if accessible.value>reference.value then throw "accessible gas support exceeds its complete reference support"
 pure ⟨component,phase,environment,composition,accessible,reference,independent⟩
set_option genInjectivity false in
inductive AccountInput where
 | account (value : GasComponentExchangeAccount)
 | other

theorem _root_.SFT.Chemistry.RealGasExchange.AccountInput.account.inj : ∀ {value value_1 : SFT.Chemistry.RealGasExchange.GasComponentExchangeAccount},
  SFT.Chemistry.RealGasExchange.AccountInput.account value =
      SFT.Chemistry.RealGasExchange.AccountInput.account value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.RealGasExchange.AccountInput.account.inj_iff : ∀ (value value_1 : SFT.Chemistry.RealGasExchange.GasComponentExchangeAccount),
  SFT.Chemistry.RealGasExchange.AccountInput.account value =
      SFT.Chemistry.RealGasExchange.AccountInput.account value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.RealGasExchange.AccountInput.account.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
inductive SupportSeparation where
 | count (value : PositiveCount)
 | emptyOne

theorem _root_.SFT.Chemistry.RealGasExchange.SupportSeparation.count.inj : ∀ {value value_1 : SFT.Physics.CapabilityValues.PositiveCount},
  SFT.Chemistry.RealGasExchange.SupportSeparation.count value =
      SFT.Chemistry.RealGasExchange.SupportSeparation.count value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.RealGasExchange.SupportSeparation.count.inj_iff : ∀ (value value_1 : SFT.Physics.CapabilityValues.PositiveCount),
  SFT.Chemistry.RealGasExchange.SupportSeparation.count value =
      SFT.Chemistry.RealGasExchange.SupportSeparation.count value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.RealGasExchange.SupportSeparation.count.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure GasInteractionResult where
 relation : HeldLabel
 supportSeparation : SupportSeparation

theorem GasInteractionResult.mk.inj {x0 x1 y0 y1} (h : GasInteractionResult.mk x0 x1 = GasInteractionResult.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem GasInteractionResult.mk.inj_iff {x0 x1 y0 y1} : GasInteractionResult.mk x0 x1 = GasInteractionResult.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact GasInteractionResult.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def exactFugacityEquivalent (input : AccountInput) : Except String Ratio :=
 match input with
 | .account a => .ok ⟨a.accessibleExchangeSupport,a.referenceExchangeSupport⟩
 | .other => .error "fugacity-equivalent relation requires a complete gas exchange account"
def realGasInteractionRelation (input : AccountInput) : Except String GasInteractionResult := do
 let account ← match input with
  | .account a => pure a
  | .other => throw "real-gas relation requires a complete gas exchange account"
 let actual := account.accessibleExchangeSupport.value
 let independent := account.independentlyComposedSupport.value
 if actual==independent then pure ⟨⟨"gas-mixture","independent-support",rfl,rfl⟩,.emptyOne⟩
 else if lower : actual<independent then
  pure ⟨⟨"gas-mixture","interaction-restricted-support",rfl,rfl⟩,.count ⟨independent-actual,SFT.Foundation.ExactCast.subtractPositive independent actual lower⟩⟩
 else if higher : independent<actual then
  pure ⟨⟨"gas-mixture","interaction-expanded-support",rfl,rfl⟩,.count ⟨actual-independent,SFT.Foundation.ExactCast.subtractPositive actual independent higher⟩⟩
 else throw "an SFT count must be a positive counted value"
set_option genInjectivity false in
structure PhaseExchangeResult where
 relation : HeldLabel
 supportSeparation : SupportSeparation

theorem PhaseExchangeResult.mk.inj {x0 x1 y0 y1} (h : PhaseExchangeResult.mk x0 x1 = PhaseExchangeResult.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem PhaseExchangeResult.mk.inj_iff {x0 x1 y0 y1} : PhaseExchangeResult.mk x0 x1 = PhaseExchangeResult.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact PhaseExchangeResult.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def phaseExchangeRelation (input : AccountInput) (partner : CountInput) : Except String PhaseExchangeResult := do
 let (account,partner) ← match input,partner with
  | .account a,.count p => pure (a,p)
  | .other,.other | .other,.count _ | .account _,.other => throw "phase exchange requires complete gas and partner support"
 let gas := account.accessibleExchangeSupport.value
 let partner := partner.value
 if gas==partner then pure ⟨⟨"phase-exchange","balanced",rfl,rfl⟩,.emptyOne⟩
 else if smaller : gas<partner then
  pure ⟨⟨"phase-exchange","partner-expanded",rfl,rfl⟩,.count ⟨partner-gas,SFT.Foundation.ExactCast.subtractPositive partner gas smaller⟩⟩
 else if larger : partner<gas then
  pure ⟨⟨"phase-exchange","gas-expanded",rfl,rfl⟩,.count ⟨gas-partner,SFT.Foundation.ExactCast.subtractPositive gas partner larger⟩⟩
 else throw "an SFT count must be a positive counted value"
def replicatedSupportPreservesGasLaw (input : AccountInput) (partner replication : CountInput) : Except String Bool := do
 let replication ← match replication with
  | .count n => pure n
  | .other => throw "gas-law successor requires exact positive counts"
 let partner ← match partner with
  | .count n => pure n
  | .other => throw "gas-law successor requires exact positive counts"
 let priorRatio ← exactFugacityEquivalent input
 let priorInteraction ← realGasInteractionRelation input
 let priorPhase ← phaseExchangeRelation input (.count partner)
 let account ← match input with
  | .account a => pure a
  | .other => throw "fugacity-equivalent relation requires a complete gas exchange account"
 let multiplyCount := fun (n : PositiveCount) => (⟨n.value*replication.value,Nat.mul_pos n.positive replication.positive⟩ : PositiveCount)
 let replicated ← makeAccount (.held account.componentIdentity) (.held account.gasPhaseIdentity) (.held account.environmentIdentity)
  (account.composition.map CoordinateInput.coordinate)
  (.count (multiplyCount account.accessibleExchangeSupport)) (.count (multiplyCount account.referenceExchangeSupport))
  (.count (multiplyCount account.independentlyComposedSupport))
 let ratio ← exactFugacityEquivalent (.account replicated)
 let interaction ← realGasInteractionRelation (.account replicated)
 let phase ← phaseExchangeRelation (.account replicated) (.count (multiplyCount partner))
 pure (ratio.numerator.value*priorRatio.denominator.value==priorRatio.numerator.value*ratio.denominator.value &&
  equalLabel interaction.relation priorInteraction.relation && equalLabel phase.relation priorPhase.relation)
def composition : List GasCompositionCoordinate := [⟨⟨"chemical-component","component-a",rfl,rfl⟩,.ratio ⟨⟨3,by decide⟩,⟨5,by decide⟩⟩⟩,⟨⟨"chemical-component","component-b",rfl,rfl⟩,.ratio ⟨⟨2,by decide⟩,⟨5,by decide⟩⟩⟩]
def account : GasComponentExchangeAccount := ⟨⟨"chemical-component","component-a",rfl,rfl⟩,⟨"chemical-phase","gas-mixture",rfl,rfl⟩,⟨"chemical-environment","held-temperature-pressure",rfl,rfl⟩,composition,⟨6,by decide⟩,⟨10,by decide⟩,⟨8,by decide⟩⟩
def ratioWitness : Except String Bool := do
 let r ← exactFugacityEquivalent (.account account)
 pure (r.numerator.value*5==3*r.denominator.value)
def interactionWitness : Except String Bool := do
 let r ← realGasInteractionRelation (.account account)
 pure (Text.equal r.relation.label "interaction-restricted-support")
def balanceWitness : Except String Bool := do
 let r ← phaseExchangeRelation (.account account) (.count ⟨6,by decide⟩)
 pure (Text.equal r.relation.label "balanced" && match r.supportSeparation with | .emptyOne => true | .count _ => false)
def successorWitness := replicatedSupportPreservesGasLaw (.account account) (.count ⟨6,by decide⟩) (.count ⟨7,by decide⟩)
theorem exactRatio : ratioWitness=.ok true := rfl
theorem restrictedInteraction : interactionWitness=.ok true := rfl
theorem phaseBalance : balanceWitness=.ok true := rfl
theorem commonReplication : successorWitness=.ok true := rfl
end SFT.Chemistry.RealGasExchange
