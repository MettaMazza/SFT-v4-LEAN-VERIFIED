import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ElectrodePotentialGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Account where
  | rejected | admitted

def accountName : Account → String
  | .rejected => "voltage-answer-only"
  | .admitted => "complete-half-cell-transfer-account"

inductive Reference where
  | rejected | admitted

def referenceName : Reference → String
  | .rejected => "unbound-electrode-number"
  | .admitted => "one-held-reference-electrode"

inductive Condition where
  | rejected | admitted

def conditionName : Condition → String
  | .rejected => "mixed-temperature-or-state"
  | .admitted => "same-held-standard-condition"

inductive Normalization where
  | rejected | admitted

def normalizationName : Normalization → String
  | .rejected => "unnormalized-total-work"
  | .admitted => "exact-work-per-held-transfer-carrier"

inductive Orientation where
  | rejected | admitted

def orientationName : Orientation → String
  | .rejected => "signed-native-number"
  | .admitted => "held-above-below-or-coincident-orientation"

inductive Coincidence where
  | rejected | admitted

def coincidenceName : Coincidence → String
  | .rejected => "numerical-zero-potential"
  | .admitted => "structural-EmptyOne-reference-coincidence"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-standard-potential"
  | .admitted => "complete-standard-potential-reference-vector"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "species-specific-offset"
  | .admitted => "common-work-successor-preserves-order"

set_option genInjectivity false in
structure Candidate where
  account : Account
  reference : Reference
  condition : Condition
  normalization : Normalization
  orientation : Orientation
  coincidence : Coincidence
  record : Record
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


def sourceFields (c : Candidate) : List String := [accountName c.account, referenceName c.reference, conditionName c.condition, normalizationName c.normalization, orientationName c.orientation, coincidenceName c.coincidence, recordName c.record, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "account=" (accountName c.account), SFT.Host.Text.append "reference=" (referenceName c.reference), SFT.Host.Text.append "condition=" (conditionName c.condition), SFT.Host.Text.append "normalization=" (normalizationName c.normalization), SFT.Host.Text.append "orientation=" (orientationName c.orientation), SFT.Host.Text.append "coincidence=" (coincidenceName c.coincidence), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-half-cell-transfer-account__one-held-reference-electrode__same-held-standard-condition__exact-work-per-held-transfer-carrier__held-above-below-or-coincident-orientation__structural-EmptyOne-reference-coincidence__complete-standard-potential-reference-vector__common-work-successor-preserves-order"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (accountName c.account) "complete-half-cell-transfer-account" &&
  SFT.Host.Text.equal (referenceName c.reference) "one-held-reference-electrode" &&
  SFT.Host.Text.equal (conditionName c.condition) "same-held-standard-condition" &&
  SFT.Host.Text.equal (normalizationName c.normalization) "exact-work-per-held-transfer-carrier" &&
  SFT.Host.Text.equal (orientationName c.orientation) "held-above-below-or-coincident-orientation" &&
  SFT.Host.Text.equal (coincidenceName c.coincidence) "structural-EmptyOne-reference-coincidence" &&
  SFT.Host.Text.equal (recordName c.record) "complete-standard-potential-reference-vector" &&
  SFT.Host.Text.equal (extensionName c.extension) "common-work-successor-preserves-order"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (accountName c.account) "complete-half-cell-transfer-account") then "A displayed voltage does not retain the chemical transfer account." else
  if !(SFT.Host.Text.equal (referenceName c.reference) "one-held-reference-electrode") then "An unbound number has no electrode reference." else
  if !(SFT.Host.Text.equal (conditionName c.condition) "same-held-standard-condition") then "Changing conditions destroys comparability." else
  if !(SFT.Host.Text.equal (normalizationName c.normalization) "exact-work-per-held-transfer-carrier") then "Total work changes with carrier multiplicity." else
  if !(SFT.Host.Text.equal (orientationName c.orientation) "held-above-below-or-coincident-orientation") then "A sign imports a negative proof magnitude." else
  if !(SFT.Host.Text.equal (coincidenceName c.coincidence) "structural-EmptyOne-reference-coincidence") then "Numerical zero is not a native magnitude." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-standard-potential-reference-vector") then "A selected value can hide species, phase, uncertainty or estimates." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "common-work-successor-preserves-order") then "A fitted offset adds an unforced rule." else
  "complete-half-cell-transfer-account__one-held-reference-electrode__same-held-standard-condition__exact-work-per-held-transfer-carrier__held-above-below-or-coincident-orientation__structural-EmptyOne-reference-coincidence__complete-standard-potential-reference-vector__common-work-successor-preserves-order"

def generationRule : String := "Generate the literal product of eight registered electrode-potential decisions."
def grammarBoundary : String := "Eight dimensions exhaust account, reference, condition, normalization, orientation, coincidence, record and extension."

