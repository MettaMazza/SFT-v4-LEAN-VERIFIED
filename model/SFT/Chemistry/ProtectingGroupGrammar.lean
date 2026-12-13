import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ProtectingGroupGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
set_option maxHeartbeats 20000000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "reactive-fragment-only"
  | .admitted => "complete-retained-functional-carrier"

inductive Target where
  | rejected | admitted

def targetName : Target → String
  | .rejected => "named-group-assumption"
  | .admitted => "held-target-function-identity"

inductive Transform where
  | rejected | admitted

def transformName : Transform → String
  | .rejected => "permanent-or-erasing-change"
  | .admitted => "temporary-exact-functional-transform"

inductive Protector where
  | rejected | admitted

def protectorName : Protector → String
  | .rejected => "free-or-discarded-protector"
  | .admitted => "one-retained-protecting-support"

inductive Challenge where
  | rejected | admitted

def challengeName : Challenge → String
  | .rejected => "unverified-inertness-story"
  | .admitted => "held-state-unchanged-under-declared-challenge"

inductive Restore where
  | rejected | admitted

def restoreName : Restore → String
  | .rejected => "approximate-or-renamed-endpoint"
  | .admitted => "exact-source-function-restoration"

inductive Absence where
  | rejected | admitted

def absenceName : Absence → String
  | .rejected => "protector-equals-numerical-zero"
  | .admitted => "endpoint-protector-absence-is-EmptyOne"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "molecule-specific-exception"
  | .admitted => "fresh-carrier-successor-preserves-cycle"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  target : Target
  transform : Transform
  protector : Protector
  challenge : Challenge
  restore : Restore
  absence : Absence
  extension : Extension

theorem Candidate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Candidate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Candidate.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Candidate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Candidate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Candidate.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Candidate.mk.inj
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, targetName c.target, transformName c.transform, protectorName c.protector, challengeName c.challenge, restoreName c.restore, absenceName c.absence, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "target=" (targetName c.target), SFT.Host.Text.append "transform=" (transformName c.transform), SFT.Host.Text.append "protector=" (protectorName c.protector), SFT.Host.Text.append "challenge=" (challengeName c.challenge), SFT.Host.Text.append "restore=" (restoreName c.restore), SFT.Host.Text.append "absence=" (absenceName c.absence), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-retained-functional-carrier__held-target-function-identity__temporary-exact-functional-transform__one-retained-protecting-support__held-state-unchanged-under-declared-challenge__exact-source-function-restoration__endpoint-protector-absence-is-EmptyOne__fresh-carrier-successor-preserves-cycle"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-retained-functional-carrier" &&
  SFT.Host.Text.equal (targetName c.target) "held-target-function-identity" &&
  SFT.Host.Text.equal (transformName c.transform) "temporary-exact-functional-transform" &&
  SFT.Host.Text.equal (protectorName c.protector) "one-retained-protecting-support" &&
  SFT.Host.Text.equal (challengeName c.challenge) "held-state-unchanged-under-declared-challenge" &&
  SFT.Host.Text.equal (restoreName c.restore) "exact-source-function-restoration" &&
  SFT.Host.Text.equal (absenceName c.absence) "endpoint-protector-absence-is-EmptyOne" &&
  SFT.Host.Text.equal (extensionName c.extension) "fresh-carrier-successor-preserves-cycle"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-retained-functional-carrier") then "A fragment cannot certify restoration." else
  if !(SFT.Host.Text.equal (targetName c.target) "held-target-function-identity") then "A name is not an exact target." else
  if !(SFT.Host.Text.equal (transformName c.transform) "temporary-exact-functional-transform") then "A permanent or erasing change is not protection." else
  if !(SFT.Host.Text.equal (protectorName c.protector) "one-retained-protecting-support") then "An untracked protector cannot reverse the step." else
  if !(SFT.Host.Text.equal (challengeName c.challenge) "held-state-unchanged-under-declared-challenge") then "A label alone cannot establish a protected interval." else
  if !(SFT.Host.Text.equal (restoreName c.restore) "exact-source-function-restoration") then "Approximate restoration loses identity." else
  if !(SFT.Host.Text.equal (absenceName c.absence) "endpoint-protector-absence-is-EmptyOne") then "Numerical zero is not structural absence." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "fresh-carrier-successor-preserves-cycle") then "An exception is an extra rule." else
  "complete-retained-functional-carrier__held-target-function-identity__temporary-exact-functional-transform__one-retained-protecting-support__held-state-unchanged-under-declared-challenge__exact-source-function-restoration__endpoint-protector-absence-is-EmptyOne__fresh-carrier-successor-preserves-cycle"

