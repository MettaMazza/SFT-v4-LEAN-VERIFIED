import SFT.Chemistry.PhaseRule
namespace SFT.Chemistry.OneComponentPhaseBoundary
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion
abbrev LabelInput := MolecularFormationEnergy.LabelInput
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
-- Exact operations from pinned one_component_phase_boundary_law_v1.py.
set_option genInjectivity false in
structure OneComponentCoexistencePoint where
 componentIdentity : HeldLabel
 firstPhaseIdentity : HeldLabel
 secondPhaseIdentity : HeldLabel
 temperatureSupport : PositiveCount
 pressureSupport : PositiveCount
 firstPhaseExchangeSupport : PositiveCount
 secondPhaseExchangeSupport : PositiveCount

theorem OneComponentCoexistencePoint.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : OneComponentCoexistencePoint.mk x0 x1 x2 x3 x4 x5 x6 = OneComponentCoexistencePoint.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem OneComponentCoexistencePoint.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : OneComponentCoexistencePoint.mk x0 x1 x2 x3 x4 x5 x6 = OneComponentCoexistencePoint.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact OneComponentCoexistencePoint.mk.inj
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
inductive CountInput where
 | count (value : PositiveCount)
 | other

theorem _root_.SFT.Chemistry.OneComponentPhaseBoundary.CountInput.count.inj : ∀ {value value_1 : SFT.Physics.CapabilityValues.PositiveCount},
  SFT.Chemistry.OneComponentPhaseBoundary.CountInput.count value =
      SFT.Chemistry.OneComponentPhaseBoundary.CountInput.count value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.OneComponentPhaseBoundary.CountInput.count.inj_iff : ∀ (value value_1 : SFT.Physics.CapabilityValues.PositiveCount),
  SFT.Chemistry.OneComponentPhaseBoundary.CountInput.count value =
      SFT.Chemistry.OneComponentPhaseBoundary.CountInput.count value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.OneComponentPhaseBoundary.CountInput.count.inj
  · rintro rfl
    rfl
def identityField (v : LabelInput) (family : String) : Except String HeldLabel := match v with
 | .held label => if Text.equal label.family family then .ok label else .error "coexistence point lost its held component or phase identity"
 | .other => .error "coexistence point lost its held component or phase identity"
def supportCount (v : CountInput) : Except String PositiveCount := match v with
 | .count n => .ok n
 | .other => .error "coexistence point requires exact positive support"
def makePoint (component first second : LabelInput) (temperature pressure firstExchange secondExchange : CountInput) : Except String OneComponentCoexistencePoint := do
 let component ← identityField component "chemical-component"
 let first ← identityField first "chemical-phase"
 let second ← identityField second "chemical-phase"
 if equalLabel first second then throw "coexistence requires two distinct held phases"
 let t ← supportCount temperature
 let p ← supportCount pressure
 let a ← supportCount firstExchange
 let b ← supportCount secondExchange
 pure ⟨component,first,second,t,p,a,b⟩
set_option genInjectivity false in
inductive PointInput where
 | point (value : OneComponentCoexistencePoint)
 | other

theorem _root_.SFT.Chemistry.OneComponentPhaseBoundary.PointInput.point.inj : ∀ {value value_1 : SFT.Chemistry.OneComponentPhaseBoundary.OneComponentCoexistencePoint},
  SFT.Chemistry.OneComponentPhaseBoundary.PointInput.point value =
      SFT.Chemistry.OneComponentPhaseBoundary.PointInput.point value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.OneComponentPhaseBoundary.PointInput.point.inj_iff : ∀ (value value_1 : SFT.Chemistry.OneComponentPhaseBoundary.OneComponentCoexistencePoint),
  SFT.Chemistry.OneComponentPhaseBoundary.PointInput.point value =
      SFT.Chemistry.OneComponentPhaseBoundary.PointInput.point value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.OneComponentPhaseBoundary.PointInput.point.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
inductive Separation where
 | count (value : PositiveCount)
 | emptyOne

theorem _root_.SFT.Chemistry.OneComponentPhaseBoundary.Separation.count.inj : ∀ {value value_1 : SFT.Physics.CapabilityValues.PositiveCount},
  SFT.Chemistry.OneComponentPhaseBoundary.Separation.count value =
      SFT.Chemistry.OneComponentPhaseBoundary.Separation.count value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.OneComponentPhaseBoundary.Separation.count.inj_iff : ∀ (value value_1 : SFT.Physics.CapabilityValues.PositiveCount),
  SFT.Chemistry.OneComponentPhaseBoundary.Separation.count value =
      SFT.Chemistry.OneComponentPhaseBoundary.Separation.count value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.OneComponentPhaseBoundary.Separation.count.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure ExchangeBalanceResult where
 relation : HeldLabel
 separation : Separation

