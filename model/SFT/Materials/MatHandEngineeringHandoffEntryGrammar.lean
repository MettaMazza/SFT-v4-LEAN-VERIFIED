import SFT.Materials.MatHandEngineeringHandoff
import SFT.Foundation.CommonRefinement
namespace SFT.Materials.MatHandEngineeringHandoffEntryGrammar
open SFT.Chemistry
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Subject where
  | rejected | admitted

def subjectName : Subject → String
  | .rejected => "anonymous-cross-branch-result"
  | .admitted => "complete-owned-coordinate"

inductive Ownership where
  | rejected | admitted

def ownershipName : Ownership → String
  | .rejected => "overlapping-or-ownerless"
  | .admitted => "exactly-one-owner"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "branch-name-association"
  | .admitted => "materials-to-engineering_translation-directed-one-owner-handoff"

inductive Dependency where
  | rejected | admitted

def dependencyName : Dependency → String
  | .rejected => "copied-law"
  | .admitted => "directed-consumer-edge"

inductive Records where
  | rejected | admitted

def recordsName : Records → String
  | .rejected => "selected-summary"
  | .admitted => "complete-paired-receipt-records"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "outcome-before-registration"
  | .admitted => "value-free-registry-before-outcomes"

inductive Falsification where
  | rejected | admitted

def falsificationName : Falsification → String
  | .rejected => "omission-tolerated"
  | .admitted => "duplicate-missing-or-tampered-halts"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "permanent-branch-lock"
  | .admitted => "dated-complete-extension-open"

set_option genInjectivity false in
structure Candidate where
  subject : Subject
  ownership : Ownership
  relation : Relation
  dependency : Dependency
  records : Records
  custody : Custody
  falsification : Falsification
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


def sourceFields (c : Candidate) : List String := [subjectName c.subject, ownershipName c.ownership, relationName c.relation, dependencyName c.dependency, recordsName c.records, custodyName c.custody, falsificationName c.falsification, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "subject=" (subjectName c.subject), SFT.Host.Text.append "ownership=" (ownershipName c.ownership), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "dependency=" (dependencyName c.dependency), SFT.Host.Text.append "records=" (recordsName c.records), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "falsification=" (falsificationName c.falsification), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-owned-coordinate__exactly-one-owner__materials-to-engineering_translation-directed-one-owner-handoff__directed-consumer-edge__complete-paired-receipt-records__value-free-registry-before-outcomes__duplicate-missing-or-tampered-halts__dated-complete-extension-open"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (subjectName c.subject) "complete-owned-coordinate" &&
  SFT.Host.Text.equal (ownershipName c.ownership) "exactly-one-owner" &&
  SFT.Host.Text.equal (relationName c.relation) "materials-to-engineering_translation-directed-one-owner-handoff" &&
  SFT.Host.Text.equal (dependencyName c.dependency) "directed-consumer-edge" &&
  SFT.Host.Text.equal (recordsName c.records) "complete-paired-receipt-records" &&
  SFT.Host.Text.equal (custodyName c.custody) "value-free-registry-before-outcomes" &&
  SFT.Host.Text.equal (falsificationName c.falsification) "duplicate-missing-or-tampered-halts" &&
  SFT.Host.Text.equal (extensionName c.extension) "dated-complete-extension-open"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (subjectName c.subject) "anonymous-cross-branch-result" then "An anonymous result loses the owned coordinate." else
  if SFT.Host.Text.equal (ownershipName c.ownership) "overlapping-or-ownerless" then "Duplicate or absent ownership destroys exact provenance." else
  if SFT.Host.Text.equal (relationName c.relation) "branch-name-association" then "A label alone is not a handoff." else
  if SFT.Host.Text.equal (dependencyName c.dependency) "copied-law" then "Copying a law creates duplicate ownership." else
  if SFT.Host.Text.equal (recordsName c.records) "selected-summary" then "A summary can hide one side of the boundary." else
  if SFT.Host.Text.equal (custodyName c.custody) "outcome-before-registration" then "Outcome access may choose the boundary." else
  if SFT.Host.Text.equal (falsificationName c.falsification) "omission-tolerated" then "A missing owner, record or edge cannot close." else
  if SFT.Host.Text.equal (extensionName c.extension) "permanent-branch-lock" then "A dated graph cannot bar discovery." else
  "HAND-001 uniquely requires the complete receipt-bound pair in which materials owns specimen organization, processing history and response while engineering owns designed use and implementation; consumption is a directed dependency and never duplicate ownership."

def generationRule : String := "Generate the complete eight-axis HAND-001 ownership product before opening the registered paired evidence."
def grammarBoundary : String := "Exactly the registered HAND-001 owner identities, directed relations, paired receipt records, controls and extension boundary."

def candidates : List Candidate :=
  ([Subject.rejected,Subject.admitted]).flatMap fun subject =>
  ([Ownership.rejected,Ownership.admitted]).flatMap fun ownership =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Dependency.rejected,Dependency.admitted]).flatMap fun dependency =>
  ([Records.rejected,Records.admitted]).flatMap fun records =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Falsification.rejected,Falsification.admitted]).flatMap fun falsification =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨subject,ownership,relation,dependency,records,custody,falsification,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk subject ownership relation dependency records custody falsification extension =>
    have hsubject : subject ∈ [Subject.rejected,Subject.admitted] := by
      cases subject <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hownership : ownership ∈ [Ownership.rejected,Ownership.admitted] := by
      cases ownership <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdependency : dependency ∈ [Dependency.rejected,Dependency.admitted] := by
      cases dependency <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecords : records ∈ [Records.rejected,Records.admitted] := by
      cases records <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hfalsification : falsification ∈ [Falsification.rejected,Falsification.admitted] := by
      cases falsification <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ subject _ hsubject
    apply CommonRefinement.memFlatMap _ _ ownership _ hownership
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ dependency _ hdependency
    apply CommonRefinement.memFlatMap _ _ records _ hrecords
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    apply CommonRefinement.memFlatMap _ _ falsification _ hfalsification
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,records,custody,falsification,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,records,custody,falsification,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,records,custody,falsification,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,records,custody,falsification,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,records,custody,falsification,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,records,custody,falsification,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,records,custody,falsification,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,records,custody,falsification,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,records,custody,falsification,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,records,custody,falsification,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,records,custody,falsification,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,records,custody,falsification,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,records,custody,falsification,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,records,custody,falsification,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,records,custody,falsification,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (records : Records) (custody : Custody) (falsification : Falsification) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,records,custody,falsification,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,records,custody,falsification,extension⟩ := by
 cases records <;> cases custody <;> cases falsification <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk subject ownership relation dependency records custody falsification extension =>
  cases subject <;> cases ownership <;> cases relation <;> cases dependency
  · exact sourceDecisionBlock0000 records custody falsification extension
  · exact sourceDecisionBlock0001 records custody falsification extension
  · exact sourceDecisionBlock0010 records custody falsification extension
  · exact sourceDecisionBlock0011 records custody falsification extension
  · exact sourceDecisionBlock0100 records custody falsification extension
  · exact sourceDecisionBlock0101 records custody falsification extension
  · exact sourceDecisionBlock0110 records custody falsification extension
  · exact sourceDecisionBlock0111 records custody falsification extension
  · exact sourceDecisionBlock1000 records custody falsification extension
  · exact sourceDecisionBlock1001 records custody falsification extension
  · exact sourceDecisionBlock1010 records custody falsification extension
  · exact sourceDecisionBlock1011 records custody falsification extension
  · exact sourceDecisionBlock1100 records custody falsification extension
  · exact sourceDecisionBlock1101 records custody falsification extension
  · exact sourceDecisionBlock1110 records custody falsification extension
  · exact sourceDecisionBlock1111 records custody falsification extension

