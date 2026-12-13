import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ChemicalSubstructureGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Query where
  | rejected | admitted

def queryName : Query → String
  | .rejected => "text-fragment-query"
  | .admitted => "held-query-graph"

inductive Target where
  | rejected | admitted

def targetName : Target → String
  | .rejected => "database-hit-label"
  | .admitted => "held-target-graph"

inductive Mapping where
  | rejected | admitted

def mappingName : Mapping → String
  | .rejected => "noninjective-match"
  | .admitted => "injective-carrier-map"

inductive Atoms where
  | rejected | admitted

def atomsName : Atoms → String
  | .rejected => "wildcard-unregistered-atoms"
  | .admitted => "registered-atom-label-preservation"

inductive Bonds where
  | rejected | admitted

def bondsName : Bonds → String
  | .rejected => "path-length-only-match"
  | .admitted => "exact-bond-incidence-preservation"

inductive Orientation where
  | rejected | admitted

def orientationName : Orientation → String
  | .rejected => "stereo-charge-isotope-ignored"
  | .admitted => "requested-held-fibres-preserved"

inductive Enumeration where
  | rejected | admitted

def enumerationName : Enumeration → String
  | .rejected => "first-hit-search"
  | .admitted => "all-embedding-census"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "failed-query-silently-empty"
  | .admitted => "structural-absence-with-falsification-trace"

set_option genInjectivity false in
structure Candidate where
  query : Query
  target : Target
  mapping : Mapping
  atoms : Atoms
  bonds : Bonds
  orientation : Orientation
  enumeration : Enumeration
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


def sourceFields (c : Candidate) : List String := [queryName c.query, targetName c.target, mappingName c.mapping, atomsName c.atoms, bondsName c.bonds, orientationName c.orientation, enumerationName c.enumeration, adverseName c.adverse]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "query=" (queryName c.query), SFT.Host.Text.append "target=" (targetName c.target), SFT.Host.Text.append "mapping=" (mappingName c.mapping), SFT.Host.Text.append "atoms=" (atomsName c.atoms), SFT.Host.Text.append "bonds=" (bondsName c.bonds), SFT.Host.Text.append "orientation=" (orientationName c.orientation), SFT.Host.Text.append "enumeration=" (enumerationName c.enumeration), SFT.Host.Text.append "adverse=" (adverseName c.adverse)]
def survivorId : String := "held-query-graph__held-target-graph__injective-carrier-map__registered-atom-label-preservation__exact-bond-incidence-preservation__requested-held-fibres-preserved__all-embedding-census__structural-absence-with-falsification-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (queryName c.query) "held-query-graph" &&
  SFT.Host.Text.equal (targetName c.target) "held-target-graph" &&
  SFT.Host.Text.equal (mappingName c.mapping) "injective-carrier-map" &&
  SFT.Host.Text.equal (atomsName c.atoms) "registered-atom-label-preservation" &&
  SFT.Host.Text.equal (bondsName c.bonds) "exact-bond-incidence-preservation" &&
  SFT.Host.Text.equal (orientationName c.orientation) "requested-held-fibres-preserved" &&
  SFT.Host.Text.equal (enumerationName c.enumeration) "all-embedding-census" &&
  SFT.Host.Text.equal (adverseName c.adverse) "structural-absence-with-falsification-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (queryName c.query) "held-query-graph") then "text-fragment-query closes a distinction required by query." else
  if !(SFT.Host.Text.equal (targetName c.target) "held-target-graph") then "database-hit-label closes a distinction required by target." else
  if !(SFT.Host.Text.equal (mappingName c.mapping) "injective-carrier-map") then "noninjective-match closes a distinction required by mapping." else
  if !(SFT.Host.Text.equal (atomsName c.atoms) "registered-atom-label-preservation") then "wildcard-unregistered-atoms closes a distinction required by atoms." else
  if !(SFT.Host.Text.equal (bondsName c.bonds) "exact-bond-incidence-preservation") then "path-length-only-match closes a distinction required by bonds." else
  if !(SFT.Host.Text.equal (orientationName c.orientation) "requested-held-fibres-preserved") then "stereo-charge-isotope-ignored closes a distinction required by orientation." else
  if !(SFT.Host.Text.equal (enumerationName c.enumeration) "all-embedding-census") then "first-hit-search closes a distinction required by enumeration." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "structural-absence-with-falsification-trace") then "failed-query-silently-empty closes a distinction required by adverse." else
  "held-query-graph__held-target-graph__injective-carrier-map__registered-atom-label-preservation__exact-bond-incidence-preservation__requested-held-fibres-preserved__all-embedding-census__structural-absence-with-falsification-trace"

