import SFT.Chemistry.SelectivityDistribution
namespace SFT.Chemistry.ProtectingGroup
open SFT.Host SFT.Physics.CapabilityValues
open DihedralTorsion (equalLabel distinctAtoms)
set_option genInjectivity false in
inductive Protector where
 | emptyOne
 | held (label : HeldLabel)

theorem _root_.SFT.Chemistry.ProtectingGroup.Protector.held.inj : ∀ {label label_1 : SFT.Physics.CapabilityValues.HeldLabel},
  SFT.Chemistry.ProtectingGroup.Protector.held label = SFT.Chemistry.ProtectingGroup.Protector.held label_1 →
    label = label_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ProtectingGroup.Protector.held.inj_iff : ∀ (label label_1 : SFT.Physics.CapabilityValues.HeldLabel),
  SFT.Chemistry.ProtectingGroup.Protector.held label = SFT.Chemistry.ProtectingGroup.Protector.held label_1 ↔
    label = label_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ProtectingGroup.Protector.held.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure FunctionalState where
 carrier : List HeldLabel
 function : HeldLabel
 protector : Protector

theorem FunctionalState.mk.inj {x0 x1 x2 y0 y1 y2} (h : FunctionalState.mk x0 x1 x2 = FunctionalState.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem FunctionalState.mk.inj_iff {x0 x1 x2 y0 y1 y2} : FunctionalState.mk x0 x1 x2 = FunctionalState.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact FunctionalState.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def sameCarrier (a b : List HeldLabel) : Bool :=
 a.length == b.length && (a.zip b).all (fun (x,y) => equalLabel x y)
def sameProtector : Protector → Protector → Bool
 | .emptyOne,.emptyOne => true
 | .held a,.held b => equalLabel a b
 | .emptyOne,.held _ | .held _,.emptyOne => false
def absent : Protector → Bool
 | .emptyOne => true
 | .held _ => false
def sameState (a b : FunctionalState) : Bool :=
 sameCarrier a.carrier b.carrier && equalLabel a.function b.function && sameProtector a.protector b.protector
def functionalState (carrier : List HeldLabel) (function : HeldLabel) (protector : Protector) : Except String FunctionalState := do
 if carrier.isEmpty || !distinctAtoms carrier || carrier.any (fun x => !Text.equal x.family "protected-carrier-occurrence") then
  throw "functional state requires a complete distinct carrier"
 if !Text.equal function.family "functional-state" then throw "functional state label is invalid"
 match protector with
 | .emptyOne => pure ()
 | .held h => if !Text.equal h.family "protecting-held-support" then throw "protector must be held or EmptyOne" else pure ()
 return ⟨carrier,function,protector⟩
set_option genInjectivity false in
structure ReversibleProtectionCycle where
 source : FunctionalState
 protectedState : FunctionalState
 challenged : FunctionalState
 restored : FunctionalState
 retainedProtector : HeldLabel

theorem ReversibleProtectionCycle.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : ReversibleProtectionCycle.mk x0 x1 x2 x3 x4 = ReversibleProtectionCycle.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem ReversibleProtectionCycle.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : ReversibleProtectionCycle.mk x0 x1 x2 x3 x4 = ReversibleProtectionCycle.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact ReversibleProtectionCycle.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def forcedCycle (source protectedState challenged restored : FunctionalState) : Except String ReversibleProtectionCycle := do
 if !absent source.protector || !absent restored.protector then throw "unprotected endpoints require structural absence"
 if !sameCarrier source.carrier protectedState.carrier || !sameCarrier protectedState.carrier challenged.carrier || !sameCarrier challenged.carrier restored.carrier then
  throw "protection cycle must retain the complete carrier"
 let retained ← match protectedState.protector with
  | .emptyOne => throw "protected state must retain one exact protecting support"
  | .held label => pure label
 if !sameProtector protectedState.protector challenged.protector then throw "protected state must retain one exact protecting support"
 if !equalLabel protectedState.function challenged.function then throw "challenge cannot silently change the protected function"
 if equalLabel source.function protectedState.function || !equalLabel source.function restored.function then
  throw "temporary transform must change and exactly restore the functional state"
 return ⟨source,protectedState,challenged,restored,retained⟩
def sameCycle (a b : ReversibleProtectionCycle) : Bool :=
 sameState a.source b.source && sameState a.protectedState b.protectedState && sameState a.challenged b.challenged &&
 sameState a.restored b.restored && equalLabel a.retainedProtector b.retainedProtector
def exampleCycle : Except String ReversibleProtectionCycle := do
 let carrier ← ["a","b","c"].mapM (heldLabel "protected-carrier-occurrence")
 let exposed ← heldLabel "functional-state" "exposed"
 let hidden ← heldLabel "functional-state" "protected"
 let group ← heldLabel "protecting-held-support" "p"
 forcedCycle (← functionalState carrier exposed .emptyOne) (← functionalState carrier hidden (.held group))
  (← functionalState carrier hidden (.held group)) (← functionalState carrier exposed .emptyOne)
def witnesses : Except String (List Bool) := do
 let cycle ← exampleCycle
 let wrongState ← functionalState cycle.restored.carrier (← heldLabel "functional-state" "wrong") .emptyOne
 let wrong := match forcedCycle cycle.source cycle.protectedState cycle.challenged wrongState with
  | .error _ => true
  | .ok _ => false
 let erasedState ← functionalState cycle.protectedState.carrier cycle.protectedState.function .emptyOne
 let erased := match forcedCycle cycle.source erasedState cycle.challenged cycle.restored with
  | .error _ => true
  | .ok _ => false
 return [sameCarrier cycle.source.carrier cycle.restored.carrier,
  Text.equal cycle.source.function.family "functional-state",
  !equalLabel cycle.source.function cycle.protectedState.function,
  sameProtector cycle.protectedState.protector cycle.challenged.protector && sameProtector cycle.challenged.protector (.held cycle.retainedProtector),
  sameState cycle.protectedState cycle.challenged,
  equalLabel cycle.source.function cycle.restored.function,
  absent cycle.source.protector && absent cycle.restored.protector,
  wrong,erased,sameCycle cycle cycle]
theorem originalTenWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true,true,true] := by rfl
end SFT.Chemistry.ProtectingGroup
