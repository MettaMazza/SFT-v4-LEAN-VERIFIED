import SFT.AstronomyCosmology.PriorReturnFamilySource
import SFT.Foundation.CommonRefinement
namespace SFT.AstronomyCosmology.PriorReturnFamilyEntryGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "continuum-or-signed-carrier"
  | .admitted => "exact-positive-fold-parts-and-counts"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "name-or-fit-only"
  | .admitted => "sealed-earth-astronomy-family-versus-registered-observations"

inductive Scope where
  | rejected | admitted

def scopeName : Scope → String
  | .rejected => "universal-dimensional-overreach"
  | .admitted => "normalized-law-measured-correspondence-separate"

inductive Records where
  | rejected | admitted

def recordsName : Records → String
  | .rejected => "selected-favorable-record"
  | .admitted => "complete-source-and-adverse-record"

inductive Enumeration where
  | rejected | admitted

def enumerationName : Enumeration → String
  | .rejected => "selected-example"
  | .admitted => "complete-declared-product"

inductive Target where
  | rejected | admitted

def targetName : Target → String
  | .rejected => "target-before-seal"
  | .admitted => "derivation-seal-before-target"

inductive Outcomes where
  | rejected | admitted

def outcomesName : Outcomes → String
  | .rejected => "favorable-only"
  | .admitted => "favorable-adverse-absent-heterogeneous-unresolved"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "free-exception"
  | .admitted => "no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  relation : Relation
  scope : Scope
  records : Records
  enumeration : Enumeration
  target : Target
  outcomes : Outcomes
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, relationName c.relation, scopeName c.scope, recordsName c.records, enumerationName c.enumeration, targetName c.target, outcomesName c.outcomes, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "scope=" (scopeName c.scope), SFT.Host.Text.append "records=" (recordsName c.records), SFT.Host.Text.append "enumeration=" (enumerationName c.enumeration), SFT.Host.Text.append "target=" (targetName c.target), SFT.Host.Text.append "outcomes=" (outcomesName c.outcomes), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "exact-positive-fold-parts-and-counts__sealed-earth-astronomy-family-versus-registered-observations__normalized-law-measured-correspondence-separate__complete-source-and-adverse-record__complete-declared-product__derivation-seal-before-target__favorable-adverse-absent-heterogeneous-unresolved__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "exact-positive-fold-parts-and-counts" &&
  SFT.Host.Text.equal (relationName c.relation) "sealed-earth-astronomy-family-versus-registered-observations" &&
  SFT.Host.Text.equal (scopeName c.scope) "normalized-law-measured-correspondence-separate" &&
  SFT.Host.Text.equal (recordsName c.records) "complete-source-and-adverse-record" &&
  SFT.Host.Text.equal (enumerationName c.enumeration) "complete-declared-product" &&
  SFT.Host.Text.equal (targetName c.target) "derivation-seal-before-target" &&
  SFT.Host.Text.equal (outcomesName c.outcomes) "favorable-adverse-absent-heterogeneous-unresolved" &&
  SFT.Host.Text.equal (extensionName c.extension) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (carrierName c.carrier) "continuum-or-signed-carrier" then "It imports a prohibited grammar." else
  if SFT.Host.Text.equal (relationName c.relation) "name-or-fit-only" then "A label or fit is not a derivation." else
  if SFT.Host.Text.equal (scopeName c.scope) "universal-dimensional-overreach" then "Normalized structure cannot set every dimensional target." else
  if SFT.Host.Text.equal (recordsName c.records) "selected-favorable-record" then "Selection destroys empirical force." else
  if SFT.Host.Text.equal (enumerationName c.enumeration) "selected-example" then "One example cannot force uniqueness." else
  if SFT.Host.Text.equal (targetName c.target) "target-before-seal" then "Pre-seal access is fitting." else
  if SFT.Host.Text.equal (outcomesName c.outcomes) "favorable-only" then "Unfavorable evidence cannot be discarded." else
  if SFT.Host.Text.equal (extensionName c.extension) "free-exception" then "A free exception is an unforced parameter." else
  "The complete comparison tests normalized tipping structure, unit magnitude-frequency behavior, atomic transients, binary planetary spacing and one-stage lithium depletion alongside the protected Parker, Tully-Fisher, earthquake and ringdown results. Agreement, disagreement, heterogeneity, absence and unresolved rows all remain explicit."

