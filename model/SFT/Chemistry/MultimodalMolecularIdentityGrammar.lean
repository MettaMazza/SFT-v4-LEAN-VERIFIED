import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.MultimodalMolecularIdentityGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "independent-modality-identities"
  | .admitted => "one-held-molecular-carrier"

inductive Records where
  | rejected | admitted

def recordsName : Records → String
  | .rejected => "selected-diagnostic-modalities"
  | .admitted => "complete-orthogonal-record-family"

inductive Candidates where
  | rejected | admitted

def candidatesName : Candidates → String
  | .rejected => "database-first-answer"
  | .admitted => "complete-generated-carrier-candidate-set"

inductive Comparison where
  | rejected | admitted

def comparisonName : Comparison → String
  | .rejected => "fitted-similarity-score"
  | .admitted => "exact-record-candidate-incidence"

inductive Intersection where
  | rejected | admitted

def intersectionName : Intersection → String
  | .rejected => "majority-vote-identity"
  | .admitted => "exact-complete-support-intersection"

inductive Uniqueness where
  | rejected | admitted

def uniquenessName : Uniqueness → String
  | .rejected => "best-ranked-candidate"
  | .admitted => "one-unique-common-carrier-or-halt"

inductive Adversity where
  | rejected | admitted

def adversityName : Adversity → String
  | .rejected => "discarded-conflicting-modality"
  | .admitted => "complete-conflict-absence-unresolved-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-new-modality"
  | .admitted => "successor-intersects-without-changing-prior-records"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  records : Records
  candidates : Candidates
  comparison : Comparison
  intersection : Intersection
  uniqueness : Uniqueness
  adversity : Adversity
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, recordsName c.records, candidatesName c.candidates, comparisonName c.comparison, intersectionName c.intersection, uniquenessName c.uniqueness, adversityName c.adversity, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "records=" (recordsName c.records), SFT.Host.Text.append "candidates=" (candidatesName c.candidates), SFT.Host.Text.append "comparison=" (comparisonName c.comparison), SFT.Host.Text.append "intersection=" (intersectionName c.intersection), SFT.Host.Text.append "uniqueness=" (uniquenessName c.uniqueness), SFT.Host.Text.append "adversity=" (adversityName c.adversity), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "one-held-molecular-carrier__complete-orthogonal-record-family__complete-generated-carrier-candidate-set__exact-record-candidate-incidence__exact-complete-support-intersection__one-unique-common-carrier-or-halt__complete-conflict-absence-unresolved-custody__successor-intersects-without-changing-prior-records"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "one-held-molecular-carrier" &&
  SFT.Host.Text.equal (recordsName c.records) "complete-orthogonal-record-family" &&
  SFT.Host.Text.equal (candidatesName c.candidates) "complete-generated-carrier-candidate-set" &&
  SFT.Host.Text.equal (comparisonName c.comparison) "exact-record-candidate-incidence" &&
  SFT.Host.Text.equal (intersectionName c.intersection) "exact-complete-support-intersection" &&
  SFT.Host.Text.equal (uniquenessName c.uniqueness) "one-unique-common-carrier-or-halt" &&
  SFT.Host.Text.equal (adversityName c.adversity) "complete-conflict-absence-unresolved-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-intersects-without-changing-prior-records"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "one-held-molecular-carrier") then "Separate names do not establish one carrier." else
  if !(SFT.Host.Text.equal (recordsName c.records) "complete-orthogonal-record-family") then "Selection can manufacture identity." else
  if !(SFT.Host.Text.equal (candidatesName c.candidates) "complete-generated-carrier-candidate-set") then "A first answer is not exhaustive." else
  if !(SFT.Host.Text.equal (comparisonName c.comparison) "exact-record-candidate-incidence") then "A fitted score imports a threshold." else
  if !(SFT.Host.Text.equal (intersectionName c.intersection) "exact-complete-support-intersection") then "A vote can ignore contradiction." else
  if !(SFT.Host.Text.equal (uniquenessName c.uniqueness) "one-unique-common-carrier-or-halt") then "Ranking does not force uniqueness." else
  if !(SFT.Host.Text.equal (adversityName c.adversity) "complete-conflict-absence-unresolved-custody") then "Discarding conflict invalidates reconstruction." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-intersects-without-changing-prior-records") then "Refitting can change earlier evidence." else
  "one-held-molecular-carrier__complete-orthogonal-record-family__complete-generated-carrier-candidate-set__exact-record-candidate-incidence__exact-complete-support-intersection__one-unique-common-carrier-or-halt__complete-conflict-absence-unresolved-custody__successor-intersects-without-changing-prior-records"

