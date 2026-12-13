import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.MolecularGraphIsomorphismGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Domain where
  | rejected | admitted

def domainName : Domain → String
  | .rejected => "formula-only-comparison"
  | .admitted => "complete-graph-domain"

inductive Mapping where
  | rejected | admitted

def mappingName : Mapping → String
  | .rejected => "partial-or-many-to-one-map"
  | .admitted => "complete-atom-bijection"

inductive Atoms where
  | rejected | admitted

def atomsName : Atoms → String
  | .rejected => "element-only-match"
  | .admitted => "all-atom-state-labels-preserved"

inductive Bonds where
  | rejected | admitted

def bondsName : Bonds → String
  | .rejected => "connectivity-only-match"
  | .admitted => "all-bond-order-labels-preserved"

inductive Orientation where
  | rejected | admitted

def orientationName : Orientation → String
  | .rejected => "stereo-isotope-charge-erasure"
  | .admitted => "all-held-fibres-preserved"

inductive Enumeration where
  | rejected | admitted

def enumerationName : Enumeration → String
  | .rejected => "one-heuristic-labelling"
  | .admitted => "complete-unresolved-cell-permutation-census"

inductive Decision where
  | rejected | admitted

def decisionName : Decision → String
  | .rejected => "database-id-equality"
  | .admitted => "canonical-word-and-witness-equivalence"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "near-match-accepted"
  | .admitted => "every-single-distinction-tamper-rejected"

set_option genInjectivity false in
structure Candidate where
  domain : Domain
  mapping : Mapping
  atoms : Atoms
  bonds : Bonds
  orientation : Orientation
  enumeration : Enumeration
  decision : Decision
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


def sourceFields (c : Candidate) : List String := [domainName c.domain, mappingName c.mapping, atomsName c.atoms, bondsName c.bonds, orientationName c.orientation, enumerationName c.enumeration, decisionName c.decision, adverseName c.adverse]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "domain=" (domainName c.domain), SFT.Host.Text.append "mapping=" (mappingName c.mapping), SFT.Host.Text.append "atoms=" (atomsName c.atoms), SFT.Host.Text.append "bonds=" (bondsName c.bonds), SFT.Host.Text.append "orientation=" (orientationName c.orientation), SFT.Host.Text.append "enumeration=" (enumerationName c.enumeration), SFT.Host.Text.append "decision=" (decisionName c.decision), SFT.Host.Text.append "adverse=" (adverseName c.adverse)]
def survivorId : String := "complete-graph-domain__complete-atom-bijection__all-atom-state-labels-preserved__all-bond-order-labels-preserved__all-held-fibres-preserved__complete-unresolved-cell-permutation-census__canonical-word-and-witness-equivalence__every-single-distinction-tamper-rejected"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (domainName c.domain) "complete-graph-domain" &&
  SFT.Host.Text.equal (mappingName c.mapping) "complete-atom-bijection" &&
  SFT.Host.Text.equal (atomsName c.atoms) "all-atom-state-labels-preserved" &&
  SFT.Host.Text.equal (bondsName c.bonds) "all-bond-order-labels-preserved" &&
  SFT.Host.Text.equal (orientationName c.orientation) "all-held-fibres-preserved" &&
  SFT.Host.Text.equal (enumerationName c.enumeration) "complete-unresolved-cell-permutation-census" &&
  SFT.Host.Text.equal (decisionName c.decision) "canonical-word-and-witness-equivalence" &&
  SFT.Host.Text.equal (adverseName c.adverse) "every-single-distinction-tamper-rejected"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (domainName c.domain) "complete-graph-domain") then "formula-only-comparison closes a distinction required by domain." else
  if !(SFT.Host.Text.equal (mappingName c.mapping) "complete-atom-bijection") then "partial-or-many-to-one-map closes a distinction required by mapping." else
  if !(SFT.Host.Text.equal (atomsName c.atoms) "all-atom-state-labels-preserved") then "element-only-match closes a distinction required by atoms." else
  if !(SFT.Host.Text.equal (bondsName c.bonds) "all-bond-order-labels-preserved") then "connectivity-only-match closes a distinction required by bonds." else
  if !(SFT.Host.Text.equal (orientationName c.orientation) "all-held-fibres-preserved") then "stereo-isotope-charge-erasure closes a distinction required by orientation." else
  if !(SFT.Host.Text.equal (enumerationName c.enumeration) "complete-unresolved-cell-permutation-census") then "one-heuristic-labelling closes a distinction required by enumeration." else
  if !(SFT.Host.Text.equal (decisionName c.decision) "canonical-word-and-witness-equivalence") then "database-id-equality closes a distinction required by decision." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "every-single-distinction-tamper-rejected") then "near-match-accepted closes a distinction required by adverse." else
  "complete-graph-domain__complete-atom-bijection__all-atom-state-labels-preserved__all-bond-order-labels-preserved__all-held-fibres-preserved__complete-unresolved-cell-permutation-census__canonical-word-and-witness-equivalence__every-single-distinction-tamper-rejected"

