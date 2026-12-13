import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.MechanismSearchGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive States where
  | rejected | admitted

def statesName : States → String
  | .rejected => "unidentified-intermediate-nodes"
  | .admitted => "held-complete-chemical-states"

inductive Transitions where
  | rejected | admitted

def transitionsName : Transitions → String
  | .rejected => "learned-or-named-template-edge"
  | .admitted => "admitted-chemical-transition-edge"

inductive Search where
  | rejected | admitted

def searchName : Search → String
  | .rejected => "first-successful-path"
  | .admitted => "complete-simple-path-enumeration"

inductive Carriers where
  | rejected | admitted

def carriersName : Carriers → String
  | .rejected => "net-reaction-only"
  | .admitted => "stepwise-carrier-custody"

inductive Branching where
  | rejected | admitted

def branchingName : Branching → String
  | .rejected => "major-route-only"
  | .admitted => "all-parallel-route-support"

inductive Cycles where
  | rejected | admitted

def cyclesName : Cycles → String
  | .rejected => "silent-loop-truncation"
  | .admitted => "declared-cycle-and-resource-boundary"

inductive Acceptance where
  | rejected | admitted

def acceptanceName : Acceptance → String
  | .rejected => "score-selected-mechanism"
  | .admitted => "proof-kernel-stepwise-acceptance"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "terminal-product-only"
  | .admitted => "premise-alternative-step-and-terminal-trace"

set_option genInjectivity false in
structure Candidate where
  states : States
  transitions : Transitions
  search : Search
  carriers : Carriers
  branching : Branching
  cycles : Cycles
  acceptance : Acceptance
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


def sourceFields (c : Candidate) : List String := [statesName c.states, transitionsName c.transitions, searchName c.search, carriersName c.carriers, branchingName c.branching, cyclesName c.cycles, acceptanceName c.acceptance, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "states=" (statesName c.states), SFT.Host.Text.append "transitions=" (transitionsName c.transitions), SFT.Host.Text.append "search=" (searchName c.search), SFT.Host.Text.append "carriers=" (carriersName c.carriers), SFT.Host.Text.append "branching=" (branchingName c.branching), SFT.Host.Text.append "cycles=" (cyclesName c.cycles), SFT.Host.Text.append "acceptance=" (acceptanceName c.acceptance), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "held-complete-chemical-states__admitted-chemical-transition-edge__complete-simple-path-enumeration__stepwise-carrier-custody__all-parallel-route-support__declared-cycle-and-resource-boundary__proof-kernel-stepwise-acceptance__premise-alternative-step-and-terminal-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (statesName c.states) "held-complete-chemical-states" &&
  SFT.Host.Text.equal (transitionsName c.transitions) "admitted-chemical-transition-edge" &&
  SFT.Host.Text.equal (searchName c.search) "complete-simple-path-enumeration" &&
  SFT.Host.Text.equal (carriersName c.carriers) "stepwise-carrier-custody" &&
  SFT.Host.Text.equal (branchingName c.branching) "all-parallel-route-support" &&
  SFT.Host.Text.equal (cyclesName c.cycles) "declared-cycle-and-resource-boundary" &&
  SFT.Host.Text.equal (acceptanceName c.acceptance) "proof-kernel-stepwise-acceptance" &&
  SFT.Host.Text.equal (certificateName c.certificate) "premise-alternative-step-and-terminal-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (statesName c.states) "held-complete-chemical-states") then "unidentified-intermediate-nodes closes a distinction required by states." else
  if !(SFT.Host.Text.equal (transitionsName c.transitions) "admitted-chemical-transition-edge") then "learned-or-named-template-edge closes a distinction required by transitions." else
  if !(SFT.Host.Text.equal (searchName c.search) "complete-simple-path-enumeration") then "first-successful-path closes a distinction required by search." else
  if !(SFT.Host.Text.equal (carriersName c.carriers) "stepwise-carrier-custody") then "net-reaction-only closes a distinction required by carriers." else
  if !(SFT.Host.Text.equal (branchingName c.branching) "all-parallel-route-support") then "major-route-only closes a distinction required by branching." else
  if !(SFT.Host.Text.equal (cyclesName c.cycles) "declared-cycle-and-resource-boundary") then "silent-loop-truncation closes a distinction required by cycles." else
  if !(SFT.Host.Text.equal (acceptanceName c.acceptance) "proof-kernel-stepwise-acceptance") then "score-selected-mechanism closes a distinction required by acceptance." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "premise-alternative-step-and-terminal-trace") then "terminal-product-only closes a distinction required by certificate." else
  "held-complete-chemical-states__admitted-chemical-transition-edge__complete-simple-path-enumeration__stepwise-carrier-custody__all-parallel-route-support__declared-cycle-and-resource-boundary__proof-kernel-stepwise-acceptance__premise-alternative-step-and-terminal-trace"

