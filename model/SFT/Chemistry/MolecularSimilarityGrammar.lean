import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.MolecularSimilarityGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Left where
  | rejected | admitted

def leftName : Left → String
  | .rejected => "identifier-only-left"
  | .admitted => "held-left-molecular-graph"

inductive Right where
  | rejected | admitted

def rightName : Right → String
  | .rejected => "identifier-only-right"
  | .admitted => "held-right-molecular-graph"

inductive Features where
  | rejected | admitted

def featuresName : Features → String
  | .rejected => "learned-descriptor-vector"
  | .admitted => "all-registered-exact-graph-distinctions"

inductive Intersection where
  | rejected | admitted

def intersectionName : Intersection → String
  | .rejected => "weighted-common-score"
  | .admitted => "exact-shared-distinction-support"

inductive Differences where
  | rejected | admitted

def differencesName : Differences → String
  | .rejected => "symmetric-distance-only"
  | .admitted => "separate-left-and-right-difference-support"

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "thresholded-same-molecule"
  | .admitted => "exact-isomorphism-retained-separately"

inductive Ordering where
  | rejected | admitted

def orderingName : Ordering → String
  | .rejected => "fitted-ranking-weight"
  | .admitted => "componentwise-exact-partial-order"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "near-neighbour-conflation"
  | .admitted => "every-unshared-distinction-preserved"

set_option genInjectivity false in
structure Candidate where
  left : Left
  right : Right
  features : Features
  intersection : Intersection
  differences : Differences
  identity : Identity
  ordering : Ordering
  adverse : Adverse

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


def sourceFields (c : Candidate) : List String := [leftName c.left, rightName c.right, featuresName c.features, intersectionName c.intersection, differencesName c.differences, identityName c.identity, orderingName c.ordering, adverseName c.adverse]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "left=" (leftName c.left), SFT.Host.Text.append "right=" (rightName c.right), SFT.Host.Text.append "features=" (featuresName c.features), SFT.Host.Text.append "intersection=" (intersectionName c.intersection), SFT.Host.Text.append "differences=" (differencesName c.differences), SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "ordering=" (orderingName c.ordering), SFT.Host.Text.append "adverse=" (adverseName c.adverse)]
def survivorId : String := "held-left-molecular-graph__held-right-molecular-graph__all-registered-exact-graph-distinctions__exact-shared-distinction-support__separate-left-and-right-difference-support__exact-isomorphism-retained-separately__componentwise-exact-partial-order__every-unshared-distinction-preserved"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (leftName c.left) "held-left-molecular-graph" &&
  SFT.Host.Text.equal (rightName c.right) "held-right-molecular-graph" &&
  SFT.Host.Text.equal (featuresName c.features) "all-registered-exact-graph-distinctions" &&
  SFT.Host.Text.equal (intersectionName c.intersection) "exact-shared-distinction-support" &&
  SFT.Host.Text.equal (differencesName c.differences) "separate-left-and-right-difference-support" &&
  SFT.Host.Text.equal (identityName c.identity) "exact-isomorphism-retained-separately" &&
  SFT.Host.Text.equal (orderingName c.ordering) "componentwise-exact-partial-order" &&
  SFT.Host.Text.equal (adverseName c.adverse) "every-unshared-distinction-preserved"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (leftName c.left) "held-left-molecular-graph") then "identifier-only-left closes a distinction required by left." else
  if !(SFT.Host.Text.equal (rightName c.right) "held-right-molecular-graph") then "identifier-only-right closes a distinction required by right." else
  if !(SFT.Host.Text.equal (featuresName c.features) "all-registered-exact-graph-distinctions") then "learned-descriptor-vector closes a distinction required by features." else
  if !(SFT.Host.Text.equal (intersectionName c.intersection) "exact-shared-distinction-support") then "weighted-common-score closes a distinction required by intersection." else
  if !(SFT.Host.Text.equal (differencesName c.differences) "separate-left-and-right-difference-support") then "symmetric-distance-only closes a distinction required by differences." else
  if !(SFT.Host.Text.equal (identityName c.identity) "exact-isomorphism-retained-separately") then "thresholded-same-molecule closes a distinction required by identity." else
  if !(SFT.Host.Text.equal (orderingName c.ordering) "componentwise-exact-partial-order") then "fitted-ranking-weight closes a distinction required by ordering." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "every-unshared-distinction-preserved") then "near-neighbour-conflation closes a distinction required by adverse." else
  "held-left-molecular-graph__held-right-molecular-graph__all-registered-exact-graph-distinctions__exact-shared-distinction-support__separate-left-and-right-difference-support__exact-isomorphism-retained-separately__componentwise-exact-partial-order__every-unshared-distinction-preserved"

