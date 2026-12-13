import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerConformationSizeGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Chain where
  | rejected | admitted

def chainName : Chain → String
  | .rejected => "mass-only-chain"
  | .admitted => "complete-ordered-chain-carrier"

inductive States where
  | rejected | admitted

def statesName : States → String
  | .rejected => "one-equilibrium-shape"
  | .admitted => "complete-generated-finite-conformation-support"

inductive Positions where
  | rejected | admitted

def positionsName : Positions → String
  | .rejected => "continuum-coordinate-field"
  | .admitted => "exact-rational-position-word"

inductive Centre where
  | rejected | admitted

def centreName : Centre → String
  | .rejected => "assumed-origin"
  | .admitted => "exact-finite-centroid"

inductive Size where
  | rejected | admitted

def sizeName : Size → String
  | .rejected => "root-mean-radius"
  | .admitted => "exact-mean-squared-centroid-distance"

inductive Ensemble where
  | rejected | admitted

def ensembleName : Ensemble → String
  | .rejected => "random-walk-premise"
  | .admitted => "explicit-state-and-weight-census"

inductive Scope where
  | rejected | admitted

def scopeName : Scope → String
  | .rejected => "asymptotic-universal-law"
  | .admitted => "declared-chain-state-and-resolution-boundary"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "size-scalar-only"
  | .admitted => "positions-centroid-squares-weights-and-boundary-trace"

set_option genInjectivity false in
structure Candidate where
  chain : Chain
  states : States
  positions : Positions
  centre : Centre
  size : Size
  ensemble : Ensemble
  scope : Scope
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


def sourceFields (c : Candidate) : List String := [chainName c.chain, statesName c.states, positionsName c.positions, centreName c.centre, sizeName c.size, ensembleName c.ensemble, scopeName c.scope, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "chain=" (chainName c.chain), SFT.Host.Text.append "states=" (statesName c.states), SFT.Host.Text.append "positions=" (positionsName c.positions), SFT.Host.Text.append "centre=" (centreName c.centre), SFT.Host.Text.append "size=" (sizeName c.size), SFT.Host.Text.append "ensemble=" (ensembleName c.ensemble), SFT.Host.Text.append "scope=" (scopeName c.scope), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-ordered-chain-carrier__complete-generated-finite-conformation-support__exact-rational-position-word__exact-finite-centroid__exact-mean-squared-centroid-distance__explicit-state-and-weight-census__declared-chain-state-and-resolution-boundary__positions-centroid-squares-weights-and-boundary-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (chainName c.chain) "complete-ordered-chain-carrier" &&
  SFT.Host.Text.equal (statesName c.states) "complete-generated-finite-conformation-support" &&
  SFT.Host.Text.equal (positionsName c.positions) "exact-rational-position-word" &&
  SFT.Host.Text.equal (centreName c.centre) "exact-finite-centroid" &&
  SFT.Host.Text.equal (sizeName c.size) "exact-mean-squared-centroid-distance" &&
  SFT.Host.Text.equal (ensembleName c.ensemble) "explicit-state-and-weight-census" &&
  SFT.Host.Text.equal (scopeName c.scope) "declared-chain-state-and-resolution-boundary" &&
  SFT.Host.Text.equal (certificateName c.certificate) "positions-centroid-squares-weights-and-boundary-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (chainName c.chain) "complete-ordered-chain-carrier") then "mass-only-chain closes a distinction required by chain." else
  if !(SFT.Host.Text.equal (statesName c.states) "complete-generated-finite-conformation-support") then "one-equilibrium-shape closes a distinction required by states." else
  if !(SFT.Host.Text.equal (positionsName c.positions) "exact-rational-position-word") then "continuum-coordinate-field closes a distinction required by positions." else
  if !(SFT.Host.Text.equal (centreName c.centre) "exact-finite-centroid") then "assumed-origin closes a distinction required by centre." else
  if !(SFT.Host.Text.equal (sizeName c.size) "exact-mean-squared-centroid-distance") then "root-mean-radius closes a distinction required by size." else
  if !(SFT.Host.Text.equal (ensembleName c.ensemble) "explicit-state-and-weight-census") then "random-walk-premise closes a distinction required by ensemble." else
  if !(SFT.Host.Text.equal (scopeName c.scope) "declared-chain-state-and-resolution-boundary") then "asymptotic-universal-law closes a distinction required by scope." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "positions-centroid-squares-weights-and-boundary-trace") then "size-scalar-only closes a distinction required by certificate." else
  "complete-ordered-chain-carrier__complete-generated-finite-conformation-support__exact-rational-position-word__exact-finite-centroid__exact-mean-squared-centroid-distance__explicit-state-and-weight-census__declared-chain-state-and-resolution-boundary__positions-centroid-squares-weights-and-boundary-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-010 decisions."
