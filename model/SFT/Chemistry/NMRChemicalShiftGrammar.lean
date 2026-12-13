import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.NMRChemicalShiftGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "detached-shift-number"
  | .admitted => "held-molecular-carrier"

inductive Nucleus where
  | rejected | admitted

def nucleusName : Nucleus → String
  | .rejected => "element-only-spectrum"
  | .admitted => "held-nucleus-identity"

inductive Site where
  | rejected | admitted

def siteName : Site → String
  | .rejected => "unordered-peak-list"
  | .admitted => "complete-nucleus-site-map"

inductive Reference where
  | rejected | admitted

def referenceName : Reference → String
  | .rejected => "absolute-frequency-relabeled-shift"
  | .admitted => "held-reference-comparison"

inductive Environment where
  | rejected | admitted

def environmentName : Environment → String
  | .rejected => "unconditioned-universal-shift"
  | .admitted => "held-solvent-and-condition"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "signed-or-floating-shift-premise"
  | .admitted => "held-side-positive-exact-ratio-or-EmptyOne"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-assigned-peaks"
  | .admitted => "complete-shift-uncertainty-ambiguity-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "renormalized-added-spectrum"
  | .admitted => "successor-retains-and-appends-complete-sites"

set_option genInjectivity false in
structure Candidate where
  identity : Identity
  nucleus : Nucleus
  site : Site
  reference : Reference
  environment : Environment
  relation : Relation
  custody : Custody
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