def generationRule : String := "Generate the literal product of the eight frozen ANAL-021 custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered ANAL-021 carrier, relation, exact-support, condition, custody and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Records.rejected,Records.admitted]).flatMap fun records =>
  ([Candidates.rejected,Candidates.admitted]).flatMap fun candidates =>
  ([Comparison.rejected,Comparison.admitted]).flatMap fun comparison =>
  ([Intersection.rejected,Intersection.admitted]).flatMap fun intersection =>
  ([Uniqueness.rejected,Uniqueness.admitted]).flatMap fun uniqueness =>
  ([Adversity.rejected,Adversity.admitted]).flatMap fun adversity =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,records,candidates,comparison,intersection,uniqueness,adversity,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier records candidates comparison intersection uniqueness adversity extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecords : records ∈ [Records.rejected,Records.admitted] := by
      cases records <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcandidates : candidates ∈ [Candidates.rejected,Candidates.admitted] := by
      cases candidates <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomparison : comparison ∈ [Comparison.rejected,Comparison.admitted] := by
      cases comparison <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hintersection : intersection ∈ [Intersection.rejected,Intersection.admitted] := by
      cases intersection <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have huniqueness : uniqueness ∈ [Uniqueness.rejected,Uniqueness.admitted] := by
      cases uniqueness <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadversity : adversity ∈ [Adversity.rejected,Adversity.admitted] := by
      cases adversity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold SFT.Chemistry.MultimodalMolecularIdentityGrammar.candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ records _ hrecords
    apply CommonRefinement.memFlatMap _ _ candidates _ hcandidates
    apply CommonRefinement.memFlatMap _ _ comparison _ hcomparison
    apply CommonRefinement.memFlatMap _ _ intersection _ hintersection
    apply CommonRefinement.memFlatMap _ _ uniqueness _ huniqueness
    apply CommonRefinement.memFlatMap _ _ adversity _ hadversity
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (intersection : Intersection) (uniqueness : Uniqueness) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,intersection,uniqueness,adversity,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,intersection,uniqueness,adversity,extension⟩ := by
 cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier records candidates comparison intersection uniqueness adversity extension =>
  cases carrier <;> cases records <;> cases candidates <;> cases comparison
  · exact sourceDecisionBlock0000 intersection uniqueness adversity extension
  · exact sourceDecisionBlock0001 intersection uniqueness adversity extension
  · exact sourceDecisionBlock0010 intersection uniqueness adversity extension
  · exact sourceDecisionBlock0011 intersection uniqueness adversity extension
  · exact sourceDecisionBlock0100 intersection uniqueness adversity extension
  · exact sourceDecisionBlock0101 intersection uniqueness adversity extension
  · exact sourceDecisionBlock0110 intersection uniqueness adversity extension
  · exact sourceDecisionBlock0111 intersection uniqueness adversity extension
  · exact sourceDecisionBlock1000 intersection uniqueness adversity extension
  · exact sourceDecisionBlock1001 intersection uniqueness adversity extension
  · exact sourceDecisionBlock1010 intersection uniqueness adversity extension
  · exact sourceDecisionBlock1011 intersection uniqueness adversity extension
  · exact sourceDecisionBlock1100 intersection uniqueness adversity extension
  · exact sourceDecisionBlock1101 intersection uniqueness adversity extension
  · exact sourceDecisionBlock1110 intersection uniqueness adversity extension
  · exact sourceDecisionBlock1111 intersection uniqueness adversity extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "one-held-molecular-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordsCriterion (value : Records) : SFT.Host.Text.equal (recordsName value) "complete-orthogonal-record-family" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem candidatesCriterion (value : Candidates) : SFT.Host.Text.equal (candidatesName value) "complete-generated-carrier-candidate-set" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem comparisonCriterion (value : Comparison) : SFT.Host.Text.equal (comparisonName value) "exact-record-candidate-incidence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem intersectionCriterion (value : Intersection) : SFT.Host.Text.equal (intersectionName value) "exact-complete-support-intersection" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem uniquenessCriterion (value : Uniqueness) : SFT.Host.Text.equal (uniquenessName value) "one-unique-common-carrier-or-halt" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adversityCriterion (value : Adversity) : SFT.Host.Text.equal (adversityName value) "complete-conflict-absence-unresolved-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-intersects-without-changing-prior-records" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, recordsCriterion, candidatesCriterion, comparisonCriterion, intersectionCriterion, uniquenessCriterion, adversityCriterion, extensionCriterion]
  cases c with
  | mk carrier records candidates comparison intersection uniqueness adversity extension =>
    cases carrier <;> cases records <;> cases candidates <;> cases comparison <;> cases intersection <;> cases uniqueness <;> cases adversity <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.records = .admitted ∧ c.candidates = .admitted ∧ c.comparison = .admitted ∧ c.intersection = .admitted ∧ c.uniqueness = .admitted ∧ c.adversity = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier records candidates comparison intersection uniqueness adversity extension =>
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

theorem records_rejected_rejected (c : Candidate) (h : c.records = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.records eq
    rw [h] at field
    cases field

theorem candidates_rejected_rejected (c : Candidate) (h : c.candidates = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.candidates eq
    rw [h] at field
    cases field

theorem comparison_rejected_rejected (c : Candidate) (h : c.comparison = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.comparison eq
    rw [h] at field
    cases field

theorem intersection_rejected_rejected (c : Candidate) (h : c.intersection = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.intersection eq
    rw [h] at field
    cases field

theorem uniqueness_rejected_rejected (c : Candidate) (h : c.uniqueness = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.uniqueness eq
    rw [h] at field
    cases field

theorem adversity_rejected_rejected (c : Candidate) (h : c.adversity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.adversity eq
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

end SFT.Chemistry.MultimodalMolecularIdentityGrammar