def generationRule : String := "Generate the literal product of the eight frozen COMP-009 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-009 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([States.rejected,States.admitted]).flatMap fun states =>
  ([Transitions.rejected,Transitions.admitted]).flatMap fun transitions =>
  ([Search.rejected,Search.admitted]).flatMap fun search =>
  ([Carriers.rejected,Carriers.admitted]).flatMap fun carriers =>
  ([Branching.rejected,Branching.admitted]).flatMap fun branching =>
  ([Cycles.rejected,Cycles.admitted]).flatMap fun cycles =>
  ([Acceptance.rejected,Acceptance.admitted]).flatMap fun acceptance =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨states,transitions,search,carriers,branching,cycles,acceptance,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk states transitions search carriers branching cycles acceptance certificate =>
    have hstates : states ∈ [States.rejected,States.admitted] := by
      cases states <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htransitions : transitions ∈ [Transitions.rejected,Transitions.admitted] := by
      cases transitions <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsearch : search ∈ [Search.rejected,Search.admitted] := by
      cases search <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcarriers : carriers ∈ [Carriers.rejected,Carriers.admitted] := by
      cases carriers <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hbranching : branching ∈ [Branching.rejected,Branching.admitted] := by
      cases branching <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcycles : cycles ∈ [Cycles.rejected,Cycles.admitted] := by
      cases cycles <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hacceptance : acceptance ∈ [Acceptance.rejected,Acceptance.admitted] := by
      cases acceptance <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ states _ hstates
    apply CommonRefinement.memFlatMap _ _ transitions _ htransitions
    apply CommonRefinement.memFlatMap _ _ search _ hsearch
    apply CommonRefinement.memFlatMap _ _ carriers _ hcarriers
    apply CommonRefinement.memFlatMap _ _ branching _ hbranching
    apply CommonRefinement.memFlatMap _ _ cycles _ hcycles
    apply CommonRefinement.memFlatMap _ _ acceptance _ hacceptance
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (branching : Branching) (cycles : Cycles) (acceptance : Acceptance) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,branching,cycles,acceptance,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,branching,cycles,acceptance,certificate⟩ := by
 cases branching <;> cases cycles <;> cases acceptance <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk states transitions search carriers branching cycles acceptance certificate =>
  cases states <;> cases transitions <;> cases search <;> cases carriers
  · exact sourceDecisionBlock0000 branching cycles acceptance certificate
  · exact sourceDecisionBlock0001 branching cycles acceptance certificate
  · exact sourceDecisionBlock0010 branching cycles acceptance certificate
  · exact sourceDecisionBlock0011 branching cycles acceptance certificate
  · exact sourceDecisionBlock0100 branching cycles acceptance certificate
  · exact sourceDecisionBlock0101 branching cycles acceptance certificate
  · exact sourceDecisionBlock0110 branching cycles acceptance certificate
  · exact sourceDecisionBlock0111 branching cycles acceptance certificate
  · exact sourceDecisionBlock1000 branching cycles acceptance certificate
  · exact sourceDecisionBlock1001 branching cycles acceptance certificate
  · exact sourceDecisionBlock1010 branching cycles acceptance certificate
  · exact sourceDecisionBlock1011 branching cycles acceptance certificate
  · exact sourceDecisionBlock1100 branching cycles acceptance certificate
  · exact sourceDecisionBlock1101 branching cycles acceptance certificate
  · exact sourceDecisionBlock1110 branching cycles acceptance certificate
  · exact sourceDecisionBlock1111 branching cycles acceptance certificate

theorem statesCriterion (value : States) : SFT.Host.Text.equal (statesName value) "held-complete-chemical-states" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem transitionsCriterion (value : Transitions) : SFT.Host.Text.equal (transitionsName value) "admitted-chemical-transition-edge" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem searchCriterion (value : Search) : SFT.Host.Text.equal (searchName value) "complete-simple-path-enumeration" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem carriersCriterion (value : Carriers) : SFT.Host.Text.equal (carriersName value) "stepwise-carrier-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem branchingCriterion (value : Branching) : SFT.Host.Text.equal (branchingName value) "all-parallel-route-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem cyclesCriterion (value : Cycles) : SFT.Host.Text.equal (cyclesName value) "declared-cycle-and-resource-boundary" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem acceptanceCriterion (value : Acceptance) : SFT.Host.Text.equal (acceptanceName value) "proof-kernel-stepwise-acceptance" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "premise-alternative-step-and-terminal-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [statesCriterion, transitionsCriterion, searchCriterion, carriersCriterion, branchingCriterion, cyclesCriterion, acceptanceCriterion, certificateCriterion]
  cases c with
  | mk states transitions search carriers branching cycles acceptance certificate =>
    cases states <;> cases transitions <;> cases search <;> cases carriers <;> cases branching <;> cases cycles <;> cases acceptance <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.states = .admitted ∧ c.transitions = .admitted ∧ c.search = .admitted ∧ c.carriers = .admitted ∧ c.branching = .admitted ∧ c.cycles = .admitted ∧ c.acceptance = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk states transitions search carriers branching cycles acceptance certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem states_rejected_rejected (c : Candidate) (h : c.states = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.states eq
    rw [h] at field
    cases field

theorem transitions_rejected_rejected (c : Candidate) (h : c.transitions = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.transitions eq
    rw [h] at field
    cases field

theorem search_rejected_rejected (c : Candidate) (h : c.search = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.search eq
    rw [h] at field
    cases field

theorem carriers_rejected_rejected (c : Candidate) (h : c.carriers = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.carriers eq
    rw [h] at field
    cases field

theorem branching_rejected_rejected (c : Candidate) (h : c.branching = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.branching eq
    rw [h] at field
    cases field

theorem cycles_rejected_rejected (c : Candidate) (h : c.cycles = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.cycles eq
    rw [h] at field
    cases field

theorem acceptance_rejected_rejected (c : Candidate) (h : c.acceptance = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.acceptance eq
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

end SFT.Chemistry.MechanismSearchGrammar
