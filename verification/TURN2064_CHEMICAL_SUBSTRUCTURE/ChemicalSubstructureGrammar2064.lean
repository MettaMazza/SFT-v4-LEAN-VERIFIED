import «work».ChemicalSubstructureCarrier2064
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.ChemicalSubstructureGrammar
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

structure Candidate where
  query : Query
  target : Target
  mapping : Mapping
  atoms : Atoms
  bonds : Bonds
  orientation : Orientation
  enumeration : Enumeration
  adverse : Adverse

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
    exact Count.TraceDerivation.memMap _ extension _ hextension

set_option maxHeartbeats 20000000 in
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk query target mapping atoms bonds orientation enumeration adverse =>
    cases query <;> cases target <;> cases mapping <;> cases atoms <;> cases bonds <;> cases orientation <;> cases enumeration <;> cases adverse
    all_goals rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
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

end SFT.Physics.ChemicalSubstructureGrammar
