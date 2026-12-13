import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.RetrosynthesisGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
set_option maxHeartbeats 20000000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Target where
  | rejected | admitted

def targetName : Target → String
  | .rejected => "selected-target-fragment"
  | .admitted => "complete-held-target-carrier"

inductive Cuts where
  | rejected | admitted

def cutsName : Cuts → String
  | .rejected => "chosen-disconnection-only"
  | .admitted => "every-positive-binary-split-generated"

inductive Recursion where
  | rejected | admitted

def recursionName : Recursion → String
  | .rejected => "one-step-retrosynthetic-story"
  | .admitted => "recursive-decomposition-to-One-leaves"

inductive Graph where
  | rejected | admitted

def graphName : Graph → String
  | .rejected => "cyclic-or-duplicate-search"
  | .admitted => "finite-acyclic-unique-tree-census"

inductive Forward where
  | rejected | admitted

def forwardName : Forward → String
  | .rejected => "unverified-plausible-route"
  | .admitted => "every-edge-has-exact-forward-inverse"

inductive Paths where
  | rejected | admitted

def pathsName : Paths → String
  | .rejected => "successful-route-only"
  | .admitted => "all-generated-paths-forward-reconstruct-target"

inductive Observation where
  | rejected | admitted

def observationName : Observation → String
  | .rejected => "external-mechanism-selects-tree"
  | .admitted => "value-free-graph-sealed-before-comparison"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "fixed-depth-exception"
  | .admitted => "fresh-occurrence-successor-generates-all-new-splits"

set_option genInjectivity false in
structure Candidate where
  target : Target
  cuts : Cuts
  recursion : Recursion
  graph : Graph
  forward : Forward
  paths : Paths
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


def sourceFields (c : Candidate) : List String := [targetName c.target, cutsName c.cuts, recursionName c.recursion, graphName c.graph, forwardName c.forward, pathsName c.paths, observationName c.observation, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "target=" (targetName c.target), SFT.Host.Text.append "cuts=" (cutsName c.cuts), SFT.Host.Text.append "recursion=" (recursionName c.recursion), SFT.Host.Text.append "graph=" (graphName c.graph), SFT.Host.Text.append "forward=" (forwardName c.forward), SFT.Host.Text.append "paths=" (pathsName c.paths), SFT.Host.Text.append "observation=" (observationName c.observation), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-held-target-carrier__every-positive-binary-split-generated__recursive-decomposition-to-One-leaves__finite-acyclic-unique-tree-census__every-edge-has-exact-forward-inverse__all-generated-paths-forward-reconstruct-target__value-free-graph-sealed-before-comparison__fresh-occurrence-successor-generates-all-new-splits"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (targetName c.target) "complete-held-target-carrier" &&
  SFT.Host.Text.equal (cutsName c.cuts) "every-positive-binary-split-generated" &&
  SFT.Host.Text.equal (recursionName c.recursion) "recursive-decomposition-to-One-leaves" &&
  SFT.Host.Text.equal (graphName c.graph) "finite-acyclic-unique-tree-census" &&
  SFT.Host.Text.equal (forwardName c.forward) "every-edge-has-exact-forward-inverse" &&
  SFT.Host.Text.equal (pathsName c.paths) "all-generated-paths-forward-reconstruct-target" &&
  SFT.Host.Text.equal (observationName c.observation) "value-free-graph-sealed-before-comparison" &&
  SFT.Host.Text.equal (extensionName c.extension) "fresh-occurrence-successor-generates-all-new-splits"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (targetName c.target) "complete-held-target-carrier") then "A fragment cannot certify the synthesis target." else
  if !(SFT.Host.Text.equal (cutsName c.cuts) "every-positive-binary-split-generated") then "One favored disconnection is not exhaustive." else
  if !(SFT.Host.Text.equal (recursionName c.recursion) "recursive-decomposition-to-One-leaves") then "One step does not close the graph." else
  if !(SFT.Host.Text.equal (graphName c.graph) "finite-acyclic-unique-tree-census") then "Cycles or duplicates corrupt the finite census." else
  if !(SFT.Host.Text.equal (forwardName c.forward) "every-edge-has-exact-forward-inverse") then "Plausibility is not reconstruction." else
  if !(SFT.Host.Text.equal (pathsName c.paths) "all-generated-paths-forward-reconstruct-target") then "Keeping one successful route hides alternatives." else
  if !(SFT.Host.Text.equal (observationName c.observation) "value-free-graph-sealed-before-comparison") then "External examples cannot select the graph." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "fresh-occurrence-successor-generates-all-new-splits") then "A fixed lookup is not a general law." else
  "complete-held-target-carrier__every-positive-binary-split-generated__recursive-decomposition-to-One-leaves__finite-acyclic-unique-tree-census__every-edge-has-exact-forward-inverse__all-generated-paths-forward-reconstruct-target__value-free-graph-sealed-before-comparison__fresh-occurrence-successor-generates-all-new-splits"

def generationRule : String := "Generate the literal product of eight registered binary decomposition decisions."
def grammarBoundary : String := "Eight dimensions exhaust target, cuts, recursion, graph, forward inverse, paths, observation and extension."