def candidates : List Candidate :=
  ([Account.rejected,Account.admitted]).flatMap fun account =>
  ([Reference.rejected,Reference.admitted]).flatMap fun reference =>
  ([Condition.rejected,Condition.admitted]).flatMap fun condition =>
  ([Normalization.rejected,Normalization.admitted]).flatMap fun normalization =>
  ([Orientation.rejected,Orientation.admitted]).flatMap fun orientation =>
  ([Coincidence.rejected,Coincidence.admitted]).flatMap fun coincidence =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨account,reference,condition,normalization,orientation,coincidence,record,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk account reference condition normalization orientation coincidence record extension =>
    have haccount : account ∈ [Account.rejected,Account.admitted] := by
      cases account <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hreference : reference ∈ [Reference.rejected,Reference.admitted] := by
      cases reference <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcondition : condition ∈ [Condition.rejected,Condition.admitted] := by
      cases condition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hnormalization : normalization ∈ [Normalization.rejected,Normalization.admitted] := by
      cases normalization <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horientation : orientation ∈ [Orientation.rejected,Orientation.admitted] := by
      cases orientation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcoincidence : coincidence ∈ [Coincidence.rejected,Coincidence.admitted] := by
      cases coincidence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ account _ haccount
    apply CommonRefinement.memFlatMap _ _ reference _ hreference
    apply CommonRefinement.memFlatMap _ _ condition _ hcondition
    apply CommonRefinement.memFlatMap _ _ normalization _ hnormalization
    apply CommonRefinement.memFlatMap _ _ orientation _ horientation
    apply CommonRefinement.memFlatMap _ _ coincidence _ hcoincidence
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (orientation : Orientation) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,orientation,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,orientation,coincidence,record,extension⟩ := by
 cases orientation <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk account reference condition normalization orientation coincidence record extension =>
  cases account <;> cases reference <;> cases condition <;> cases normalization
  · exact sourceDecisionBlock0000 orientation coincidence record extension
  · exact sourceDecisionBlock0001 orientation coincidence record extension
  · exact sourceDecisionBlock0010 orientation coincidence record extension
  · exact sourceDecisionBlock0011 orientation coincidence record extension
  · exact sourceDecisionBlock0100 orientation coincidence record extension
  · exact sourceDecisionBlock0101 orientation coincidence record extension
  · exact sourceDecisionBlock0110 orientation coincidence record extension
  · exact sourceDecisionBlock0111 orientation coincidence record extension
  · exact sourceDecisionBlock1000 orientation coincidence record extension
  · exact sourceDecisionBlock1001 orientation coincidence record extension
  · exact sourceDecisionBlock1010 orientation coincidence record extension
  · exact sourceDecisionBlock1011 orientation coincidence record extension
  · exact sourceDecisionBlock1100 orientation coincidence record extension
  · exact sourceDecisionBlock1101 orientation coincidence record extension
  · exact sourceDecisionBlock1110 orientation coincidence record extension
  · exact sourceDecisionBlock1111 orientation coincidence record extension

theorem accountCriterion (value : Account) : SFT.Host.Text.equal (accountName value) "complete-half-cell-transfer-account" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem referenceCriterion (value : Reference) : SFT.Host.Text.equal (referenceName value) "one-held-reference-electrode" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conditionCriterion (value : Condition) : SFT.Host.Text.equal (conditionName value) "same-held-standard-condition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem normalizationCriterion (value : Normalization) : SFT.Host.Text.equal (normalizationName value) "exact-work-per-held-transfer-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orientationCriterion (value : Orientation) : SFT.Host.Text.equal (orientationName value) "held-above-below-or-coincident-orientation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem coincidenceCriterion (value : Coincidence) : SFT.Host.Text.equal (coincidenceName value) "structural-EmptyOne-reference-coincidence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-standard-potential-reference-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "common-work-successor-preserves-order" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [accountCriterion, referenceCriterion, conditionCriterion, normalizationCriterion, orientationCriterion, coincidenceCriterion, recordCriterion, extensionCriterion]
  cases c with
  | mk account reference condition normalization orientation coincidence record extension =>
    cases account <;> cases reference <;> cases condition <;> cases normalization <;> cases orientation <;> cases coincidence <;> cases record <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.account = .admitted ∧ c.reference = .admitted ∧ c.condition = .admitted ∧ c.normalization = .admitted ∧ c.orientation = .admitted ∧ c.coincidence = .admitted ∧ c.record = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk account reference condition normalization orientation coincidence record extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem account_rejected_rejected (c : Candidate) (h : c.account = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.account eq
    rw [h] at field
    cases field

theorem reference_rejected_rejected (c : Candidate) (h : c.reference = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.reference eq
    rw [h] at field
    cases field

theorem condition_rejected_rejected (c : Candidate) (h : c.condition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.condition eq
    rw [h] at field
    cases field

theorem normalization_rejected_rejected (c : Candidate) (h : c.normalization = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.normalization eq
    rw [h] at field
    cases field

theorem orientation_rejected_rejected (c : Candidate) (h : c.orientation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.orientation eq
    rw [h] at field
    cases field

theorem coincidence_rejected_rejected (c : Candidate) (h : c.coincidence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.coincidence eq
    rw [h] at field
    cases field

theorem record_rejected_rejected (c : Candidate) (h : c.record = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.record eq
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

end SFT.Chemistry.ElectrodePotentialGrammar
