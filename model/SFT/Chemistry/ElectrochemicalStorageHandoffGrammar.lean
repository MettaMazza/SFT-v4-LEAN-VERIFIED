import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ElectrochemicalStorageHandoffGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Subject where
  | rejected | admitted

def subjectName : Subject → String
  | .rejected => "anonymous-storage-number"
  | .admitted => "complete-storage-coordinate-custody"

inductive Chemistry where
  | rejected | admitted

def chemistryName : Chemistry → String
  | .rejected => "chemistry-owns-device-performance"
  | .admitted => "chemistry-owns-species-reactions"

inductive Materials where
  | rejected | admitted

def materialsName : Materials → String
  | .rejected => "materials-owns-reaction-law"
  | .admitted => "materials-own-bulk-device-response"

inductive Engineering where
  | rejected | admitted

def engineeringName : Engineering → String
  | .rejected => "engineering-owns-natural-law"
  | .admitted => "engineering-owns-implementation"

inductive Ownership where
  | rejected | admitted

def ownershipName : Ownership → String
  | .rejected => "overlapping-branch-ownership"
  | .admitted => "exactly-one-owner-per-coordinate"

inductive Handoff where
  | rejected | admitted

def handoffName : Handoff → String
  | .rejected => "untraced-cross-branch-use"
  | .admitted => "explicit-directed-claim-handoff"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-device-summary"
  | .admitted => "complete-chemistry-material-record-pair"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "application-redefines-ownership"
  | .admitted => "new-coordinate-requires-new-unique-owner"

set_option genInjectivity false in
structure Candidate where
  subject : Subject
  chemistry : Chemistry
  materials : Materials
  engineering : Engineering
  ownership : Ownership
  handoff : Handoff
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


def sourceFields (c : Candidate) : List String := [subjectName c.subject, chemistryName c.chemistry, materialsName c.materials, engineeringName c.engineering, ownershipName c.ownership, handoffName c.handoff, recordName c.record, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "subject=" (subjectName c.subject), SFT.Host.Text.append "chemistry=" (chemistryName c.chemistry), SFT.Host.Text.append "materials=" (materialsName c.materials), SFT.Host.Text.append "engineering=" (engineeringName c.engineering), SFT.Host.Text.append "ownership=" (ownershipName c.ownership), SFT.Host.Text.append "handoff=" (handoffName c.handoff), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-storage-coordinate-custody__chemistry-owns-species-reactions__materials-own-bulk-device-response__engineering-owns-implementation__exactly-one-owner-per-coordinate__explicit-directed-claim-handoff__complete-chemistry-material-record-pair__new-coordinate-requires-new-unique-owner"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (subjectName c.subject) "complete-storage-coordinate-custody" &&
  SFT.Host.Text.equal (chemistryName c.chemistry) "chemistry-owns-species-reactions" &&
  SFT.Host.Text.equal (materialsName c.materials) "materials-own-bulk-device-response" &&
  SFT.Host.Text.equal (engineeringName c.engineering) "engineering-owns-implementation" &&
  SFT.Host.Text.equal (ownershipName c.ownership) "exactly-one-owner-per-coordinate" &&
  SFT.Host.Text.equal (handoffName c.handoff) "explicit-directed-claim-handoff" &&
  SFT.Host.Text.equal (recordName c.record) "complete-chemistry-material-record-pair" &&
  SFT.Host.Text.equal (extensionName c.extension) "new-coordinate-requires-new-unique-owner"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (subjectName c.subject) "complete-storage-coordinate-custody") then "A device number loses the chemical/material subject." else
  if !(SFT.Host.Text.equal (chemistryName c.chemistry) "chemistry-owns-species-reactions") then "Bulk response exceeds Chemistry ownership." else
  if !(SFT.Host.Text.equal (materialsName c.materials) "materials-own-bulk-device-response") then "Reaction identity exceeds Materials ownership." else
  if !(SFT.Host.Text.equal (engineeringName c.engineering) "engineering-owns-implementation") then "Implementation does not select natural law." else
  if !(SFT.Host.Text.equal (ownershipName c.ownership) "exactly-one-owner-per-coordinate") then "Duplicate ownership destroys exact provenance." else
  if !(SFT.Host.Text.equal (handoffName c.handoff) "explicit-directed-claim-handoff") then "An untraced use loses dependency custody." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-chemistry-material-record-pair") then "One summary hides chemical and material records." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "new-coordinate-requires-new-unique-owner") then "An application cannot change branch law." else
  "complete-storage-coordinate-custody__chemistry-owns-species-reactions__materials-own-bulk-device-response__engineering-owns-implementation__exactly-one-owner-per-coordinate__explicit-directed-claim-handoff__complete-chemistry-material-record-pair__new-coordinate-requires-new-unique-owner"

def generationRule : String := "Generate the literal product of eight registered storage-handoff decisions."
def grammarBoundary : String := "Eight dimensions exhaust subject, Chemistry scope, Materials scope, Engineering scope, ownership, handoff, record and extension."