def generationRule : String := "Generate the literal product of the eight frozen COMP-010 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-010 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Left.rejected,Left.admitted]).flatMap fun left =>
  ([Right.rejected,Right.admitted]).flatMap fun right =>
  ([Features.rejected,Features.admitted]).flatMap fun features =>
  ([Intersection.rejected,Intersection.admitted]).flatMap fun intersection =>
  ([Differences.rejected,Differences.admitted]).flatMap fun differences =>
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Ordering.rejected,Ordering.admitted]).flatMap fun ordering =>
  ([Adverse.rejected,Adverse.admitted]).map fun adverse =>
  ⟨left,right,features,intersection,differences,identity,ordering,adverse⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk left right features intersection differences identity ordering adverse =>
    have hleft : left ∈ [Left.rejected,Left.admitted] := by
      cases left <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hright : right ∈ [Right.rejected,Right.admitted] := by
      cases right <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hfeatures : features ∈ [Features.rejected,Features.admitted] := by
      cases features <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hintersection : intersection ∈ [Intersection.rejected,Intersection.admitted] := by
      cases intersection <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdifferences : differences ∈ [Differences.rejected,Differences.admitted] := by
      cases differences <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hordering : ordering ∈ [Ordering.rejected,Ordering.admitted] := by
      cases ordering <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ left _ hleft
    apply CommonRefinement.memFlatMap _ _ right _ hright
    apply CommonRefinement.memFlatMap _ _ features _ hfeatures
    apply CommonRefinement.memFlatMap _ _ intersection _ hintersection
    apply CommonRefinement.memFlatMap _ _ differences _ hdifferences
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ ordering _ hordering
    exact Count.TraceDerivation.memMap _ adverse _ hadverse

theorem sourceDecisionBlock0000 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock0001 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock0010 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock0011 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock0100 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock0101 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock0110 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock0111 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock1000 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock1001 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock1010 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock1011 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock1100 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock1101 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock1110 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionBlock1111 (differences : Differences) (identity : Identity) (ordering : Ordering) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,differences,identity,ordering,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,differences,identity,ordering,adverse⟩ := by
 cases differences <;> cases identity <;> cases ordering <;> cases adverse <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk left right features intersection differences identity ordering adverse =>
  cases left <;> cases right <;> cases features <;> cases intersection
  · exact sourceDecisionBlock0000 differences identity ordering adverse
  · exact sourceDecisionBlock0001 differences identity ordering adverse
  · exact sourceDecisionBlock0010 differences identity ordering adverse
  · exact sourceDecisionBlock0011 differences identity ordering adverse
  · exact sourceDecisionBlock0100 differences identity ordering adverse
  · exact sourceDecisionBlock0101 differences identity ordering adverse
  · exact sourceDecisionBlock0110 differences identity ordering adverse
  · exact sourceDecisionBlock0111 differences identity ordering adverse
  · exact sourceDecisionBlock1000 differences identity ordering adverse
  · exact sourceDecisionBlock1001 differences identity ordering adverse
  · exact sourceDecisionBlock1010 differences identity ordering adverse
  · exact sourceDecisionBlock1011 differences identity ordering adverse
  · exact sourceDecisionBlock1100 differences identity ordering adverse
  · exact sourceDecisionBlock1101 differences identity ordering adverse
  · exact sourceDecisionBlock1110 differences identity ordering adverse
  · exact sourceDecisionBlock1111 differences identity ordering adverse

theorem leftCriterion (value : Left) : SFT.Host.Text.equal (leftName value) "held-left-molecular-graph" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem rightCriterion (value : Right) : SFT.Host.Text.equal (rightName value) "held-right-molecular-graph" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem featuresCriterion (value : Features) : SFT.Host.Text.equal (featuresName value) "all-registered-exact-graph-distinctions" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem intersectionCriterion (value : Intersection) : SFT.Host.Text.equal (intersectionName value) "exact-shared-distinction-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem differencesCriterion (value : Differences) : SFT.Host.Text.equal (differencesName value) "separate-left-and-right-difference-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "exact-isomorphism-retained-separately" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orderingCriterion (value : Ordering) : SFT.Host.Text.equal (orderingName value) "componentwise-exact-partial-order" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "every-unshared-distinction-preserved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [leftCriterion, rightCriterion, featuresCriterion, intersectionCriterion, differencesCriterion, identityCriterion, orderingCriterion, adverseCriterion]
  cases c with
  | mk left right features intersection differences identity ordering adverse =>
    cases left <;> cases right <;> cases features <;> cases intersection <;> cases differences <;> cases identity <;> cases ordering <;> cases adverse
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.left = .admitted ∧ c.right = .admitted ∧ c.features = .admitted ∧ c.intersection = .admitted ∧ c.differences = .admitted ∧ c.identity = .admitted ∧ c.ordering = .admitted ∧ c.adverse = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk left right features intersection differences identity ordering adverse =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem left_rejected_rejected (c : Candidate) (h : c.left = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.left eq
    rw [h] at field
    cases field

theorem right_rejected_rejected (c : Candidate) (h : c.right = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.right eq
    rw [h] at field
    cases field

theorem features_rejected_rejected (c : Candidate) (h : c.features = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.features eq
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

theorem differences_rejected_rejected (c : Candidate) (h : c.differences = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.differences eq
    rw [h] at field
    cases field

theorem identity_rejected_rejected (c : Candidate) (h : c.identity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.identity eq
    rw [h] at field
    cases field

theorem ordering_rejected_rejected (c : Candidate) (h : c.ordering = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.ordering eq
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

end SFT.Chemistry.MolecularSimilarityGrammar
