import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerMaterialsHandoffGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Chemistry where
  | rejected | admitted

def chemistryName : Chemistry → String
  | .rejected => "polymer-name-only"
  | .admitted => "complete-chemistry-architecture-and-state-record"

inductive Materials where
  | rejected | admitted

def materialsName : Materials → String
  | .rejected => "bulk-value-without-carrier"
  | .admitted => "complete-material-sample-and-property-record"

inductive Pairing where
  | rejected | admitted

def pairingName : Pairing → String
  | .rejected => "unlinked-branch-records"
  | .admitted => "one-exact-source-bound-paired-record"

inductive Ownership where
  | rejected | admitted

def ownershipName : Ownership → String
  | .rejected => "duplicated-property-law"
  | .admitted => "one-owner-per-law-and-result"

inductive Direction where
  | rejected | admitted

def directionName : Direction → String
  | .rejected => "materials-selects-chemistry"
  | .admitted => "chemistry-carrier-precedes-material-response"

inductive Feedback where
  | rejected | admitted

def feedbackName : Feedback → String
  | .rejected => "performance-retrofits-molecular-law"
  | .admitted => "new-evidence-opens-separate-lawful-extension"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "unpaired-record-silently-used"
  | .admitted => "missing-side-mandatory-halt"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "cross-branch-link-only"
  | .admitted => "both-records-owners-dependencies-and-boundary-trace"

set_option genInjectivity false in
structure Candidate where
  chemistry : Chemistry
  materials : Materials
  pairing : Pairing
  ownership : Ownership
  direction : Direction
  feedback : Feedback
  adverse : Adverse
  certificate : Certificate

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


def sourceFields (c : Candidate) : List String := [chemistryName c.chemistry, materialsName c.materials, pairingName c.pairing, ownershipName c.ownership, directionName c.direction, feedbackName c.feedback, adverseName c.adverse, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "chemistry=" (chemistryName c.chemistry), SFT.Host.Text.append "materials=" (materialsName c.materials), SFT.Host.Text.append "pairing=" (pairingName c.pairing), SFT.Host.Text.append "ownership=" (ownershipName c.ownership), SFT.Host.Text.append "direction=" (directionName c.direction), SFT.Host.Text.append "feedback=" (feedbackName c.feedback), SFT.Host.Text.append "adverse=" (adverseName c.adverse), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-chemistry-architecture-and-state-record__complete-material-sample-and-property-record__one-exact-source-bound-paired-record__one-owner-per-law-and-result__chemistry-carrier-precedes-material-response__new-evidence-opens-separate-lawful-extension__missing-side-mandatory-halt__both-records-owners-dependencies-and-boundary-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (chemistryName c.chemistry) "complete-chemistry-architecture-and-state-record" &&
  SFT.Host.Text.equal (materialsName c.materials) "complete-material-sample-and-property-record" &&
  SFT.Host.Text.equal (pairingName c.pairing) "one-exact-source-bound-paired-record" &&
  SFT.Host.Text.equal (ownershipName c.ownership) "one-owner-per-law-and-result" &&
  SFT.Host.Text.equal (directionName c.direction) "chemistry-carrier-precedes-material-response" &&
  SFT.Host.Text.equal (feedbackName c.feedback) "new-evidence-opens-separate-lawful-extension" &&
  SFT.Host.Text.equal (adverseName c.adverse) "missing-side-mandatory-halt" &&
  SFT.Host.Text.equal (certificateName c.certificate) "both-records-owners-dependencies-and-boundary-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (chemistryName c.chemistry) "complete-chemistry-architecture-and-state-record") then "polymer-name-only closes a distinction required by chemistry." else
  if !(SFT.Host.Text.equal (materialsName c.materials) "complete-material-sample-and-property-record") then "bulk-value-without-carrier closes a distinction required by materials." else
  if !(SFT.Host.Text.equal (pairingName c.pairing) "one-exact-source-bound-paired-record") then "unlinked-branch-records closes a distinction required by pairing." else
  if !(SFT.Host.Text.equal (ownershipName c.ownership) "one-owner-per-law-and-result") then "duplicated-property-law closes a distinction required by ownership." else
  if !(SFT.Host.Text.equal (directionName c.direction) "chemistry-carrier-precedes-material-response") then "materials-selects-chemistry closes a distinction required by direction." else
  if !(SFT.Host.Text.equal (feedbackName c.feedback) "new-evidence-opens-separate-lawful-extension") then "performance-retrofits-molecular-law closes a distinction required by feedback." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "missing-side-mandatory-halt") then "unpaired-record-silently-used closes a distinction required by adverse." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "both-records-owners-dependencies-and-boundary-trace") then "cross-branch-link-only closes a distinction required by certificate." else
  "complete-chemistry-architecture-and-state-record__complete-material-sample-and-property-record__one-exact-source-bound-paired-record__one-owner-per-law-and-result__chemistry-carrier-precedes-material-response__new-evidence-opens-separate-lawful-extension__missing-side-mandatory-halt__both-records-owners-dependencies-and-boundary-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-013 decisions."