def sourceFields (c : Candidate) : List String := [identityName c.identity, nucleusName c.nucleus, siteName c.site, referenceName c.reference, environmentName c.environment, relationName c.relation, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "nucleus=" (nucleusName c.nucleus), SFT.Host.Text.append "site=" (siteName c.site), SFT.Host.Text.append "reference=" (referenceName c.reference), SFT.Host.Text.append "environment=" (environmentName c.environment), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-molecular-carrier__held-nucleus-identity__complete-nucleus-site-map__held-reference-comparison__held-solvent-and-condition__held-side-positive-exact-ratio-or-EmptyOne__complete-shift-uncertainty-ambiguity-custody__successor-retains-and-appends-complete-sites"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (identityName c.identity) "held-molecular-carrier" &&
  SFT.Host.Text.equal (nucleusName c.nucleus) "held-nucleus-identity" &&
  SFT.Host.Text.equal (siteName c.site) "complete-nucleus-site-map" &&
  SFT.Host.Text.equal (referenceName c.reference) "held-reference-comparison" &&
  SFT.Host.Text.equal (environmentName c.environment) "held-solvent-and-condition" &&
  SFT.Host.Text.equal (relationName c.relation) "held-side-positive-exact-ratio-or-EmptyOne" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-shift-uncertainty-ambiguity-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-sites"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (identityName c.identity) "held-molecular-carrier") then "A scalar cannot identify a molecular observation." else
  if !(SFT.Host.Text.equal (nucleusName c.nucleus) "held-nucleus-identity") then "Element name loses isotope and observed nucleus." else
  if !(SFT.Host.Text.equal (siteName c.site) "complete-nucleus-site-map") then "An unordered list loses molecular attribution." else
  if !(SFT.Host.Text.equal (referenceName c.reference) "held-reference-comparison") then "A shift exists only relative to a named reference." else
  if !(SFT.Host.Text.equal (environmentName c.environment) "held-solvent-and-condition") then "Solvent and conditions can change the observation." else
  if !(SFT.Host.Text.equal (relationName c.relation) "held-side-positive-exact-ratio-or-EmptyOne") then "A sign or float is not a native exact relation." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-shift-uncertainty-ambiguity-custody") then "Selection hides ambiguity and adverse rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-sites") then "Renormalization erases prior custody." else
  "held-molecular-carrier__held-nucleus-identity__complete-nucleus-site-map__held-reference-comparison__held-solvent-and-condition__held-side-positive-exact-ratio-or-EmptyOne__complete-shift-uncertainty-ambiguity-custody__successor-retains-and-appends-complete-sites"

def generationRule : String := "Generate the literal product of eight registered NMR-custody decisions."
def grammarBoundary : String := "Eight dimensions exhaust carrier, nucleus, site, reference, environment, exact relation, custody and extension."

def candidates : List Candidate :=
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Nucleus.rejected,Nucleus.admitted]).flatMap fun nucleus =>
  ([Site.rejected,Site.admitted]).flatMap fun site =>
  ([Reference.rejected,Reference.admitted]).flatMap fun reference =>
  ([Environment.rejected,Environment.admitted]).flatMap fun environment =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨identity,nucleus,site,reference,environment,relation,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk identity nucleus site reference environment relation custody extension =>
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hnucleus : nucleus ∈ [Nucleus.rejected,Nucleus.admitted] := by
      cases nucleus <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsite : site ∈ [Site.rejected,Site.admitted] := by
      cases site <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hreference : reference ∈ [Reference.rejected,Reference.admitted] := by
      cases reference <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have henvironment : environment ∈ [Environment.rejected,Environment.admitted] := by
      cases environment <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ nucleus _ hnucleus
    apply CommonRefinement.memFlatMap _ _ site _ hsite
    apply CommonRefinement.memFlatMap _ _ reference _ hreference
    apply CommonRefinement.memFlatMap _ _ environment _ henvironment
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,environment,relation,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,environment,relation,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,environment,relation,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,environment,relation,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,environment,relation,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,environment,relation,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,environment,relation,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,environment,relation,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,environment,relation,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,environment,relation,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,environment,relation,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,environment,relation,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,environment,relation,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,environment,relation,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,environment,relation,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (environment : Environment) (relation : Relation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,environment,relation,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,environment,relation,custody,extension⟩ := by
 cases environment <;> cases relation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk identity nucleus site reference environment relation custody extension =>
  cases identity <;> cases nucleus <;> cases site <;> cases reference
  · exact sourceDecisionBlock0000 environment relation custody extension
  · exact sourceDecisionBlock0001 environment relation custody extension
  · exact sourceDecisionBlock0010 environment relation custody extension
  · exact sourceDecisionBlock0011 environment relation custody extension
  · exact sourceDecisionBlock0100 environment relation custody extension
  · exact sourceDecisionBlock0101 environment relation custody extension
  · exact sourceDecisionBlock0110 environment relation custody extension
  · exact sourceDecisionBlock0111 environment relation custody extension
  · exact sourceDecisionBlock1000 environment relation custody extension
  · exact sourceDecisionBlock1001 environment relation custody extension
  · exact sourceDecisionBlock1010 environment relation custody extension
  · exact sourceDecisionBlock1011 environment relation custody extension
  · exact sourceDecisionBlock1100 environment relation custody extension
  · exact sourceDecisionBlock1101 environment relation custody extension
  · exact sourceDecisionBlock1110 environment relation custody extension
  · exact sourceDecisionBlock1111 environment relation custody extension

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "held-molecular-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem nucleusCriterion (value : Nucleus) : SFT.Host.Text.equal (nucleusName value) "held-nucleus-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem siteCriterion (value : Site) : SFT.Host.Text.equal (siteName value) "complete-nucleus-site-map" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem referenceCriterion (value : Reference) : SFT.Host.Text.equal (referenceName value) "held-reference-comparison" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem environmentCriterion (value : Environment) : SFT.Host.Text.equal (environmentName value) "held-solvent-and-condition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "held-side-positive-exact-ratio-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-shift-uncertainty-ambiguity-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-retains-and-appends-complete-sites" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [identityCriterion, nucleusCriterion, siteCriterion, referenceCriterion, environmentCriterion, relationCriterion, custodyCriterion, extensionCriterion]
  cases c with
  | mk identity nucleus site reference environment relation custody extension =>
    cases identity <;> cases nucleus <;> cases site <;> cases reference <;> cases environment <;> cases relation <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.identity = .admitted ∧ c.nucleus = .admitted ∧ c.site = .admitted ∧ c.reference = .admitted ∧ c.environment = .admitted ∧ c.relation = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk identity nucleus site reference environment relation custody extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem identity_rejected_rejected (c : Candidate) (h : c.identity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.identity eq
    rw [h] at field
    cases field

theorem nucleus_rejected_rejected (c : Candidate) (h : c.nucleus = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.nucleus eq
    rw [h] at field
    cases field

theorem site_rejected_rejected (c : Candidate) (h : c.site = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.site eq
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

theorem environment_rejected_rejected (c : Candidate) (h : c.environment = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.environment eq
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

theorem custody_rejected_rejected (c : Candidate) (h : c.custody = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.custody eq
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

end SFT.Chemistry.NMRChemicalShiftGrammar