def candidates : List Candidate :=
  ([Target.rejected,Target.admitted]).flatMap fun target =>
  ([Cuts.rejected,Cuts.admitted]).flatMap fun cuts =>
  ([Recursion.rejected,Recursion.admitted]).flatMap fun recursion =>
  ([Graph.rejected,Graph.admitted]).flatMap fun graph =>
  ([Forward.rejected,Forward.admitted]).flatMap fun forward =>
  ([Paths.rejected,Paths.admitted]).flatMap fun paths =>
  ([Observation.rejected,Observation.admitted]).flatMap fun observation =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨target,cuts,recursion,graph,forward,paths,observation,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk target cuts recursion graph forward paths observation extension =>
    have htarget : target ∈ [Target.rejected,Target.admitted] := by
      cases target <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcuts : cuts ∈ [Cuts.rejected,Cuts.admitted] := by
      cases cuts <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecursion : recursion ∈ [Recursion.rejected,Recursion.admitted] := by
      cases recursion <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hgraph : graph ∈ [Graph.rejected,Graph.admitted] := by
      cases graph <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hforward : forward ∈ [Forward.rejected,Forward.admitted] := by
      cases forward <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpaths : paths ∈ [Paths.rejected,Paths.admitted] := by
      cases paths <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hobservation : observation ∈ [Observation.rejected,Observation.admitted] := by
      cases observation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ target _ htarget
    apply CommonRefinement.memFlatMap _ _ cuts _ hcuts
    apply CommonRefinement.memFlatMap _ _ recursion _ hrecursion
    apply CommonRefinement.memFlatMap _ _ graph _ hgraph
    apply CommonRefinement.memFlatMap _ _ forward _ hforward
    apply CommonRefinement.memFlatMap _ _ paths _ hpaths
    apply CommonRefinement.memFlatMap _ _ observation _ hobservation
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,forward,paths,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,forward,paths,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,forward,paths,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,forward,paths,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,forward,paths,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,forward,paths,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,forward,paths,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,forward,paths,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,forward,paths,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,forward,paths,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,forward,paths,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,forward,paths,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,forward,paths,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,forward,paths,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,forward,paths,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (forward : Forward) (paths : Paths) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,forward,paths,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,forward,paths,observation,extension⟩ := by
 cases forward <;> cases paths <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk target cuts recursion graph forward paths observation extension =>
  cases target <;> cases cuts <;> cases recursion <;> cases graph
  · exact sourceDecisionBlock0000 forward paths observation extension
  · exact sourceDecisionBlock0001 forward paths observation extension
  · exact sourceDecisionBlock0010 forward paths observation extension
  · exact sourceDecisionBlock0011 forward paths observation extension
  · exact sourceDecisionBlock0100 forward paths observation extension
  · exact sourceDecisionBlock0101 forward paths observation extension
  · exact sourceDecisionBlock0110 forward paths observation extension
  · exact sourceDecisionBlock0111 forward paths observation extension
  · exact sourceDecisionBlock1000 forward paths observation extension
  · exact sourceDecisionBlock1001 forward paths observation extension
  · exact sourceDecisionBlock1010 forward paths observation extension
  · exact sourceDecisionBlock1011 forward paths observation extension
  · exact sourceDecisionBlock1100 forward paths observation extension
  · exact sourceDecisionBlock1101 forward paths observation extension
  · exact sourceDecisionBlock1110 forward paths observation extension
  · exact sourceDecisionBlock1111 forward paths observation extension

theorem targetCriterion (value : Target) : SFT.Host.Text.equal (targetName value) "complete-held-target-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem cutsCriterion (value : Cuts) : SFT.Host.Text.equal (cutsName value) "every-positive-binary-split-generated" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recursionCriterion (value : Recursion) : SFT.Host.Text.equal (recursionName value) "recursive-decomposition-to-One-leaves" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem graphCriterion (value : Graph) : SFT.Host.Text.equal (graphName value) "finite-acyclic-unique-tree-census" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem forwardCriterion (value : Forward) : SFT.Host.Text.equal (forwardName value) "every-edge-has-exact-forward-inverse" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pathsCriterion (value : Paths) : SFT.Host.Text.equal (pathsName value) "all-generated-paths-forward-reconstruct-target" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationCriterion (value : Observation) : SFT.Host.Text.equal (observationName value) "value-free-graph-sealed-before-comparison" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "fresh-occurrence-successor-generates-all-new-splits" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [targetCriterion, cutsCriterion, recursionCriterion, graphCriterion, forwardCriterion, pathsCriterion, observationCriterion, extensionCriterion]
  cases c with
  | mk target cuts recursion graph forward paths observation extension =>
    cases target <;> cases cuts <;> cases recursion <;> cases graph <;> cases forward <;> cases paths <;> cases observation <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.target = .admitted ∧ c.cuts = .admitted ∧ c.recursion = .admitted ∧ c.graph = .admitted ∧ c.forward = .admitted ∧ c.paths = .admitted ∧ c.observation = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk target cuts recursion graph forward paths observation extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem carrier_rejected_rejected (c : Candidate) (h : c.target = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.target eq
    rw [h] at field
    cases field

theorem cycle_rejected_rejected (c : Candidate) (h : c.cuts = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.cuts eq
    rw [h] at field
    cases field

theorem supports_rejected_rejected (c : Candidate) (h : c.recursion = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.recursion eq
    rw [h] at field
    cases field

theorem transition_rejected_rejected (c : Candidate) (h : c.graph = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.graph eq
    rw [h] at field
    cases field

theorem phase_rejected_rejected (c : Candidate) (h : c.forward = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.forward eq
    rw [h] at field
    cases field

theorem stereochemistry_rejected_rejected (c : Candidate) (h : c.paths = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.paths eq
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

end SFT.Chemistry.RetrosynthesisGrammar