def generationRule : String := "Generate the literal product of the eight frozen COMP-003 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-003 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Query.rejected,Query.admitted]).flatMap fun query =>
  ([Target.rejected,Target.admitted]).flatMap fun target =>
  ([Mapping.rejected,Mapping.admitted]).flatMap fun mapping =>
  ([Atoms.rejected,Atoms.admitted]).flatMap fun atoms =>
  ([Bonds.rejected,Bonds.admitted]).flatMap fun bonds =>
  ([Orientation.rejected,Orientation.admitted]).flatMap fun orientation =>
  ([Enumeration.rejected,Enumeration.admitted]).flatMap fun enumeration =>
  ([Adverse.rejected,Adverse.admitted]).map fun adverse =>
  ⟨query,target,mapping,atoms,bonds,orientation,enumeration,adverse⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk query target mapping atoms bonds orientation enumeration adverse =>
    have hquery : query ∈ [Query.rejected,Query.admitted] := by
      cases query <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htarget : target ∈ [Target.rejected,Target.admitted] := by
      cases target <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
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
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ query _ hquery
    apply CommonRefinement.memFlatMap _ _ target _ htarget
    apply CommonRefinement.memFlatMap _ _ mapping _ hmapping
    apply CommonRefinement.memFlatMap _ _ atoms _ hatoms
    apply CommonRefinement.memFlatMap _ _ bonds _ hbonds
    apply CommonRefinement.memFlatMap _ _ orientation _ horientation
    apply CommonRefinement.memFlatMap _ _ enumeration _ henumeration
    exact Count.TraceDerivation.memMap _ adverse _ hadverse

theorem sourceDecisionBlock0000 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock0001 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock0010 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock0011 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock0100 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock0101 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock0110 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock0111 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock1000 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock1001 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock1010 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock1011 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock1100 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock1101 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock1110 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionBlock1111 (bonds : Bonds) (orientation : Orientation) (enumeration : Enumeration) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,bonds,orientation,enumeration,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,bonds,orientation,enumeration,adverse⟩ := by
 cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk query target mapping atoms bonds orientation enumeration adverse =>
  cases query <;> cases target <;> cases mapping <;> cases atoms
  · exact sourceDecisionBlock0000 bonds orientation enumeration adverse
  · exact sourceDecisionBlock0001 bonds orientation enumeration adverse
  · exact sourceDecisionBlock0010 bonds orientation enumeration adverse
  · exact sourceDecisionBlock0011 bonds orientation enumeration adverse
  · exact sourceDecisionBlock0100 bonds orientation enumeration adverse
  · exact sourceDecisionBlock0101 bonds orientation enumeration adverse
  · exact sourceDecisionBlock0110 bonds orientation enumeration adverse
  · exact sourceDecisionBlock0111 bonds orientation enumeration adverse
  · exact sourceDecisionBlock1000 bonds orientation enumeration adverse
  · exact sourceDecisionBlock1001 bonds orientation enumeration adverse
  · exact sourceDecisionBlock1010 bonds orientation enumeration adverse
  · exact sourceDecisionBlock1011 bonds orientation enumeration adverse
  · exact sourceDecisionBlock1100 bonds orientation enumeration adverse
  · exact sourceDecisionBlock1101 bonds orientation enumeration adverse
  · exact sourceDecisionBlock1110 bonds orientation enumeration adverse
  · exact sourceDecisionBlock1111 bonds orientation enumeration adverse

theorem queryCriterion (value : Query) : SFT.Host.Text.equal (queryName value) "held-query-graph" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem targetCriterion (value : Target) : SFT.Host.Text.equal (targetName value) "held-target-graph" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem mappingCriterion (value : Mapping) : SFT.Host.Text.equal (mappingName value) "injective-carrier-map" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem atomsCriterion (value : Atoms) : SFT.Host.Text.equal (atomsName value) "registered-atom-label-preservation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem bondsCriterion (value : Bonds) : SFT.Host.Text.equal (bondsName value) "exact-bond-incidence-preservation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orientationCriterion (value : Orientation) : SFT.Host.Text.equal (orientationName value) "requested-held-fibres-preserved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem enumerationCriterion (value : Enumeration) : SFT.Host.Text.equal (enumerationName value) "all-embedding-census" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "structural-absence-with-falsification-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [queryCriterion, targetCriterion, mappingCriterion, atomsCriterion, bondsCriterion, orientationCriterion, enumerationCriterion, adverseCriterion]
  cases c with
  | mk query target mapping atoms bonds orientation enumeration adverse =>
    cases query <;> cases target <;> cases mapping <;> cases atoms <;> cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.query = .admitted ∧ c.target = .admitted ∧ c.mapping = .admitted ∧ c.atoms = .admitted ∧ c.bonds = .admitted ∧ c.orientation = .admitted ∧ c.enumeration = .admitted ∧ c.adverse = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk query target mapping atoms bonds orientation enumeration adverse =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem query_rejected_rejected (c : Candidate) (h : c.query = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.query eq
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

theorem adverse_rejected_rejected (c : Candidate) (h : c.adverse = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.adverse eq
    rw [h] at field
    cases field

end SFT.Chemistry.ChemicalSubstructureGrammar
