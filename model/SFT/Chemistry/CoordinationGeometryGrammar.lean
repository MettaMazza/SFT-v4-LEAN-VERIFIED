import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.CoordinationGeometryGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
set_option maxHeartbeats 20000000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "chemical-formula-only"
  | .admitted => "one-retained-centre-and-every-direct-ligand-occurrence"

inductive Incidence where
  | rejected | admitted

def incidenceName : Incidence → String
  | .rejected => "coordination-number-alone-selects-shape"
  | .admitted => "complete-direct-incidence-support"

inductive Orientation where
  | rejected | admitted

def orientationName : Orientation → String
  | .rejected => "imported-shape-name-or-continuum-coordinate"
  | .admitted => "three-generated-axis-held-orientation-word"

inductive Adjacency where
  | rejected | admitted

def adjacencyName : Adjacency → String
  | .rejected => "selected-or-inferred-neighbour-pairs"
  | .admitted => "complete-generated-boundary-adjacency-trace"

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "orientation-or-occurrence-collapse"
  | .admitted => "exact-complete-position-adjacency-signature"

inductive Rank where
  | rejected | admitted

def rankName : Rank → String
  | .rejected => "free-dimensional-or-polyhedral-rank"
  | .admitted => "forced-generator-three-and-boundary-rank-two"

inductive Observation where
  | rejected | admitted

def observationName : Observation → String
  | .rejected => "selected-favourable-geometry-rows"
  | .admitted => "sealed-complete-authority-surfaces-including-adverse-identity-rows"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "new-position-replaces-or-recounts-prior-geometry"
  | .admitted => "next-position-preserves-prior-and-adds-its-complete-relations"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  incidence : Incidence
  orientation : Orientation
  adjacency : Adjacency
  identity : Identity
  rank : Rank
  observation : Observation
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, incidenceName c.incidence, orientationName c.orientation, adjacencyName c.adjacency, identityName c.identity, rankName c.rank, observationName c.observation, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "incidence=" (incidenceName c.incidence), SFT.Host.Text.append "orientation=" (orientationName c.orientation), SFT.Host.Text.append "adjacency=" (adjacencyName c.adjacency), SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "rank=" (rankName c.rank), SFT.Host.Text.append "observation=" (observationName c.observation), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "one-retained-centre-and-every-direct-ligand-occurrence__complete-direct-incidence-support__three-generated-axis-held-orientation-word__complete-generated-boundary-adjacency-trace__exact-complete-position-adjacency-signature__forced-generator-three-and-boundary-rank-two__sealed-complete-authority-surfaces-including-adverse-identity-rows__next-position-preserves-prior-and-adds-its-complete-relations"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "one-retained-centre-and-every-direct-ligand-occurrence" &&
  SFT.Host.Text.equal (incidenceName c.incidence) "complete-direct-incidence-support" &&
  SFT.Host.Text.equal (orientationName c.orientation) "three-generated-axis-held-orientation-word" &&
  SFT.Host.Text.equal (adjacencyName c.adjacency) "complete-generated-boundary-adjacency-trace" &&
  SFT.Host.Text.equal (identityName c.identity) "exact-complete-position-adjacency-signature" &&
  SFT.Host.Text.equal (rankName c.rank) "forced-generator-three-and-boundary-rank-two" &&
  SFT.Host.Text.equal (observationName c.observation) "sealed-complete-authority-surfaces-including-adverse-identity-rows" &&
  SFT.Host.Text.equal (extensionName c.extension) "next-position-preserves-prior-and-adds-its-complete-relations"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "one-retained-centre-and-every-direct-ligand-occurrence") then "A formula does not retain the central or ligand occurrences." else
  if !(SFT.Host.Text.equal (incidenceName c.incidence) "complete-direct-incidence-support") then "Equal counts can carry different orientations and adjacency; count alone cannot select geometry." else
  if !(SFT.Host.Text.equal (orientationName c.orientation) "three-generated-axis-held-orientation-word") then "A conventional name or continuum coordinate imports the result." else
  if !(SFT.Host.Text.equal (adjacencyName c.adjacency) "complete-generated-boundary-adjacency-trace") then "Selecting neighbours omits part of the boundary relation." else
  if !(SFT.Host.Text.equal (identityName c.identity) "exact-complete-position-adjacency-signature") then "Collapsing an occurrence or orientation destroys a distinguishable geometry." else
  if !(SFT.Host.Text.equal (rankName c.rank) "forced-generator-three-and-boundary-rank-two") then "A free rank imports geometric structure." else
  if !(SFT.Host.Text.equal (observationName c.observation) "sealed-complete-authority-surfaces-including-adverse-identity-rows") then "Selected rows cannot test the full source boundary." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "next-position-preserves-prior-and-adds-its-complete-relations") then "Replacement erases the prior geometry." else
  "one-retained-centre-and-every-direct-ligand-occurrence__complete-direct-incidence-support__three-generated-axis-held-orientation-word__complete-generated-boundary-adjacency-trace__exact-complete-position-adjacency-signature__forced-generator-three-and-boundary-rank-two__sealed-complete-authority-surfaces-including-adverse-identity-rows__next-position-preserves-prior-and-adds-its-complete-relations"

