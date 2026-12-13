import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.StereoisomerEnumerationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Constitution where
  | rejected | admitted

def constitutionName : Constitution → String
  | .rejected => "formula-without-graph"
  | .admitted => "fixed-canonical-constitutional-graph"

inductive Sites where
  | rejected | admitted

def sitesName : Sites → String
  | .rejected => "assumed-stereocentre-count"
  | .admitted => "forced-held-orientation-sites"

inductive Labels where
  | rejected | admitted

def labelsName : Labels → String
  | .rejected => "signed-coordinate-stereo"
  | .admitted => "two-fibre-held-orientation-labels"

inductive Support where
  | rejected | admitted

def supportName : Support → String
  | .rejected => "unconditional-power-of-two-count"
  | .admitted => "complete-generated-assignment-support"

inductive Symmetry where
  | rejected | admitted

def symmetryName : Symmetry → String
  | .rejected => "manual-meso-exception"
  | .admitted => "exact-automorphism-quotient"

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "name-or-drawing-comparison"
  | .admitted => "orientation-preserving-graph-identity"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "count-only-output"
  | .admitted => "member-assignment-and-equivalence-certificate"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "orientation-erasure"
  | .admitted => "single-fibre-tamper-rejected"

set_option genInjectivity false in
structure Candidate where
  constitution : Constitution
  sites : Sites
  labels : Labels
  support : Support
  symmetry : Symmetry
  identity : Identity
  certificate : Certificate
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


def sourceFields (c : Candidate) : List String := [constitutionName c.constitution, sitesName c.sites, labelsName c.labels, supportName c.support, symmetryName c.symmetry, identityName c.identity, certificateName c.certificate, adverseName c.adverse]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "constitution=" (constitutionName c.constitution), SFT.Host.Text.append "sites=" (sitesName c.sites), SFT.Host.Text.append "labels=" (labelsName c.labels), SFT.Host.Text.append "support=" (supportName c.support), SFT.Host.Text.append "symmetry=" (symmetryName c.symmetry), SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "certificate=" (certificateName c.certificate), SFT.Host.Text.append "adverse=" (adverseName c.adverse)]
def survivorId : String := "fixed-canonical-constitutional-graph__forced-held-orientation-sites__two-fibre-held-orientation-labels__complete-generated-assignment-support__exact-automorphism-quotient__orientation-preserving-graph-identity__member-assignment-and-equivalence-certificate__single-fibre-tamper-rejected"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (constitutionName c.constitution) "fixed-canonical-constitutional-graph" &&
  SFT.Host.Text.equal (sitesName c.sites) "forced-held-orientation-sites" &&
  SFT.Host.Text.equal (labelsName c.labels) "two-fibre-held-orientation-labels" &&
  SFT.Host.Text.equal (supportName c.support) "complete-generated-assignment-support" &&
  SFT.Host.Text.equal (symmetryName c.symmetry) "exact-automorphism-quotient" &&
  SFT.Host.Text.equal (identityName c.identity) "orientation-preserving-graph-identity" &&
  SFT.Host.Text.equal (certificateName c.certificate) "member-assignment-and-equivalence-certificate" &&
  SFT.Host.Text.equal (adverseName c.adverse) "single-fibre-tamper-rejected"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (constitutionName c.constitution) "fixed-canonical-constitutional-graph") then "formula-without-graph closes a distinction required by constitution." else
  if !(SFT.Host.Text.equal (sitesName c.sites) "forced-held-orientation-sites") then "assumed-stereocentre-count closes a distinction required by sites." else
  if !(SFT.Host.Text.equal (labelsName c.labels) "two-fibre-held-orientation-labels") then "signed-coordinate-stereo closes a distinction required by labels." else
  if !(SFT.Host.Text.equal (supportName c.support) "complete-generated-assignment-support") then "unconditional-power-of-two-count closes a distinction required by support." else
  if !(SFT.Host.Text.equal (symmetryName c.symmetry) "exact-automorphism-quotient") then "manual-meso-exception closes a distinction required by symmetry." else
  if !(SFT.Host.Text.equal (identityName c.identity) "orientation-preserving-graph-identity") then "name-or-drawing-comparison closes a distinction required by identity." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "member-assignment-and-equivalence-certificate") then "count-only-output closes a distinction required by certificate." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "single-fibre-tamper-rejected") then "orientation-erasure closes a distinction required by adverse." else
  "fixed-canonical-constitutional-graph__forced-held-orientation-sites__two-fibre-held-orientation-labels__complete-generated-assignment-support__exact-automorphism-quotient__orientation-preserving-graph-identity__member-assignment-and-equivalence-certificate__single-fibre-tamper-rejected"

