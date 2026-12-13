import SFT.Physics.CapabilityValues
namespace SFT.Chemistry.JointCorrelationObservation
open SFT.Host SFT.Physics.CapabilityValues
set_option genInjectivity false in
structure Observation where
 sourceIdentity : HeldLabel
 speciesIdentity : HeldLabel
 stateIdentity : HeldLabel
 jointSupportRole : HeldLabel
 positiveEnergySeparation : Value
 positiveUncertaintyOrAbsence : Value

theorem Observation.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Observation.mk x0 x1 x2 x3 x4 x5 = Observation.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Observation.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Observation.mk x0 x1 x2 x3 x4 x5 = Observation.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Observation.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def isRatio : Value → Bool
 | .ratio _ _ => true
 | .emptyOne _ | .count _ | .label _ | .word _ | .pair _ _ | .table _ => false
def isUncertainty : Value → Bool
 | .emptyOne _ | .ratio _ _ => true
 | .count _ | .label _ | .word _ | .pair _ _ | .table _ => false
def validate (s : Observation) : Except String Observation :=
 match Text.equal s.sourceIdentity.family "external-source" with
 | false => .error "dissociation observation requires a retained external source"
 | true => match Text.equal s.speciesIdentity.family "chemical-species" with
  | false => .error "dissociation observation requires a retained species"
  | true => match Text.equal s.stateIdentity.family "molecular-state" with
   | false => .error "dissociation observation requires a retained state"
   | true => match Text.equal s.jointSupportRole.family "joint-support-role" with
    | false => .error "dissociation observation requires a retained joint-support role"
    | true => match isRatio s.positiveEnergySeparation with
     | false => .error "dissociation separation must be an exact positive external record"
     | true => match isUncertainty s.positiveUncertaintyOrAbsence with
      | false => .error "uncertainty must be an exact positive record or structural absence"
      | true => .ok s

theorem acceptedEnergyRatio (s result : Observation) (h : validate s = .ok result) :
 isRatio result.positiveEnergySeparation = true := by
 unfold validate at h
 split at h
 · cases h
 · split at h
   · cases h
   · split at h
     · cases h
     · split at h
       · cases h
       · split at h
         · cases h
         · split at h
           · cases h
           · cases h; assumption

theorem acceptedUncertainty (s result : Observation) (h : validate s = .ok result) :
 isUncertainty result.positiveUncertaintyOrAbsence = true := by
 unfold validate at h
 split at h
 · cases h
 · split at h
   · cases h
   · split at h
     · cases h
     · split at h
       · cases h
       · split at h
         · cases h
         · split at h
           · cases h
           · cases h; assumption
-- Source uncertainty input after host int conversion, retaining the literal
-- absence branch separately. Host conversion failures propagate before ratio construction.
set_option genInjectivity false in
inductive UncertaintyInput where
 | absence
 | converted : Except String Int → UncertaintyInput

theorem _root_.SFT.Chemistry.JointCorrelationObservation.UncertaintyInput.converted.inj : ∀ {a a_1 : Except String Int},
  SFT.Chemistry.JointCorrelationObservation.UncertaintyInput.converted a =
      SFT.Chemistry.JointCorrelationObservation.UncertaintyInput.converted a_1 →
    a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.JointCorrelationObservation.UncertaintyInput.converted.inj_iff : ∀ (a a_1 : Except String Int),
  SFT.Chemistry.JointCorrelationObservation.UncertaintyInput.converted a =
      SFT.Chemistry.JointCorrelationObservation.UncertaintyInput.converted a_1 ↔
    a = a_1 := by
  intros
  constructor
  · exact SFT.Chemistry.JointCorrelationObservation.UncertaintyInput.converted.inj
  · rintro rfl
    rfl

def uncertaintyInt : UncertaintyInput → Except String Int
 | .absence => .error "invalid literal for int() with base 10: 'absence'"
 | .converted result => result

def positiveRatio (numerator denominator : Int) : Except String Value := do
 let n ← count numerator.toNat
 let d ← count denominator.toNat
 return .ratio n d

def dissociationObservation (source species state role : String)
 (valueNumerator valueDenominator : Int) (uncertaintyNumerator uncertaintyDenominator : UncertaintyInput) : Except String Observation := do
 let uncertainty ← match uncertaintyNumerator with
  | .absence => match uncertaintyDenominator with
   | .absence => .ok (.emptyOne "empty-One")
   | .converted _ => .error "invalid literal for int() with base 10: 'absence'"
  | .converted n => do
   let ni ← n
   let di ← uncertaintyInt uncertaintyDenominator
   positiveRatio ni di
 let sourceIdentity ← heldLabel "external-source" source
 let speciesIdentity ← heldLabel "chemical-species" species
 let stateIdentity ← heldLabel "molecular-state" state
 let jointSupportRole ← heldLabel "joint-support-role" role
 let energy ← positiveRatio valueNumerator valueDenominator
 validate ⟨sourceIdentity,speciesIdentity,stateIdentity,jointSupportRole,energy,uncertainty⟩
end SFT.Chemistry.JointCorrelationObservation