theorem subjectCriterion (value : Subject) : SFT.Host.Text.equal (subjectName value) "complete-owned-coordinate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem ownershipCriterion (value : Ownership) : SFT.Host.Text.equal (ownershipName value) "exactly-one-owner" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "materials-to-engineering_translation-directed-one-owner-handoff" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem dependencyCriterion (value : Dependency) : SFT.Host.Text.equal (dependencyName value) "directed-consumer-edge" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordsCriterion (value : Records) : SFT.Host.Text.equal (recordsName value) "complete-paired-receipt-records" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "value-free-registry-before-outcomes" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem falsificationCriterion (value : Falsification) : SFT.Host.Text.equal (falsificationName value) "duplicate-missing-or-tampered-halts" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "dated-complete-extension-open" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [subjectCriterion, ownershipCriterion, relationCriterion, dependencyCriterion, recordsCriterion, custodyCriterion, falsificationCriterion, extensionCriterion]
  cases c with
  | mk subject ownership relation dependency records custody falsification extension =>
    cases subject <;> cases ownership <;> cases relation <;> cases dependency <;> cases records <;> cases custody <;> cases falsification <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.subject = .admitted ∧ c.ownership = .admitted ∧ c.relation = .admitted ∧ c.dependency = .admitted ∧ c.records = .admitted ∧ c.custody = .admitted ∧ c.falsification = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk subject ownership relation dependency records custody falsification extension =>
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

theorem ownership_rejected_rejected (c : Candidate) (h : c.ownership = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.ownership eq
    rw [h] at field
    cases field

theorem relation_rejected_rejected (c : Candidate) (h : c.relation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.relation eq
    rw [h] at field
    cases field

theorem dependency_rejected_rejected (c : Candidate) (h : c.dependency = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.dependency eq
    rw [h] at field
    cases field

theorem records_rejected_rejected (c : Candidate) (h : c.records = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.records eq
    rw [h] at field
    cases field

theorem custody_rejected_rejected (c : Candidate) (h : c.custody = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.custody eq
    rw [h] at field
    cases field

theorem falsification_rejected_rejected (c : Candidate) (h : c.falsification = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.falsification eq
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

end SFT.Materials.MatHandEngineeringHandoffEntryGrammar