def generationRule : String := "Generate the literal product of the eight frozen COMP-005 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-005 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Constitution.rejected,Constitution.admitted]).flatMap fun constitution =>
  ([Sites.rejected,Sites.admitted]).flatMap fun sites =>
  ([Labels.rejected,Labels.admitted]).flatMap fun labels =>
  ([Support.rejected,Support.admitted]).flatMap fun support =>
  ([Symmetry.rejected,Symmetry.admitted]).flatMap fun symmetry =>
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Certificate.rejected,Certificate.admitted]).flatMap fun certificate =>
  ([Adverse.rejected,Adverse.admitted]).map fun adverse =>
  ⟨constitution,sites,labels,support,symmetry,identity,certificate,adverse⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk constitution sites labels support symmetry identity certificate adverse =>
    have hconstitution : constitution ∈ [Constitution.rejected,Constitution.admitted] := by
      cases constitution <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsites : sites ∈ [Sites.rejected,Sites.admitted] := by
      cases sites <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hlabels : labels ∈ [Labels.rejected,Labels.admitted] := by
      cases labels <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsupport : support ∈ [Support.rejected,Support.admitted] := by
      cases support <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsymmetry : symmetry ∈ [Symmetry.rejected,Symmetry.admitted] := by
      cases symmetry <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ constitution _ hconstitution
    apply CommonRefinement.memFlatMap _ _ sites _ hsites
    apply CommonRefinement.memFlatMap _ _ labels _ hlabels
    apply CommonRefinement.memFlatMap _ _ support _ hsupport
    apply CommonRefinement.memFlatMap _ _ symmetry _ hsymmetry
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ certificate _ hcertificate
    exact Count.TraceDerivation.memMap _ adverse _ hadverse

theorem sourceDecisionBlock0000 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock0001 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock0010 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock0011 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock0100 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock0101 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock0110 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock0111 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock1000 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock1001 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock1010 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock1011 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock1100 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock1101 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock1110 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionBlock1111 (symmetry : Symmetry) (identity : Identity) (certificate : Certificate) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,symmetry,identity,certificate,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,symmetry,identity,certificate,adverse⟩ := by
 cases symmetry <;> cases identity <;> cases certificate <;> cases adverse <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk constitution sites labels support symmetry identity certificate adverse =>
  cases constitution <;> cases sites <;> cases labels <;> cases support
  · exact sourceDecisionBlock0000 symmetry identity certificate adverse
  · exact sourceDecisionBlock0001 symmetry identity certificate adverse
  · exact sourceDecisionBlock0010 symmetry identity certificate adverse
  · exact sourceDecisionBlock0011 symmetry identity certificate adverse
  · exact sourceDecisionBlock0100 symmetry identity certificate adverse
  · exact sourceDecisionBlock0101 symmetry identity certificate adverse
  · exact sourceDecisionBlock0110 symmetry identity certificate adverse
  · exact sourceDecisionBlock0111 symmetry identity certificate adverse
  · exact sourceDecisionBlock1000 symmetry identity certificate adverse
  · exact sourceDecisionBlock1001 symmetry identity certificate adverse
  · exact sourceDecisionBlock1010 symmetry identity certificate adverse
  · exact sourceDecisionBlock1011 symmetry identity certificate adverse
  · exact sourceDecisionBlock1100 symmetry identity certificate adverse
  · exact sourceDecisionBlock1101 symmetry identity certificate adverse
  · exact sourceDecisionBlock1110 symmetry identity certificate adverse
  · exact sourceDecisionBlock1111 symmetry identity certificate adverse

theorem constitutionCriterion (value : Constitution) : SFT.Host.Text.equal (constitutionName value) "fixed-canonical-constitutional-graph" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem sitesCriterion (value : Sites) : SFT.Host.Text.equal (sitesName value) "forced-held-orientation-sites" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem labelsCriterion (value : Labels) : SFT.Host.Text.equal (labelsName value) "two-fibre-held-orientation-labels" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem supportCriterion (value : Support) : SFT.Host.Text.equal (supportName value) "complete-generated-assignment-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem symmetryCriterion (value : Symmetry) : SFT.Host.Text.equal (symmetryName value) "exact-automorphism-quotient" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "orientation-preserving-graph-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "member-assignment-and-equivalence-certificate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "single-fibre-tamper-rejected" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [constitutionCriterion, sitesCriterion, labelsCriterion, supportCriterion, symmetryCriterion, identityCriterion, certificateCriterion, adverseCriterion]
  cases c with
  | mk constitution sites labels support symmetry identity certificate adverse =>
    cases constitution <;> cases sites <;> cases labels <;> cases support <;> cases symmetry <;> cases identity <;> cases certificate <;> cases adverse
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.constitution = .admitted ∧ c.sites = .admitted ∧ c.labels = .admitted ∧ c.support = .admitted ∧ c.symmetry = .admitted ∧ c.identity = .admitted ∧ c.certificate = .admitted ∧ c.adverse = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk constitution sites labels support symmetry identity certificate adverse =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem constitution_rejected_rejected (c : Candidate) (h : c.constitution = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.constitution eq
    rw [h] at field
    cases field

theorem sites_rejected_rejected (c : Candidate) (h : c.sites = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.sites eq
    rw [h] at field
    cases field

theorem labels_rejected_rejected (c : Candidate) (h : c.labels = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.labels eq
    rw [h] at field
    cases field

theorem support_rejected_rejected (c : Candidate) (h : c.support = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.support eq
    rw [h] at field
    cases field

theorem symmetry_rejected_rejected (c : Candidate) (h : c.symmetry = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.symmetry eq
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

theorem certificate_rejected_rejected (c : Candidate) (h : c.certificate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.certificate eq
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

end SFT.Chemistry.StereoisomerEnumerationGrammar
