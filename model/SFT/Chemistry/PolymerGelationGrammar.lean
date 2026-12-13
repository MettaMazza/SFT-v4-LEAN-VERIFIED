import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerGelationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Network where
  | rejected | admitted

def networkName : Network → String
  | .rejected => "bulk-gel-label"
  | .admitted => "complete-finite-crosslink-graph"

inductive Boundaries where
  | rejected | admitted

def boundariesName : Boundaries → String
  | .rejected => "unregistered-system-extent"
  | .admitted => "disjoint-held-inlet-and-outlet-support"

inductive Connectivity where
  | rejected | admitted

def connectivityName : Connectivity → String
  | .rejected => "crosslink-count-threshold"
  | .admitted => "one-component-connects-both-boundaries"

inductive Enumeration where
  | rejected | admitted

def enumerationName : Enumeration → String
  | .rejected => "sampled-path-test"
  | .admitted => "complete-component-and-path-census"

inductive Infinity where
  | rejected | admitted

def infinityName : Infinity → String
  | .rejected => "completed-infinite-network"
  | .admitted => "declared-finite-observation-scale"

inductive Transition where
  | rejected | admitted

def transitionName : Transition → String
  | .rejected => "assumed-universal-gel-point"
  | .admitted => "first-registered-boundary-connecting-transition"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "near-spanning-network-accepted"
  | .admitted => "every-unconnected-boundary-state-rejected"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "gel-boolean-only"
  | .admitted => "graph-boundaries-component-witness-and-scale-trace"

set_option genInjectivity false in
structure Candidate where
  network : Network
  boundaries : Boundaries
  connectivity : Connectivity
  enumeration : Enumeration
  infinity : Infinity
  transition : Transition
  adverse : Adverse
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


def sourceFields (c : Candidate) : List String := [networkName c.network, boundariesName c.boundaries, connectivityName c.connectivity, enumerationName c.enumeration, infinityName c.infinity, transitionName c.transition, adverseName c.adverse, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "network=" (networkName c.network), SFT.Host.Text.append "boundaries=" (boundariesName c.boundaries), SFT.Host.Text.append "connectivity=" (connectivityName c.connectivity), SFT.Host.Text.append "enumeration=" (enumerationName c.enumeration), SFT.Host.Text.append "infinity=" (infinityName c.infinity), SFT.Host.Text.append "transition=" (transitionName c.transition), SFT.Host.Text.append "adverse=" (adverseName c.adverse), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-finite-crosslink-graph__disjoint-held-inlet-and-outlet-support__one-component-connects-both-boundaries__complete-component-and-path-census__declared-finite-observation-scale__first-registered-boundary-connecting-transition__every-unconnected-boundary-state-rejected__graph-boundaries-component-witness-and-scale-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (networkName c.network) "complete-finite-crosslink-graph" &&
  SFT.Host.Text.equal (boundariesName c.boundaries) "disjoint-held-inlet-and-outlet-support" &&
  SFT.Host.Text.equal (connectivityName c.connectivity) "one-component-connects-both-boundaries" &&
  SFT.Host.Text.equal (enumerationName c.enumeration) "complete-component-and-path-census" &&
  SFT.Host.Text.equal (infinityName c.infinity) "declared-finite-observation-scale" &&
  SFT.Host.Text.equal (transitionName c.transition) "first-registered-boundary-connecting-transition" &&
  SFT.Host.Text.equal (adverseName c.adverse) "every-unconnected-boundary-state-rejected" &&
  SFT.Host.Text.equal (certificateName c.certificate) "graph-boundaries-component-witness-and-scale-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (networkName c.network) "complete-finite-crosslink-graph") then "bulk-gel-label closes a distinction required by network." else
  if !(SFT.Host.Text.equal (boundariesName c.boundaries) "disjoint-held-inlet-and-outlet-support") then "unregistered-system-extent closes a distinction required by boundaries." else
  if !(SFT.Host.Text.equal (connectivityName c.connectivity) "one-component-connects-both-boundaries") then "crosslink-count-threshold closes a distinction required by connectivity." else
  if !(SFT.Host.Text.equal (enumerationName c.enumeration) "complete-component-and-path-census") then "sampled-path-test closes a distinction required by enumeration." else
  if !(SFT.Host.Text.equal (infinityName c.infinity) "declared-finite-observation-scale") then "completed-infinite-network closes a distinction required by infinity." else
  if !(SFT.Host.Text.equal (transitionName c.transition) "first-registered-boundary-connecting-transition") then "assumed-universal-gel-point closes a distinction required by transition." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "every-unconnected-boundary-state-rejected") then "near-spanning-network-accepted closes a distinction required by adverse." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "graph-boundaries-component-witness-and-scale-trace") then "gel-boolean-only closes a distinction required by certificate." else
  "complete-finite-crosslink-graph__disjoint-held-inlet-and-outlet-support__one-component-connects-both-boundaries__complete-component-and-path-census__declared-finite-observation-scale__first-registered-boundary-connecting-transition__every-unconnected-boundary-state-rejected__graph-boundaries-component-witness-and-scale-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-009 decisions."
