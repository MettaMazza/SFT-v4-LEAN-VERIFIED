import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ChemicalAlgorithmCorrespondenceGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Chemistry where
  | rejected | admitted

def chemistryName : Chemistry → String
  | .rejected => "different-classical-quantum-chemical-laws"
  | .admitted => "one-shared-admitted-chemical-law"

inductive Input where
  | rejected | admitted

def inputName : Input → String
  | .rejected => "different-mode-specific-inputs"
  | .admitted => "one-held-chemical-input-carrier"

inductive Classical where
  | rejected | admitted

def classicalName : Classical → String
  | .rejected => "opaque-classical-library-output"
  | .admitted => "exact-classical-transition-trace"

inductive Quantum where
  | rejected | admitted

def quantumName : Quantum → String
  | .rejected => "amplitude-only-output"
  | .admitted => "complete-reversible-branchwise-trace"

inductive Mapping where
  | rejected | admitted

def mappingName : Mapping → String
  | .rejected => "statistical-output-similarity"
  | .admitted => "exact-branch-state-projection"

inductive Observation where
  | rejected | admitted

def observationName : Observation → String
  | .rejected => "collapse-erases-record"
  | .admitted => "held-observation-and-retained-record"

inductive Resource where
  | rejected | admitted

def resourceName : Resource → String
  | .rejected => "unreported-mode-cost"
  | .admitted => "separate-time-space-branch-record-cost"

inductive Terminal where
  | rejected | admitted

def terminalName : Terminal → String
  | .rejected => "approximately-same-result"
  | .admitted => "identical-canonical-terminal-carrier"

set_option genInjectivity false in
structure Candidate where
  chemistry : Chemistry
  input : Input
  classical : Classical
  quantum : Quantum
  mapping : Mapping
  observation : Observation
  resource : Resource
  terminal : Terminal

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


def sourceFields (c : Candidate) : List String := [chemistryName c.chemistry, inputName c.input, classicalName c.classical, quantumName c.quantum, mappingName c.mapping, observationName c.observation, resourceName c.resource, terminalName c.terminal]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "chemistry=" (chemistryName c.chemistry), SFT.Host.Text.append "input=" (inputName c.input), SFT.Host.Text.append "classical=" (classicalName c.classical), SFT.Host.Text.append "quantum=" (quantumName c.quantum), SFT.Host.Text.append "mapping=" (mappingName c.mapping), SFT.Host.Text.append "observation=" (observationName c.observation), SFT.Host.Text.append "resource=" (resourceName c.resource), SFT.Host.Text.append "terminal=" (terminalName c.terminal)]
def survivorId : String := "one-shared-admitted-chemical-law__one-held-chemical-input-carrier__exact-classical-transition-trace__complete-reversible-branchwise-trace__exact-branch-state-projection__held-observation-and-retained-record__separate-time-space-branch-record-cost__identical-canonical-terminal-carrier"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (chemistryName c.chemistry) "one-shared-admitted-chemical-law" &&
  SFT.Host.Text.equal (inputName c.input) "one-held-chemical-input-carrier" &&
  SFT.Host.Text.equal (classicalName c.classical) "exact-classical-transition-trace" &&
  SFT.Host.Text.equal (quantumName c.quantum) "complete-reversible-branchwise-trace" &&
  SFT.Host.Text.equal (mappingName c.mapping) "exact-branch-state-projection" &&
  SFT.Host.Text.equal (observationName c.observation) "held-observation-and-retained-record" &&
  SFT.Host.Text.equal (resourceName c.resource) "separate-time-space-branch-record-cost" &&
  SFT.Host.Text.equal (terminalName c.terminal) "identical-canonical-terminal-carrier"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (chemistryName c.chemistry) "one-shared-admitted-chemical-law") then "different-classical-quantum-chemical-laws closes a distinction required by chemistry." else
  if !(SFT.Host.Text.equal (inputName c.input) "one-held-chemical-input-carrier") then "different-mode-specific-inputs closes a distinction required by input." else
  if !(SFT.Host.Text.equal (classicalName c.classical) "exact-classical-transition-trace") then "opaque-classical-library-output closes a distinction required by classical." else
  if !(SFT.Host.Text.equal (quantumName c.quantum) "complete-reversible-branchwise-trace") then "amplitude-only-output closes a distinction required by quantum." else
  if !(SFT.Host.Text.equal (mappingName c.mapping) "exact-branch-state-projection") then "statistical-output-similarity closes a distinction required by mapping." else
  if !(SFT.Host.Text.equal (observationName c.observation) "held-observation-and-retained-record") then "collapse-erases-record closes a distinction required by observation." else
  if !(SFT.Host.Text.equal (resourceName c.resource) "separate-time-space-branch-record-cost") then "unreported-mode-cost closes a distinction required by resource." else
  if !(SFT.Host.Text.equal (terminalName c.terminal) "identical-canonical-terminal-carrier") then "approximately-same-result closes a distinction required by terminal." else
  "one-shared-admitted-chemical-law__one-held-chemical-input-carrier__exact-classical-transition-trace__complete-reversible-branchwise-trace__exact-branch-state-projection__held-observation-and-retained-record__separate-time-space-branch-record-cost__identical-canonical-terminal-carrier"

