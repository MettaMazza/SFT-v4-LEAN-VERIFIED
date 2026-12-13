import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.NMRRelaxationExchangeGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "detached-relaxation-or-exchange-number"
  | .admitted => "held-molecular-carrier-and-site"

inductive States where
  | rejected | admitted

def statesName : States → String
  | .rejected => "single-state-decay-label"
  | .admitted => "held-source-and-destination-states"

inductive Process where
  | rejected | admitted

def processName : Process → String
  | .rejected => "generic-dynamics-label"
  | .admitted => "held-relaxation-or-exchange-process"

inductive Resource where
  | rejected | admitted

def resourceName : Resource → String
  | .rejected => "continuous-time-premise"
  | .admitted => "finite-positive-observation-interval"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "imported-exponential-or-fitted-rate"
  | .admitted => "exact-positive-time-or-counted-transition-rate"

inductive Observation where
  | rejected | admitted

def observationName : Observation → String
  | .rejected => "unconditioned-universal-dynamics"
  | .admitted => "held-condition-unit-and-uncertainty"

inductive Adversity where
  | rejected | admitted

def adversityName : Adversity → String
  | .rejected => "missing-or-unfavorable-rows-erased"
  | .admitted => "measured-bounded-unavailable-unresolved-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-added-timescale"
  | .admitted => "successor-retains-and-appends-complete-transitions"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  states : States
  process : Process
  resource : Resource
  relation : Relation
  observation : Observation
  adversity : Adversity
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, statesName c.states, processName c.process, resourceName c.resource, relationName c.relation, observationName c.observation, adversityName c.adversity, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "states=" (statesName c.states), SFT.Host.Text.append "process=" (processName c.process), SFT.Host.Text.append "resource=" (resourceName c.resource), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "observation=" (observationName c.observation), SFT.Host.Text.append "adversity=" (adversityName c.adversity), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-molecular-carrier-and-site__held-source-and-destination-states__held-relaxation-or-exchange-process__finite-positive-observation-interval__exact-positive-time-or-counted-transition-rate__held-condition-unit-and-uncertainty__measured-bounded-unavailable-unresolved-custody__successor-retains-and-appends-complete-transitions"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "held-molecular-carrier-and-site" &&
  SFT.Host.Text.equal (statesName c.states) "held-source-and-destination-states" &&
  SFT.Host.Text.equal (processName c.process) "held-relaxation-or-exchange-process" &&
  SFT.Host.Text.equal (resourceName c.resource) "finite-positive-observation-interval" &&
  SFT.Host.Text.equal (relationName c.relation) "exact-positive-time-or-counted-transition-rate" &&
  SFT.Host.Text.equal (observationName c.observation) "held-condition-unit-and-uncertainty" &&
  SFT.Host.Text.equal (adversityName c.adversity) "measured-bounded-unavailable-unresolved-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-transitions"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-molecular-carrier-and-site") then "A number alone cannot identify the relaxing or exchanging molecule." else
  if !(SFT.Host.Text.equal (statesName c.states) "held-source-and-destination-states") then "A transition requires source and destination states." else
  if !(SFT.Host.Text.equal (processName c.process) "held-relaxation-or-exchange-process") then "Different NMR processes cannot be conflated." else
  if !(SFT.Host.Text.equal (resourceName c.resource) "finite-positive-observation-interval") then "An ungenerated continuum is not an observation ledger." else
  if !(SFT.Host.Text.equal (relationName c.relation) "exact-positive-time-or-counted-transition-rate") then "A fitted decay form cannot force the transition law." else
  if !(SFT.Host.Text.equal (observationName c.observation) "held-condition-unit-and-uncertainty") then "Relaxation and exchange are method and condition bound." else
  if !(SFT.Host.Text.equal (adversityName c.adversity) "measured-bounded-unavailable-unresolved-custody") then "Erasure manufactures a complete trend." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-transitions") then "Refitting changes prior evidence." else
  "held-molecular-carrier-and-site__held-source-and-destination-states__held-relaxation-or-exchange-process__finite-positive-observation-interval__exact-positive-time-or-counted-transition-rate__held-condition-unit-and-uncertainty__measured-bounded-unavailable-unresolved-custody__successor-retains-and-appends-complete-transitions"