def generationRule : String := "Generate the literal product of the eight frozen COMP-002 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-002 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Domain.rejected,Domain.admitted]).flatMap fun domain =>
  ([Mapping.rejected,Mapping.admitted]).flatMap fun mapping =>
  ([Atoms.rejected,Atoms.admitted]).flatMap fun atoms =>
  ([Bonds.rejected,Bonds.admitted]).flatMap fun bonds =>
  ([Orientation.rejected,Orientation.admitted]).flatMap fun orientation =>
  ([Enumeration.rejected,Enumeration.admitted]).flatMap fun enumeration =>
  ([Decision.rejected,Decision.admitted]).flatMap fun decision =>
  ([Adverse.rejected,Adverse.admitted]).map fun adverse =>
  ⟨domain,mapping,atoms,bonds,orientation,enumeration,decision,adverse⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk domain mapping atoms bonds orientation enumeration decision adverse =>
    have hdomain : domain ∈ [Domain.rejected,Domain.admitted] := by
      cases domain <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmapping : mapping ∈ [Mapping.rejected,Mapping.admitted] := by
      cases mapping <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hatoms : atoms ∈ [Atoms.rejected,Atoms.admitted] := by
      cases atoms <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hbonds : bonds ∈ [Bonds.rejected,Bonds.admitted] := by
      cases bonds <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horientation : orientation ∈ [Orientation.rejected,Orientation.admitted] := by
      cases orientation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have henumeration : enumeration ∈ [Enumeration.rejected,Enumeration.admitted] := by
      cases enumeration <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdecision : decision ∈ [Decision.rejected,Decision.admitted] := by
      cases decision <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ domain _ hdomain
    apply CommonRefinement.memFlatMap _ _ mapping _ hmapping
    apply CommonRefinement.memFlatMap _ _ atoms _ hatoms
    apply CommonRefinement.memFlatMap _ _ bonds _ hbonds
    apply CommonRefinement.memFlatMap _ _ orientation _ horientation
    apply CommonRefinement.memFlatMap _ _ enumeration _ henumeration
    apply CommonRefinement.memFlatMap _ _ decision _ hdecision
    exact Count.TraceDerivation.memMap _ adverse _ hadverse

theorem sourceDecisionBlock0000 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock0001 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock0010 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock0011 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock0100 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock0101 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock0110 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock0111 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock1000 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock1001 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock1010 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock1011 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock1100 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock1101 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock1110 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionBlock1111 (orientation : Orientation) (enumeration : Enumeration) (decision : Decision) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,orientation,enumeration,decision,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,orientation,enumeration,decision,adverse⟩ := by
 cases orientation <;> cases enumeration <;> cases decision <;> cases adverse <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk domain mapping atoms bonds orientation enumeration decision adverse =>
  cases domain <;> cases mapping <;> cases atoms <;> cases bonds
  · exact sourceDecisionBlock0000 orientation enumeration decision adverse
  · exact sourceDecisionBlock0001 orientation enumeration decision adverse
  · exact sourceDecisionBlock0010 orientation enumeration decision adverse
  · exact sourceDecisionBlock0011 orientation enumeration decision adverse
  · exact sourceDecisionBlock0100 orientation enumeration decision adverse
  · exact sourceDecisionBlock0101 orientation enumeration decision adverse
  · exact sourceDecisionBlock0110 orientation enumeration decision adverse
  · exact sourceDecisionBlock0111 orientation enumeration decision adverse
  · exact sourceDecisionBlock1000 orientation enumeration decision adverse
  · exact sourceDecisionBlock1001 orientation enumeration decision adverse
  · exact sourceDecisionBlock1010 orientation enumeration decision adverse
  · exact sourceDecisionBlock1011 orientation enumeration decision adverse
  · exact sourceDecisionBlock1100 orientation enumeration decision adverse
  · exact sourceDecisionBlock1101 orientation enumeration decision adverse
  · exact sourceDecisionBlock1110 orientation enumeration decision adverse
  · exact sourceDecisionBlock1111 orientation enumeration decision adverse

theorem domainCriterion (value : Domain) : SFT.Host.Text.equal (domainName value) "complete-graph-domain" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem mappingCriterion (value : Mapping) : SFT.Host.Text.equal (mappingName value) "complete-atom-bijection" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem atomsCriterion (value : Atoms) : SFT.Host.Text.equal (atomsName value) "all-atom-state-labels-preserved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem bondsCriterion (value : Bonds) : SFT.Host.Text.equal (bondsName value) "all-bond-order-labels-preserved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orientationCriterion (value : Orientation) : SFT.Host.Text.equal (orientationName value) "all-held-fibres-preserved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem enumerationCriterion (value : Enumeration) : SFT.Host.Text.equal (enumerationName value) "complete-unresolved-cell-permutation-census" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem decisionCriterion (value : Decision) : SFT.Host.Text.equal (decisionName value) "canonical-word-and-witness-equivalence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "every-single-distinction-tamper-rejected" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [domainCriterion, mappingCriterion, atomsCriterion, bondsCriterion, orientationCriterion, enumerationCriterion, decisionCriterion, adverseCriterion]
  cases c with
  | mk domain mapping atoms bonds orientation enumeration decision adverse =>
    cases domain <;> cases mapping <;> cases atoms <;> cases bonds <;> cases orientation <;> cases enumeration <;> cases decision <;> cases adverse
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.domain = .admitted ∧ c.mapping = .admitted ∧ c.atoms = .admitted ∧ c.bonds = .admitted ∧ c.orientation = .admitted ∧ c.enumeration = .admitted ∧ c.decision = .admitted ∧ c.adverse = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk domain mapping atoms bonds orientation enumeration decision adverse =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem domain_rejected_rejected (c : Candidate) (h : c.domain = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.domain eq
    rw [h] at field
    cases field

theorem mapping_rejected_rejected (c : Candidate) (h : c.mapping = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.mapping eq
    rw [h] at field
    cases field

theorem atoms_rejected_rejected (c : Candidate) (h : c.atoms = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.atoms eq
    rw [h] at field
    cases field

theorem bonds_rejected_rejected (c : Candidate) (h : c.bonds = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.bonds eq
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

theorem enumeration_rejected_rejected (c : Candidate) (h : c.enumeration = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.enumeration eq
    rw [h] at field
    cases field

theorem decision_rejected_rejected (c : Candidate) (h : c.decision = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.decision eq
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

end SFT.Chemistry.MolecularGraphIsomorphismGrammar