def generationRule : String := "Generate the literal product of the eight frozen COMP-014 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-014 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Chemistry.rejected,Chemistry.admitted]).flatMap fun chemistry =>
  ([Input.rejected,Input.admitted]).flatMap fun input =>
  ([Classical.rejected,Classical.admitted]).flatMap fun classical =>
  ([Quantum.rejected,Quantum.admitted]).flatMap fun quantum =>
  ([Mapping.rejected,Mapping.admitted]).flatMap fun mapping =>
  ([Observation.rejected,Observation.admitted]).flatMap fun observation =>
  ([Resource.rejected,Resource.admitted]).flatMap fun resource =>
  ([Terminal.rejected,Terminal.admitted]).map fun terminal =>
  ⟨chemistry,input,classical,quantum,mapping,observation,resource,terminal⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk chemistry input classical quantum mapping observation resource terminal =>
    have hchemistry : chemistry ∈ [Chemistry.rejected,Chemistry.admitted] := by
      cases chemistry <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hinput : input ∈ [Input.rejected,Input.admitted] := by
      cases input <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hclassical : classical ∈ [Classical.rejected,Classical.admitted] := by
      cases classical <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hquantum : quantum ∈ [Quantum.rejected,Quantum.admitted] := by
      cases quantum <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmapping : mapping ∈ [Mapping.rejected,Mapping.admitted] := by
      cases mapping <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hobservation : observation ∈ [Observation.rejected,Observation.admitted] := by
      cases observation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresource : resource ∈ [Resource.rejected,Resource.admitted] := by
      cases resource <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hterminal : terminal ∈ [Terminal.rejected,Terminal.admitted] := by
      cases terminal <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ chemistry _ hchemistry
    apply CommonRefinement.memFlatMap _ _ input _ hinput
    apply CommonRefinement.memFlatMap _ _ classical _ hclassical
    apply CommonRefinement.memFlatMap _ _ quantum _ hquantum
    apply CommonRefinement.memFlatMap _ _ mapping _ hmapping
    apply CommonRefinement.memFlatMap _ _ observation _ hobservation
    apply CommonRefinement.memFlatMap _ _ resource _ hresource
    exact Count.TraceDerivation.memMap _ terminal _ hterminal