def generationRule : String := "Generate the literal product of eight registered NMR-custody decisions."
def grammarBoundary : String := "Eight dimensions exhaust carrier/site, states, process, finite resource, exact relation, observation, adversity and extension."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([States.rejected,States.admitted]).flatMap fun states =>
  ([Process.rejected,Process.admitted]).flatMap fun process =>
  ([Resource.rejected,Resource.admitted]).flatMap fun resource =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Observation.rejected,Observation.admitted]).flatMap fun observation =>
  ([Adversity.rejected,Adversity.admitted]).flatMap fun adversity =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,states,process,resource,relation,observation,adversity,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier states process resource relation observation adversity extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstates : states ∈ [States.rejected,States.admitted] := by
      cases states <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hprocess : process ∈ [Process.rejected,Process.admitted] := by
      cases process <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresource : resource ∈ [Resource.rejected,Resource.admitted] := by
      cases resource <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hobservation : observation ∈ [Observation.rejected,Observation.admitted] := by
      cases observation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadversity : adversity ∈ [Adversity.rejected,Adversity.admitted] := by
      cases adversity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ states _ hstates
    apply CommonRefinement.memFlatMap _ _ process _ hprocess
    apply CommonRefinement.memFlatMap _ _ resource _ hresource
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ observation _ hobservation
    apply CommonRefinement.memFlatMap _ _ adversity _ hadversity
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (relation : Relation) (observation : Observation) (adversity : Adversity) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,relation,observation,adversity,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,relation,observation,adversity,extension⟩ := by
 cases relation <;> cases observation <;> cases adversity <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier states process resource relation observation adversity extension =>
  cases carrier <;> cases states <;> cases process <;> cases resource
  · exact sourceDecisionBlock0000 relation observation adversity extension
  · exact sourceDecisionBlock0001 relation observation adversity extension
  · exact sourceDecisionBlock0010 relation observation adversity extension
  · exact sourceDecisionBlock0011 relation observation adversity extension
  · exact sourceDecisionBlock0100 relation observation adversity extension
  · exact sourceDecisionBlock0101 relation observation adversity extension
  · exact sourceDecisionBlock0110 relation observation adversity extension
  · exact sourceDecisionBlock0111 relation observation adversity extension
  · exact sourceDecisionBlock1000 relation observation adversity extension
  · exact sourceDecisionBlock1001 relation observation adversity extension
  · exact sourceDecisionBlock1010 relation observation adversity extension
  · exact sourceDecisionBlock1011 relation observation adversity extension
  · exact sourceDecisionBlock1100 relation observation adversity extension
  · exact sourceDecisionBlock1101 relation observation adversity extension
  · exact sourceDecisionBlock1110 relation observation adversity extension
  · exact sourceDecisionBlock1111 relation observation adversity extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "held-molecular-carrier-and-site" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem statesCriterion (value : States) : SFT.Host.Text.equal (statesName value) "held-source-and-destination-states" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem processCriterion (value : Process) : SFT.Host.Text.equal (processName value) "held-relaxation-or-exchange-process" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resourceCriterion (value : Resource) : SFT.Host.Text.equal (resourceName value) "finite-positive-observation-interval" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "exact-positive-time-or-counted-transition-rate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationCriterion (value : Observation) : SFT.Host.Text.equal (observationName value) "held-condition-unit-and-uncertainty" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adversityCriterion (value : Adversity) : SFT.Host.Text.equal (adversityName value) "measured-bounded-unavailable-unresolved-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-retains-and-appends-complete-transitions" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, statesCriterion, processCriterion, resourceCriterion, relationCriterion, observationCriterion, adversityCriterion, extensionCriterion]
  cases c with
  | mk carrier states process resource relation observation adversity extension =>
    cases carrier <;> cases states <;> cases process <;> cases resource <;> cases relation <;> cases observation <;> cases adversity <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.states = .admitted ∧ c.process = .admitted ∧ c.resource = .admitted ∧ c.relation = .admitted ∧ c.observation = .admitted ∧ c.adversity = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier states process resource relation observation adversity extension =>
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

theorem states_rejected_rejected (c : Candidate) (h : c.states = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.states eq
    rw [h] at field
    cases field

theorem process_rejected_rejected (c : Candidate) (h : c.process = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.process eq
    rw [h] at field
    cases field

theorem resource_rejected_rejected (c : Candidate) (h : c.resource = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.resource eq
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

theorem observation_rejected_rejected (c : Candidate) (h : c.observation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.observation eq
    rw [h] at field
    cases field

theorem adversity_rejected_rejected (c : Candidate) (h : c.adversity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.adversity eq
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

end SFT.Chemistry.NMRRelaxationExchangeGrammar