def generationRule : String := "Generate the literal product of eight registered binary protection-cycle decisions."
def grammarBoundary : String := "Eight dimensions exhaust carrier, target, transform, protector, challenge, restore, absence and extension."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Target.rejected,Target.admitted]).flatMap fun target =>
  ([Transform.rejected,Transform.admitted]).flatMap fun transform =>
  ([Protector.rejected,Protector.admitted]).flatMap fun protector =>
  ([Challenge.rejected,Challenge.admitted]).flatMap fun challenge =>
  ([Restore.rejected,Restore.admitted]).flatMap fun restore =>
  ([Absence.rejected,Absence.admitted]).flatMap fun absence =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,target,transform,protector,challenge,restore,absence,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier target transform protector challenge restore absence extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htarget : target ∈ [Target.rejected,Target.admitted] := by
      cases target <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htransform : transform ∈ [Transform.rejected,Transform.admitted] := by
      cases transform <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hprotector : protector ∈ [Protector.rejected,Protector.admitted] := by
      cases protector <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hchallenge : challenge ∈ [Challenge.rejected,Challenge.admitted] := by
      cases challenge <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrestore : restore ∈ [Restore.rejected,Restore.admitted] := by
      cases restore <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have habsence : absence ∈ [Absence.rejected,Absence.admitted] := by
      cases absence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ target _ htarget
    apply CommonRefinement.memFlatMap _ _ transform _ htransform
    apply CommonRefinement.memFlatMap _ _ protector _ hprotector
    apply CommonRefinement.memFlatMap _ _ challenge _ hchallenge
    apply CommonRefinement.memFlatMap _ _ restore _ hrestore
    apply CommonRefinement.memFlatMap _ _ absence _ habsence
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (challenge : Challenge) (restore : Restore) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,challenge,restore,absence,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,challenge,restore,absence,extension⟩ := by
 cases challenge <;> cases restore <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier target transform protector challenge restore absence extension =>
  cases carrier <;> cases target <;> cases transform <;> cases protector
  · exact sourceDecisionBlock0000 challenge restore absence extension
  · exact sourceDecisionBlock0001 challenge restore absence extension
  · exact sourceDecisionBlock0010 challenge restore absence extension
  · exact sourceDecisionBlock0011 challenge restore absence extension
  · exact sourceDecisionBlock0100 challenge restore absence extension
  · exact sourceDecisionBlock0101 challenge restore absence extension
  · exact sourceDecisionBlock0110 challenge restore absence extension
  · exact sourceDecisionBlock0111 challenge restore absence extension
  · exact sourceDecisionBlock1000 challenge restore absence extension
  · exact sourceDecisionBlock1001 challenge restore absence extension
  · exact sourceDecisionBlock1010 challenge restore absence extension
  · exact sourceDecisionBlock1011 challenge restore absence extension
  · exact sourceDecisionBlock1100 challenge restore absence extension
  · exact sourceDecisionBlock1101 challenge restore absence extension
  · exact sourceDecisionBlock1110 challenge restore absence extension
  · exact sourceDecisionBlock1111 challenge restore absence extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-retained-functional-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem targetCriterion (value : Target) : SFT.Host.Text.equal (targetName value) "held-target-function-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem transformCriterion (value : Transform) : SFT.Host.Text.equal (transformName value) "temporary-exact-functional-transform" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem protectorCriterion (value : Protector) : SFT.Host.Text.equal (protectorName value) "one-retained-protecting-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem challengeCriterion (value : Challenge) : SFT.Host.Text.equal (challengeName value) "held-state-unchanged-under-declared-challenge" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem restoreCriterion (value : Restore) : SFT.Host.Text.equal (restoreName value) "exact-source-function-restoration" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem absenceCriterion (value : Absence) : SFT.Host.Text.equal (absenceName value) "endpoint-protector-absence-is-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "fresh-carrier-successor-preserves-cycle" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, targetCriterion, transformCriterion, protectorCriterion, challengeCriterion, restoreCriterion, absenceCriterion, extensionCriterion]
  cases c with
  | mk carrier target transform protector challenge restore absence extension =>
    cases carrier <;> cases target <;> cases transform <;> cases protector <;> cases challenge <;> cases restore <;> cases absence <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.target = .admitted ∧ c.transform = .admitted ∧ c.protector = .admitted ∧ c.challenge = .admitted ∧ c.restore = .admitted ∧ c.absence = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier target transform protector challenge restore absence extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem carrier_rejected_rejected (c : Candidate) (h : c.carrier = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.carrier eq
    rw [h] at field
    cases field

theorem cycle_rejected_rejected (c : Candidate) (h : c.target = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.target eq
    rw [h] at field
    cases field

theorem supports_rejected_rejected (c : Candidate) (h : c.transform = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.transform eq
    rw [h] at field
    cases field

theorem transition_rejected_rejected (c : Candidate) (h : c.protector = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.protector eq
    rw [h] at field
    cases field

theorem phase_rejected_rejected (c : Candidate) (h : c.challenge = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.challenge eq
    rw [h] at field
    cases field

theorem stereochemistry_rejected_rejected (c : Candidate) (h : c.restore = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.restore eq
    rw [h] at field
    cases field

theorem observation_rejected_rejected (c : Candidate) (h : c.absence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.absence eq
    rw [h] at field
    cases field

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Chemistry.ProtectingGroupGrammar