theorem sourceDecisionBlock0000 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock0001 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock0010 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock0011 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock0100 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock0101 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock0110 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock0111 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock1000 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock1001 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock1010 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock1011 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock1100 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock1101 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock1110 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionBlock1111 (mapping : Mapping) (observation : Observation) (resource : Resource) (terminal : Terminal) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,mapping,observation,resource,terminal⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,mapping,observation,resource,terminal⟩ := by
 cases mapping <;> cases observation <;> cases resource <;> cases terminal <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk chemistry input classical quantum mapping observation resource terminal =>
  cases chemistry <;> cases input <;> cases classical <;> cases quantum
  · exact sourceDecisionBlock0000 mapping observation resource terminal
  · exact sourceDecisionBlock0001 mapping observation resource terminal
  · exact sourceDecisionBlock0010 mapping observation resource terminal
  · exact sourceDecisionBlock0011 mapping observation resource terminal
  · exact sourceDecisionBlock0100 mapping observation resource terminal
  · exact sourceDecisionBlock0101 mapping observation resource terminal
  · exact sourceDecisionBlock0110 mapping observation resource terminal
  · exact sourceDecisionBlock0111 mapping observation resource terminal
  · exact sourceDecisionBlock1000 mapping observation resource terminal
  · exact sourceDecisionBlock1001 mapping observation resource terminal
  · exact sourceDecisionBlock1010 mapping observation resource terminal
  · exact sourceDecisionBlock1011 mapping observation resource terminal
  · exact sourceDecisionBlock1100 mapping observation resource terminal
  · exact sourceDecisionBlock1101 mapping observation resource terminal
  · exact sourceDecisionBlock1110 mapping observation resource terminal
  · exact sourceDecisionBlock1111 mapping observation resource terminal

theorem chemistryCriterion (value : Chemistry) : SFT.Host.Text.equal (chemistryName value) "one-shared-admitted-chemical-law" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem inputCriterion (value : Input) : SFT.Host.Text.equal (inputName value) "one-held-chemical-input-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem classicalCriterion (value : Classical) : SFT.Host.Text.equal (classicalName value) "exact-classical-transition-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem quantumCriterion (value : Quantum) : SFT.Host.Text.equal (quantumName value) "complete-reversible-branchwise-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem mappingCriterion (value : Mapping) : SFT.Host.Text.equal (mappingName value) "exact-branch-state-projection" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationCriterion (value : Observation) : SFT.Host.Text.equal (observationName value) "held-observation-and-retained-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resourceCriterion (value : Resource) : SFT.Host.Text.equal (resourceName value) "separate-time-space-branch-record-cost" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem terminalCriterion (value : Terminal) : SFT.Host.Text.equal (terminalName value) "identical-canonical-terminal-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [chemistryCriterion, inputCriterion, classicalCriterion, quantumCriterion, mappingCriterion, observationCriterion, resourceCriterion, terminalCriterion]
  cases c with
  | mk chemistry input classical quantum mapping observation resource terminal =>
    cases chemistry <;> cases input <;> cases classical <;> cases quantum <;> cases mapping <;> cases observation <;> cases resource <;> cases terminal
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.chemistry = .admitted ∧ c.input = .admitted ∧ c.classical = .admitted ∧ c.quantum = .admitted ∧ c.mapping = .admitted ∧ c.observation = .admitted ∧ c.resource = .admitted ∧ c.terminal = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk chemistry input classical quantum mapping observation resource terminal =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem chemistry_rejected_rejected (c : Candidate) (h : c.chemistry = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.chemistry eq
    rw [h] at field
    cases field

theorem input_rejected_rejected (c : Candidate) (h : c.input = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.input eq
    rw [h] at field
    cases field

theorem classical_rejected_rejected (c : Candidate) (h : c.classical = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.classical eq
    rw [h] at field
    cases field

theorem quantum_rejected_rejected (c : Candidate) (h : c.quantum = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.quantum eq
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

theorem observation_rejected_rejected (c : Candidate) (h : c.observation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.observation eq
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

theorem terminal_rejected_rejected (c : Candidate) (h : c.terminal = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.terminal eq
    rw [h] at field
    cases field

end SFT.Chemistry.ChemicalAlgorithmCorrespondenceGrammar