def grammarBoundary : String := "The eight POLY-013 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Chemistry.rejected,Chemistry.admitted]).flatMap fun chemistry =>
  ([Materials.rejected,Materials.admitted]).flatMap fun materials =>
  ([Pairing.rejected,Pairing.admitted]).flatMap fun pairing =>
  ([Ownership.rejected,Ownership.admitted]).flatMap fun ownership =>
  ([Direction.rejected,Direction.admitted]).flatMap fun direction =>
  ([Feedback.rejected,Feedback.admitted]).flatMap fun feedback =>
  ([Adverse.rejected,Adverse.admitted]).flatMap fun adverse =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨chemistry,materials,pairing,ownership,direction,feedback,adverse,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk chemistry materials pairing ownership direction feedback adverse certificate =>
    have hchemistry : chemistry ∈ [Chemistry.rejected,Chemistry.admitted] := by
      cases chemistry <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmaterials : materials ∈ [Materials.rejected,Materials.admitted] := by
      cases materials <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpairing : pairing ∈ [Pairing.rejected,Pairing.admitted] := by
      cases pairing <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hownership : ownership ∈ [Ownership.rejected,Ownership.admitted] := by
      cases ownership <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdirection : direction ∈ [Direction.rejected,Direction.admitted] := by
      cases direction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hfeedback : feedback ∈ [Feedback.rejected,Feedback.admitted] := by
      cases feedback <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ chemistry _ hchemistry
    apply CommonRefinement.memFlatMap _ _ materials _ hmaterials
    apply CommonRefinement.memFlatMap _ _ pairing _ hpairing
    apply CommonRefinement.memFlatMap _ _ ownership _ hownership
    apply CommonRefinement.memFlatMap _ _ direction _ hdirection
    apply CommonRefinement.memFlatMap _ _ feedback _ hfeedback
    apply CommonRefinement.memFlatMap _ _ adverse _ hadverse
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (direction : Direction) (feedback : Feedback) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,direction,feedback,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,direction,feedback,adverse,certificate⟩ := by
 cases direction <;> cases feedback <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk chemistry materials pairing ownership direction feedback adverse certificate =>
  cases chemistry <;> cases materials <;> cases pairing <;> cases ownership
  · exact sourceDecisionBlock0000 direction feedback adverse certificate
  · exact sourceDecisionBlock0001 direction feedback adverse certificate
  · exact sourceDecisionBlock0010 direction feedback adverse certificate
  · exact sourceDecisionBlock0011 direction feedback adverse certificate
  · exact sourceDecisionBlock0100 direction feedback adverse certificate
  · exact sourceDecisionBlock0101 direction feedback adverse certificate
  · exact sourceDecisionBlock0110 direction feedback adverse certificate
  · exact sourceDecisionBlock0111 direction feedback adverse certificate
  · exact sourceDecisionBlock1000 direction feedback adverse certificate
  · exact sourceDecisionBlock1001 direction feedback adverse certificate
  · exact sourceDecisionBlock1010 direction feedback adverse certificate
  · exact sourceDecisionBlock1011 direction feedback adverse certificate
  · exact sourceDecisionBlock1100 direction feedback adverse certificate
  · exact sourceDecisionBlock1101 direction feedback adverse certificate
  · exact sourceDecisionBlock1110 direction feedback adverse certificate
  · exact sourceDecisionBlock1111 direction feedback adverse certificate

theorem chemistryCriterion (value : Chemistry) : SFT.Host.Text.equal (chemistryName value) "complete-chemistry-architecture-and-state-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem materialsCriterion (value : Materials) : SFT.Host.Text.equal (materialsName value) "complete-material-sample-and-property-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pairingCriterion (value : Pairing) : SFT.Host.Text.equal (pairingName value) "one-exact-source-bound-paired-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem ownershipCriterion (value : Ownership) : SFT.Host.Text.equal (ownershipName value) "one-owner-per-law-and-result" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem directionCriterion (value : Direction) : SFT.Host.Text.equal (directionName value) "chemistry-carrier-precedes-material-response" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem feedbackCriterion (value : Feedback) : SFT.Host.Text.equal (feedbackName value) "new-evidence-opens-separate-lawful-extension" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "missing-side-mandatory-halt" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "both-records-owners-dependencies-and-boundary-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [chemistryCriterion, materialsCriterion, pairingCriterion, ownershipCriterion, directionCriterion, feedbackCriterion, adverseCriterion, certificateCriterion]
  cases c with
  | mk chemistry materials pairing ownership direction feedback adverse certificate =>
    cases chemistry <;> cases materials <;> cases pairing <;> cases ownership <;> cases direction <;> cases feedback <;> cases adverse <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.chemistry = .admitted ∧ c.materials = .admitted ∧ c.pairing = .admitted ∧ c.ownership = .admitted ∧ c.direction = .admitted ∧ c.feedback = .admitted ∧ c.adverse = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk chemistry materials pairing ownership direction feedback adverse certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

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

theorem pairing_rejected_rejected (c : Candidate) (h : c.pairing = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.pairing eq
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

theorem direction_rejected_rejected (c : Candidate) (h : c.direction = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.direction eq
    rw [h] at field
    cases field

theorem feedback_rejected_rejected (c : Candidate) (h : c.feedback = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.feedback eq
    rw [h] at field
    cases field

theorem adverse_rejected_rejected (c : Candidate) (h : c.adverse = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.adverse eq
    rw [h] at field
    cases field

theorem certificate_rejected_rejected (c : Candidate) (h : c.certificate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.certificate eq
    rw [h] at field
    cases field

end SFT.Chemistry.PolymerMaterialsHandoffGrammar