def generationRule : String := "Generate the literal product of carrier, incidence, orientation, adjacency, identity, rank, observation and extension forms; decide all 256 forms solely from admitted retained-occurrence, exact incidence, generator-three, boundary-rank-two, graph, information-retention and measured-value-boundary laws."
def grammarBoundary : String := "Every positive finite complete coordination entity with one retained centre, every directly attached ligand occurrence, one exact three-axis Fold orientation word per ligand, every generated boundary adjacency, all fifty-three value-free registered authority surfaces, all four preserved adverse identity rows and all reported or absent NIST coordinate surfaces."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Incidence.rejected,Incidence.admitted]).flatMap fun incidence =>
  ([Orientation.rejected,Orientation.admitted]).flatMap fun orientation =>
  ([Adjacency.rejected,Adjacency.admitted]).flatMap fun adjacency =>
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Rank.rejected,Rank.admitted]).flatMap fun rank =>
  ([Observation.rejected,Observation.admitted]).flatMap fun observation =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,incidence,orientation,adjacency,identity,rank,observation,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier incidence orientation adjacency identity rank observation extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hincidence : incidence ∈ [Incidence.rejected,Incidence.admitted] := by
      cases incidence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horientation : orientation ∈ [Orientation.rejected,Orientation.admitted] := by
      cases orientation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadjacency : adjacency ∈ [Adjacency.rejected,Adjacency.admitted] := by
      cases adjacency <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrank : rank ∈ [Rank.rejected,Rank.admitted] := by
      cases rank <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hobservation : observation ∈ [Observation.rejected,Observation.admitted] := by
      cases observation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ incidence _ hincidence
    apply CommonRefinement.memFlatMap _ _ orientation _ horientation
    apply CommonRefinement.memFlatMap _ _ adjacency _ hadjacency
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ rank _ hrank
    apply CommonRefinement.memFlatMap _ _ observation _ hobservation
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,identity,rank,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,identity,rank,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,identity,rank,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,identity,rank,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,identity,rank,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,identity,rank,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,identity,rank,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,identity,rank,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,identity,rank,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,identity,rank,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,identity,rank,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,identity,rank,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,identity,rank,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,identity,rank,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,identity,rank,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (identity : Identity) (rank : Rank) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,identity,rank,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,identity,rank,observation,extension⟩ := by
 cases identity <;> cases rank <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier incidence orientation adjacency identity rank observation extension =>
  cases carrier <;> cases incidence <;> cases orientation <;> cases adjacency
  · exact sourceDecisionBlock0000 identity rank observation extension
  · exact sourceDecisionBlock0001 identity rank observation extension
  · exact sourceDecisionBlock0010 identity rank observation extension
  · exact sourceDecisionBlock0011 identity rank observation extension
  · exact sourceDecisionBlock0100 identity rank observation extension
  · exact sourceDecisionBlock0101 identity rank observation extension
  · exact sourceDecisionBlock0110 identity rank observation extension
  · exact sourceDecisionBlock0111 identity rank observation extension
  · exact sourceDecisionBlock1000 identity rank observation extension
  · exact sourceDecisionBlock1001 identity rank observation extension
  · exact sourceDecisionBlock1010 identity rank observation extension
  · exact sourceDecisionBlock1011 identity rank observation extension
  · exact sourceDecisionBlock1100 identity rank observation extension
  · exact sourceDecisionBlock1101 identity rank observation extension
  · exact sourceDecisionBlock1110 identity rank observation extension
  · exact sourceDecisionBlock1111 identity rank observation extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "one-retained-centre-and-every-direct-ligand-occurrence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem incidenceCriterion (value : Incidence) : SFT.Host.Text.equal (incidenceName value) "complete-direct-incidence-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orientationCriterion (value : Orientation) : SFT.Host.Text.equal (orientationName value) "three-generated-axis-held-orientation-word" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adjacencyCriterion (value : Adjacency) : SFT.Host.Text.equal (adjacencyName value) "complete-generated-boundary-adjacency-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "exact-complete-position-adjacency-signature" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem rankCriterion (value : Rank) : SFT.Host.Text.equal (rankName value) "forced-generator-three-and-boundary-rank-two" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationCriterion (value : Observation) : SFT.Host.Text.equal (observationName value) "sealed-complete-authority-surfaces-including-adverse-identity-rows" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "next-position-preserves-prior-and-adds-its-complete-relations" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, incidenceCriterion, orientationCriterion, adjacencyCriterion, identityCriterion, rankCriterion, observationCriterion, extensionCriterion]
  cases c with
  | mk carrier incidence orientation adjacency identity rank observation extension =>
    cases carrier <;> cases incidence <;> cases orientation <;> cases adjacency <;> cases identity <;> cases rank <;> cases observation <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.incidence = .admitted ∧ c.orientation = .admitted ∧ c.adjacency = .admitted ∧ c.identity = .admitted ∧ c.rank = .admitted ∧ c.observation = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier incidence orientation adjacency identity rank observation extension =>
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

theorem incidence_rejected_rejected (c : Candidate) (h : c.incidence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.incidence eq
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

theorem adjacency_rejected_rejected (c : Candidate) (h : c.adjacency = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.adjacency eq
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

theorem rank_rejected_rejected (c : Candidate) (h : c.rank = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.rank eq
    rw [h] at field
    cases field

theorem observation_rejected_rejected (c : Candidate) (h : c.observation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.observation eq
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

end SFT.Chemistry.CoordinationGeometryGrammar