def generationRule : String := "Generate the complete eight-axis product for SFT-ASTRO-VALIDATION-PRIOR-COMPLETE-FAMILY-002 and reconstruct its exact witness independently."
def grammarBoundary : String := "The sealed family against distinct identity-first sources with complete result-class retention."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Scope.rejected,Scope.admitted]).flatMap fun scope =>
  ([Records.rejected,Records.admitted]).flatMap fun records =>
  ([Enumeration.rejected,Enumeration.admitted]).flatMap fun enumeration =>
  ([Target.rejected,Target.admitted]).flatMap fun target =>
  ([Outcomes.rejected,Outcomes.admitted]).flatMap fun outcomes =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,relation,scope,records,enumeration,target,outcomes,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier relation scope records enumeration target outcomes extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hscope : scope ∈ [Scope.rejected,Scope.admitted] := by
      cases scope <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecords : records ∈ [Records.rejected,Records.admitted] := by
      cases records <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have henumeration : enumeration ∈ [Enumeration.rejected,Enumeration.admitted] := by
      cases enumeration <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htarget : target ∈ [Target.rejected,Target.admitted] := by
      cases target <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have houtcomes : outcomes ∈ [Outcomes.rejected,Outcomes.admitted] := by
      cases outcomes <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ scope _ hscope
    apply CommonRefinement.memFlatMap _ _ records _ hrecords
    apply CommonRefinement.memFlatMap _ _ enumeration _ henumeration
    apply CommonRefinement.memFlatMap _ _ target _ htarget
    apply CommonRefinement.memFlatMap _ _ outcomes _ houtcomes
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (enumeration : Enumeration) (target : Target) (outcomes : Outcomes) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,enumeration,target,outcomes,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,enumeration,target,outcomes,extension⟩ := by
 cases enumeration <;> cases target <;> cases outcomes <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier relation scope records enumeration target outcomes extension =>
  cases carrier <;> cases relation <;> cases scope <;> cases records
  · exact sourceDecisionBlock0000 enumeration target outcomes extension
  · exact sourceDecisionBlock0001 enumeration target outcomes extension
  · exact sourceDecisionBlock0010 enumeration target outcomes extension
  · exact sourceDecisionBlock0011 enumeration target outcomes extension
  · exact sourceDecisionBlock0100 enumeration target outcomes extension
  · exact sourceDecisionBlock0101 enumeration target outcomes extension
  · exact sourceDecisionBlock0110 enumeration target outcomes extension
  · exact sourceDecisionBlock0111 enumeration target outcomes extension
  · exact sourceDecisionBlock1000 enumeration target outcomes extension
  · exact sourceDecisionBlock1001 enumeration target outcomes extension
  · exact sourceDecisionBlock1010 enumeration target outcomes extension
  · exact sourceDecisionBlock1011 enumeration target outcomes extension
  · exact sourceDecisionBlock1100 enumeration target outcomes extension
  · exact sourceDecisionBlock1101 enumeration target outcomes extension
  · exact sourceDecisionBlock1110 enumeration target outcomes extension
  · exact sourceDecisionBlock1111 enumeration target outcomes extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "exact-positive-fold-parts-and-counts" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "sealed-earth-astronomy-family-versus-registered-observations" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem scopeCriterion (value : Scope) : SFT.Host.Text.equal (scopeName value) "normalized-law-measured-correspondence-separate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordsCriterion (value : Records) : SFT.Host.Text.equal (recordsName value) "complete-source-and-adverse-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem enumerationCriterion (value : Enumeration) : SFT.Host.Text.equal (enumerationName value) "complete-declared-product" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem targetCriterion (value : Target) : SFT.Host.Text.equal (targetName value) "derivation-seal-before-target" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem outcomesCriterion (value : Outcomes) : SFT.Host.Text.equal (outcomesName value) "favorable-adverse-absent-heterogeneous-unresolved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, relationCriterion, scopeCriterion, recordsCriterion, enumerationCriterion, targetCriterion, outcomesCriterion, extensionCriterion]
  cases c with
  | mk carrier relation scope records enumeration target outcomes extension =>
    cases carrier <;> cases relation <;> cases scope <;> cases records <;> cases enumeration <;> cases target <;> cases outcomes <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.relation = .admitted ∧ c.scope = .admitted ∧ c.records = .admitted ∧ c.enumeration = .admitted ∧ c.target = .admitted ∧ c.outcomes = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier relation scope records enumeration target outcomes extension =>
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

theorem relation_rejected_rejected (c : Candidate) (h : c.relation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.relation eq
    rw [h] at field
    cases field

theorem scope_rejected_rejected (c : Candidate) (h : c.scope = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.scope eq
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

theorem enumeration_rejected_rejected (c : Candidate) (h : c.enumeration = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.enumeration eq
    rw [h] at field
    cases field

theorem target_rejected_rejected (c : Candidate) (h : c.target = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.target eq
    rw [h] at field
    cases field

theorem outcomes_rejected_rejected (c : Candidate) (h : c.outcomes = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.outcomes eq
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

end SFT.AstronomyCosmology.PriorReturnFamilyEntryGrammar