def grammarBoundary : String := "The eight POLY-010 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Chain.rejected,Chain.admitted]).flatMap fun chain =>
  ([States.rejected,States.admitted]).flatMap fun states =>
  ([Positions.rejected,Positions.admitted]).flatMap fun positions =>
  ([Centre.rejected,Centre.admitted]).flatMap fun centre =>
  ([Size.rejected,Size.admitted]).flatMap fun size =>
  ([Ensemble.rejected,Ensemble.admitted]).flatMap fun ensemble =>
  ([Scope.rejected,Scope.admitted]).flatMap fun scope =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨chain,states,positions,centre,size,ensemble,scope,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk chain states positions centre size ensemble scope certificate =>
    have hchain : chain ∈ [Chain.rejected,Chain.admitted] := by
      cases chain <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstates : states ∈ [States.rejected,States.admitted] := by
      cases states <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpositions : positions ∈ [Positions.rejected,Positions.admitted] := by
      cases positions <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcentre : centre ∈ [Centre.rejected,Centre.admitted] := by
      cases centre <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsize : size ∈ [Size.rejected,Size.admitted] := by
      cases size <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hensemble : ensemble ∈ [Ensemble.rejected,Ensemble.admitted] := by
      cases ensemble <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hscope : scope ∈ [Scope.rejected,Scope.admitted] := by
      cases scope <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ chain _ hchain
    apply CommonRefinement.memFlatMap _ _ states _ hstates
    apply CommonRefinement.memFlatMap _ _ positions _ hpositions
    apply CommonRefinement.memFlatMap _ _ centre _ hcentre
    apply CommonRefinement.memFlatMap _ _ size _ hsize
    apply CommonRefinement.memFlatMap _ _ ensemble _ hensemble
    apply CommonRefinement.memFlatMap _ _ scope _ hscope
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (size : Size) (ensemble : Ensemble) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,size,ensemble,scope,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,size,ensemble,scope,certificate⟩ := by
 cases size <;> cases ensemble <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk chain states positions centre size ensemble scope certificate =>
  cases chain <;> cases states <;> cases positions <;> cases centre
  · exact sourceDecisionBlock0000 size ensemble scope certificate
  · exact sourceDecisionBlock0001 size ensemble scope certificate
  · exact sourceDecisionBlock0010 size ensemble scope certificate
  · exact sourceDecisionBlock0011 size ensemble scope certificate
  · exact sourceDecisionBlock0100 size ensemble scope certificate
  · exact sourceDecisionBlock0101 size ensemble scope certificate
  · exact sourceDecisionBlock0110 size ensemble scope certificate
  · exact sourceDecisionBlock0111 size ensemble scope certificate
  · exact sourceDecisionBlock1000 size ensemble scope certificate
  · exact sourceDecisionBlock1001 size ensemble scope certificate
  · exact sourceDecisionBlock1010 size ensemble scope certificate
  · exact sourceDecisionBlock1011 size ensemble scope certificate
  · exact sourceDecisionBlock1100 size ensemble scope certificate
  · exact sourceDecisionBlock1101 size ensemble scope certificate
  · exact sourceDecisionBlock1110 size ensemble scope certificate
  · exact sourceDecisionBlock1111 size ensemble scope certificate

theorem chainCriterion (value : Chain) : SFT.Host.Text.equal (chainName value) "complete-ordered-chain-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem statesCriterion (value : States) : SFT.Host.Text.equal (statesName value) "complete-generated-finite-conformation-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem positionsCriterion (value : Positions) : SFT.Host.Text.equal (positionsName value) "exact-rational-position-word" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem centreCriterion (value : Centre) : SFT.Host.Text.equal (centreName value) "exact-finite-centroid" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem sizeCriterion (value : Size) : SFT.Host.Text.equal (sizeName value) "exact-mean-squared-centroid-distance" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem ensembleCriterion (value : Ensemble) : SFT.Host.Text.equal (ensembleName value) "explicit-state-and-weight-census" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem scopeCriterion (value : Scope) : SFT.Host.Text.equal (scopeName value) "declared-chain-state-and-resolution-boundary" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "positions-centroid-squares-weights-and-boundary-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [chainCriterion, statesCriterion, positionsCriterion, centreCriterion, sizeCriterion, ensembleCriterion, scopeCriterion, certificateCriterion]
  cases c with
  | mk chain states positions centre size ensemble scope certificate =>
    cases chain <;> cases states <;> cases positions <;> cases centre <;> cases size <;> cases ensemble <;> cases scope <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.chain = .admitted ∧ c.states = .admitted ∧ c.positions = .admitted ∧ c.centre = .admitted ∧ c.size = .admitted ∧ c.ensemble = .admitted ∧ c.scope = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk chain states positions centre size ensemble scope certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem chain_rejected_rejected (c : Candidate) (h : c.chain = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.chain eq
    rw [h] at field
    cases field

theorem states_rejected_rejected (c : Candidate) (h : c.states = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.states eq
    rw [h] at field
    cases field

theorem positions_rejected_rejected (c : Candidate) (h : c.positions = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.positions eq
    rw [h] at field
    cases field

theorem centre_rejected_rejected (c : Candidate) (h : c.centre = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.centre eq
    rw [h] at field
    cases field

theorem size_rejected_rejected (c : Candidate) (h : c.size = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.size eq
    rw [h] at field
    cases field

theorem ensemble_rejected_rejected (c : Candidate) (h : c.ensemble = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.ensemble eq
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

theorem certificate_rejected_rejected (c : Candidate) (h : c.certificate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.certificate eq
    rw [h] at field
    cases field

end SFT.Chemistry.PolymerConformationSizeGrammar