def candidates : List Candidate :=
  ([Subject.rejected,Subject.admitted]).flatMap fun subject =>
  ([Chemistry.rejected,Chemistry.admitted]).flatMap fun chemistry =>
  ([Materials.rejected,Materials.admitted]).flatMap fun materials =>
  ([Engineering.rejected,Engineering.admitted]).flatMap fun engineering =>
  ([Ownership.rejected,Ownership.admitted]).flatMap fun ownership =>
  ([Handoff.rejected,Handoff.admitted]).flatMap fun handoff =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨subject,chemistry,materials,engineering,ownership,handoff,record,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk subject chemistry materials engineering ownership handoff record extension =>
    have hsubject : subject ∈ [Subject.rejected,Subject.admitted] := by
      cases subject <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hchemistry : chemistry ∈ [Chemistry.rejected,Chemistry.admitted] := by
      cases chemistry <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmaterials : materials ∈ [Materials.rejected,Materials.admitted] := by
      cases materials <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hengineering : engineering ∈ [Engineering.rejected,Engineering.admitted] := by
      cases engineering <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hownership : ownership ∈ [Ownership.rejected,Ownership.admitted] := by
      cases ownership <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hhandoff : handoff ∈ [Handoff.rejected,Handoff.admitted] := by
      cases handoff <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ subject _ hsubject
    apply CommonRefinement.memFlatMap _ _ chemistry _ hchemistry
    apply CommonRefinement.memFlatMap _ _ materials _ hmaterials
    apply CommonRefinement.memFlatMap _ _ engineering _ hengineering
    apply CommonRefinement.memFlatMap _ _ ownership _ hownership
    apply CommonRefinement.memFlatMap _ _ handoff _ hhandoff
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (ownership : Ownership) (handoff : Handoff) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,ownership,handoff,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,ownership,handoff,record,extension⟩ := by
 cases ownership <;> cases handoff <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk subject chemistry materials engineering ownership handoff record extension =>
  cases subject <;> cases chemistry <;> cases materials <;> cases engineering
  · exact sourceDecisionBlock0000 ownership handoff record extension
  · exact sourceDecisionBlock0001 ownership handoff record extension
  · exact sourceDecisionBlock0010 ownership handoff record extension
  · exact sourceDecisionBlock0011 ownership handoff record extension
  · exact sourceDecisionBlock0100 ownership handoff record extension
  · exact sourceDecisionBlock0101 ownership handoff record extension
  · exact sourceDecisionBlock0110 ownership handoff record extension
  · exact sourceDecisionBlock0111 ownership handoff record extension
  · exact sourceDecisionBlock1000 ownership handoff record extension
  · exact sourceDecisionBlock1001 ownership handoff record extension
  · exact sourceDecisionBlock1010 ownership handoff record extension
  · exact sourceDecisionBlock1011 ownership handoff record extension
  · exact sourceDecisionBlock1100 ownership handoff record extension
  · exact sourceDecisionBlock1101 ownership handoff record extension
  · exact sourceDecisionBlock1110 ownership handoff record extension
  · exact sourceDecisionBlock1111 ownership handoff record extension

theorem subjectCriterion (value : Subject) : SFT.Host.Text.equal (subjectName value) "complete-storage-coordinate-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem chemistryCriterion (value : Chemistry) : SFT.Host.Text.equal (chemistryName value) "chemistry-owns-species-reactions" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem materialsCriterion (value : Materials) : SFT.Host.Text.equal (materialsName value) "materials-own-bulk-device-response" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem engineeringCriterion (value : Engineering) : SFT.Host.Text.equal (engineeringName value) "engineering-owns-implementation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem ownershipCriterion (value : Ownership) : SFT.Host.Text.equal (ownershipName value) "exactly-one-owner-per-coordinate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem handoffCriterion (value : Handoff) : SFT.Host.Text.equal (handoffName value) "explicit-directed-claim-handoff" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-chemistry-material-record-pair" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "new-coordinate-requires-new-unique-owner" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [subjectCriterion, chemistryCriterion, materialsCriterion, engineeringCriterion, ownershipCriterion, handoffCriterion, recordCriterion, extensionCriterion]
  cases c with
  | mk subject chemistry materials engineering ownership handoff record extension =>
    cases subject <;> cases chemistry <;> cases materials <;> cases engineering <;> cases ownership <;> cases handoff <;> cases record <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.subject = .admitted ∧ c.chemistry = .admitted ∧ c.materials = .admitted ∧ c.engineering = .admitted ∧ c.ownership = .admitted ∧ c.handoff = .admitted ∧ c.record = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk subject chemistry materials engineering ownership handoff record extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem subject_rejected_rejected (c : Candidate) (h : c.subject = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.subject eq
    rw [h] at field
    cases field

theorem chemistry_rejected_rejected (c : Candidate) (h : c.chemistry = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.chemistry eq
    rw [h] at field
    cases field

theorem materials_rejected_rejected (c : Candidate) (h : c.materials = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.materials eq
    rw [h] at field
    cases field

theorem engineering_rejected_rejected (c : Candidate) (h : c.engineering = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.engineering eq
    rw [h] at field
    cases field

theorem ownership_rejected_rejected (c : Candidate) (h : c.ownership = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.ownership eq
    rw [h] at field
    cases field

theorem handoff_rejected_rejected (c : Candidate) (h : c.handoff = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.handoff eq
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

end SFT.Chemistry.ElectrochemicalStorageHandoffGrammar