theorem ExchangeBalanceResult.mk.inj {x0 x1 y0 y1} (h : ExchangeBalanceResult.mk x0 x1 = ExchangeBalanceResult.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem ExchangeBalanceResult.mk.inj_iff {x0 x1 y0 y1} : ExchangeBalanceResult.mk x0 x1 = ExchangeBalanceResult.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact ExchangeBalanceResult.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def coexistenceExchangeBalance (input : PointInput) : Except String ExchangeBalanceResult := do
 let point ← match input with
 | .point p => pure p
 | .other => throw "exchange balance requires a complete coexistence point"
 let first := point.firstPhaseExchangeSupport.value
 let second := point.secondPhaseExchangeSupport.value
 if first==second then pure ⟨⟨"phase-exchange","balanced",rfl,rfl⟩,.emptyOne⟩
 else if h : first<second then pure ⟨⟨"phase-exchange","second-expanded",rfl,rfl⟩,.count ⟨second-first,SFT.Foundation.ExactCast.subtractPositive second first h⟩⟩
 else if h : second<first then pure ⟨⟨"phase-exchange","first-expanded",rfl,rfl⟩,.count ⟨first-second,SFT.Foundation.ExactCast.subtractPositive first second h⟩⟩
 else throw "an SFT count must be a positive counted value"
def oneComponentTwoPhaseDegreeSupportIsOne (point : OneComponentCoexistencePoint) : Except String Bool := do
 let account ← PhaseRule.makeAccount [.held point.componentIdentity] [.held point.firstPhaseIdentity,.held point.secondPhaseIdentity]
  (PhaseRule.environment.map MolecularFormationEnergy.LabelInput.held)
 let support ← PhaseRule.independentDegreeSupport (.account account)
 pure (match support with | .positive _ n => n.value==1 | .emptyOne => false)
def isOrderedCoexistenceSuccessor (prior successor : PointInput) : Except String Bool := do
 let (prior,successor) ← match prior,successor with
 | .point p,.point s => pure (p,s)
 | .other,.other | .other,.point _ | .point _,.other => throw "coexistence succession requires two complete points"
 if !equalLabel prior.componentIdentity successor.componentIdentity ||
  !equalLabel prior.firstPhaseIdentity successor.firstPhaseIdentity ||
  !equalLabel prior.secondPhaseIdentity successor.secondPhaseIdentity then
  throw "coexistence succession changed its component or phase pair"
 let a ← coexistenceExchangeBalance (.point prior)
 let b ← coexistenceExchangeBalance (.point successor)
 if !Text.equal a.relation.label "balanced" || !Text.equal b.relation.label "balanced" then
  throw "coexistence succession requires exact exchange balance at both points"
 pure (successor.temperatureSupport.value>prior.temperatureSupport.value && successor.pressureSupport.value>prior.pressureSupport.value)
set_option genInjectivity false in
structure FiniteOneComponentBoundary where
 points : List OneComponentCoexistencePoint

theorem FiniteOneComponentBoundary.mk.inj {x0 y0} (h : FiniteOneComponentBoundary.mk x0 = FiniteOneComponentBoundary.mk y0) : x0 = y0 := by
  cases h
  exact rfl

theorem FiniteOneComponentBoundary.mk.inj_iff {x0 y0} : FiniteOneComponentBoundary.mk x0 = FiniteOneComponentBoundary.mk y0 ↔ x0 = y0 := by
  constructor
  · exact FiniteOneComponentBoundary.mk.inj
  · intro h0
    cases h0
    rfl

def makeBoundary (points : List PointInput) : Except String FiniteOneComponentBoundary := do
 if points.isEmpty then throw "a finite coexistence boundary requires positive point support"
 let rec checkBalance : List PointInput → Except String Unit
  | [] => pure ()
  | point::rest => do
   let balance ← coexistenceExchangeBalance point
   if !Text.equal balance.relation.label "balanced" then throw "every phase-boundary point must preserve exact exchange balance"
   checkBalance rest
 checkBalance points
 let points ← points.mapM fun p => match p with
  | .point p => pure p
  | .other => throw "exchange balance requires a complete coexistence point"
 let rec checkDegrees : List OneComponentCoexistencePoint → Except String Unit
  | [] => pure ()
  | point::rest => do
   let degree ← oneComponentTwoPhaseDegreeSupportIsOne point
   if !degree then throw "one-component two-phase boundary lost its single degree support"
   checkDegrees rest
 checkDegrees points
 let rec checkSuccessors : List (OneComponentCoexistencePoint × OneComponentCoexistencePoint) → Except String Unit
  | [] => pure ()
  | (prior,successor)::rest => do
   let ordered ← isOrderedCoexistenceSuccessor (.point prior) (.point successor)
   if !ordered then throw "finite coexistence points are not exact ordered successors"
   checkSuccessors rest
 checkSuccessors (points.zip (points.drop 1))
 pure ⟨points⟩
set_option genInjectivity false in
inductive BoundaryInput where
 | boundary (value : FiniteOneComponentBoundary)
 | other

theorem _root_.SFT.Chemistry.OneComponentPhaseBoundary.BoundaryInput.boundary.inj : ∀ {value value_1 : SFT.Chemistry.OneComponentPhaseBoundary.FiniteOneComponentBoundary},
  SFT.Chemistry.OneComponentPhaseBoundary.BoundaryInput.boundary value =
      SFT.Chemistry.OneComponentPhaseBoundary.BoundaryInput.boundary value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.OneComponentPhaseBoundary.BoundaryInput.boundary.inj_iff : ∀ (value value_1 : SFT.Chemistry.OneComponentPhaseBoundary.FiniteOneComponentBoundary),
  SFT.Chemistry.OneComponentPhaseBoundary.BoundaryInput.boundary value =
      SFT.Chemistry.OneComponentPhaseBoundary.BoundaryInput.boundary value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.OneComponentPhaseBoundary.BoundaryInput.boundary.inj
  · rintro rfl
    rfl
def appendCoexistenceSuccessor (input : BoundaryInput) (successor : PointInput) : Except String FiniteOneComponentBoundary := do
 let boundary ← match input with
 | .boundary b => pure b
 | .other => throw "coexistence extension requires a finite boundary"
 makeBoundary ((boundary.points.map PointInput.point) ++ [successor])
def commonSupportReplicationPreservesBoundary (input : BoundaryInput) (replication : CountInput) : Except String Bool := do
 let (boundary,factor) ← match input,replication with
 | .boundary b,.count n => pure (b,n)
 | .other,.other | .other,.count _ | .boundary _,.other => throw "boundary replication requires exact positive support"
 let mul := fun (n : PositiveCount) => (⟨n.value*factor.value,Nat.mul_pos n.positive factor.positive⟩ : PositiveCount)
 let points ← boundary.points.mapM fun point => makePoint (.held point.componentIdentity) (.held point.firstPhaseIdentity) (.held point.secondPhaseIdentity)
  (.count (mul point.temperatureSupport)) (.count (mul point.pressureSupport)) (.count (mul point.firstPhaseExchangeSupport)) (.count (mul point.secondPhaseExchangeSupport))
 let replicated ← makeBoundary (points.map PointInput.point)
 pure (replicated.points.length==boundary.points.length)
def witnessPoint (temperature pressure exchange : PositiveCount) : OneComponentCoexistencePoint :=
 ⟨⟨"chemical-component","component-a",rfl,rfl⟩,⟨"chemical-phase","liquid",rfl,rfl⟩,⟨"chemical-phase","vapor",rfl,rfl⟩,temperature,pressure,exchange,exchange⟩
def first := witnessPoint ⟨3,by decide⟩ ⟨2,by decide⟩ ⟨5,by decide⟩
def second := witnessPoint ⟨5,by decide⟩ ⟨4,by decide⟩ ⟨7,by decide⟩
def third := witnessPoint ⟨8,by decide⟩ ⟨7,by decide⟩ ⟨9,by decide⟩
def balanceWitness : Except String Bool := do
 let b ← coexistenceExchangeBalance (.point first)
 pure (match b.separation with | .emptyOne => true | .count _ => false)
def degreeWitness := oneComponentTwoPhaseDegreeSupportIsOne first
def orderedWitness := isOrderedCoexistenceSuccessor (.point first) (.point second)
def extensionWitness : Except String Bool := do
 let boundary ← makeBoundary [.point first,.point second]
 let appended ← appendCoexistenceSuccessor (.boundary boundary) (.point third)
 let replicated ← commonSupportReplicationPreservesBoundary (.boundary boundary) (.count ⟨6,by decide⟩)
 pure (appended.points.length==3 && replicated)
theorem balancedExchange : balanceWitness=.ok true := rfl
theorem singleDegree : degreeWitness=.ok true := rfl
theorem orderedSuccessor : orderedWitness=.ok true := rfl
theorem appendAndReplicate : extensionWitness=.ok true := rfl
end SFT.Chemistry.OneComponentPhaseBoundary