def grammarBoundary : String := "The eight POLY-009 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Network.rejected,Network.admitted]).flatMap fun network =>
  ([Boundaries.rejected,Boundaries.admitted]).flatMap fun boundaries =>
  ([Connectivity.rejected,Connectivity.admitted]).flatMap fun connectivity =>
  ([Enumeration.rejected,Enumeration.admitted]).flatMap fun enumeration =>
  ([Infinity.rejected,Infinity.admitted]).flatMap fun infinity =>
  ([Transition.rejected,Transition.admitted]).flatMap fun transition =>
  ([Adverse.rejected,Adverse.admitted]).flatMap fun adverse =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨network,boundaries,connectivity,enumeration,infinity,transition,adverse,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk network boundaries connectivity enumeration infinity transition adverse certificate =>
    have hnetwork : network ∈ [Network.rejected,Network.admitted] := by
      cases network <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hboundaries : boundaries ∈ [Boundaries.rejected,Boundaries.admitted] := by
      cases boundaries <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hconnectivity : connectivity ∈ [Connectivity.rejected,Connectivity.admitted] := by
      cases connectivity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have henumeration : enumeration ∈ [Enumeration.rejected,Enumeration.admitted] := by
      cases enumeration <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hinfinity : infinity ∈ [Infinity.rejected,Infinity.admitted] := by
      cases infinity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htransition : transition ∈ [Transition.rejected,Transition.admitted] := by
      cases transition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ network _ hnetwork
    apply CommonRefinement.memFlatMap _ _ boundaries _ hboundaries
    apply CommonRefinement.memFlatMap _ _ connectivity _ hconnectivity
    apply CommonRefinement.memFlatMap _ _ enumeration _ henumeration
    apply CommonRefinement.memFlatMap _ _ infinity _ hinfinity
    apply CommonRefinement.memFlatMap _ _ transition _ htransition
    apply CommonRefinement.memFlatMap _ _ adverse _ hadverse
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (infinity : Infinity) (transition : Transition) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,infinity,transition,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,infinity,transition,adverse,certificate⟩ := by
 cases infinity <;> cases transition <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk network boundaries connectivity enumeration infinity transition adverse certificate =>
  cases network <;> cases boundaries <;> cases connectivity <;> cases enumeration
  · exact sourceDecisionBlock0000 infinity transition adverse certificate
  · exact sourceDecisionBlock0001 infinity transition adverse certificate
  · exact sourceDecisionBlock0010 infinity transition adverse certificate
  · exact sourceDecisionBlock0011 infinity transition adverse certificate
  · exact sourceDecisionBlock0100 infinity transition adverse certificate
  · exact sourceDecisionBlock0101 infinity transition adverse certificate
  · exact sourceDecisionBlock0110 infinity transition adverse certificate
  · exact sourceDecisionBlock0111 infinity transition adverse certificate
  · exact sourceDecisionBlock1000 infinity transition adverse certificate
  · exact sourceDecisionBlock1001 infinity transition adverse certificate
  · exact sourceDecisionBlock1010 infinity transition adverse certificate
  · exact sourceDecisionBlock1011 infinity transition adverse certificate
  · exact sourceDecisionBlock1100 infinity transition adverse certificate
  · exact sourceDecisionBlock1101 infinity transition adverse certificate
  · exact sourceDecisionBlock1110 infinity transition adverse certificate
  · exact sourceDecisionBlock1111 infinity transition adverse certificate

theorem networkCriterion (value : Network) : SFT.Host.Text.equal (networkName value) "complete-finite-crosslink-graph" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem boundariesCriterion (value : Boundaries) : SFT.Host.Text.equal (boundariesName value) "disjoint-held-inlet-and-outlet-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem connectivityCriterion (value : Connectivity) : SFT.Host.Text.equal (connectivityName value) "one-component-connects-both-boundaries" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem enumerationCriterion (value : Enumeration) : SFT.Host.Text.equal (enumerationName value) "complete-component-and-path-census" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem infinityCriterion (value : Infinity) : SFT.Host.Text.equal (infinityName value) "declared-finite-observation-scale" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem transitionCriterion (value : Transition) : SFT.Host.Text.equal (transitionName value) "first-registered-boundary-connecting-transition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "every-unconnected-boundary-state-rejected" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "graph-boundaries-component-witness-and-scale-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [networkCriterion, boundariesCriterion, connectivityCriterion, enumerationCriterion, infinityCriterion, transitionCriterion, adverseCriterion, certificateCriterion]
  cases c with
  | mk network boundaries connectivity enumeration infinity transition adverse certificate =>
    cases network <;> cases boundaries <;> cases connectivity <;> cases enumeration <;> cases infinity <;> cases transition <;> cases adverse <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.network = .admitted ∧ c.boundaries = .admitted ∧ c.connectivity = .admitted ∧ c.enumeration = .admitted ∧ c.infinity = .admitted ∧ c.transition = .admitted ∧ c.adverse = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk network boundaries connectivity enumeration infinity transition adverse certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem network_rejected_rejected (c : Candidate) (h : c.network = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.network eq
    rw [h] at field
    cases field

theorem boundaries_rejected_rejected (c : Candidate) (h : c.boundaries = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.boundaries eq
    rw [h] at field
    cases field

theorem connectivity_rejected_rejected (c : Candidate) (h : c.connectivity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.connectivity eq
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

theorem infinity_rejected_rejected (c : Candidate) (h : c.infinity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.infinity eq
    rw [h] at field
    cases field

theorem transition_rejected_rejected (c : Candidate) (h : c.transition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.transition eq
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

theorem certificate_rejected_rejected (c : Candidate) (h : c.certificate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.certificate eq
    rw [h] at field
    cases field

end SFT.Chemistry.PolymerGelationGrammar
