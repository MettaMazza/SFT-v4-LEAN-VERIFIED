import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerArchitectureGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "architecture-name-only"
  | .admitted => "complete-finite-polymer-incidence-graph"

inductive Vertices where
  | rejected | admitted

def verticesName : Vertices → String
  | .rejected => "unlabelled-node-total"
  | .admitted => "held-repeat-and-junction-identities"

inductive Edges where
  | rejected | admitted

def edgesName : Edges → String
  | .rejected => "connectivity-summary"
  | .admitted => "complete-covalent-incidence-support"

inductive Degree where
  | rejected | admitted

def degreeName : Degree → String
  | .rejected => "branch-count-only"
  | .admitted => "degree-of-every-held-vertex"

inductive Components where
  | rejected | admitted

def componentsName : Components → String
  | .rejected => "disconnected-pieces-conflated"
  | .admitted => "complete-connected-component-census"

inductive Cycles where
  | rejected | admitted

def cyclesName : Cycles → String
  | .rejected => "tree-assumed"
  | .admitted => "cycle-rank-retained"

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "drawing-layout-identity"
  | .admitted => "exact-labelled-graph-isomorphism-class"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "architecture-label-only"
  | .admitted => "vertices-edges-degrees-components-cycles-and-map-trace"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  vertices : Vertices
  edges : Edges
  degree : Degree
  components : Components
  cycles : Cycles
  identity : Identity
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, verticesName c.vertices, edgesName c.edges, degreeName c.degree, componentsName c.components, cyclesName c.cycles, identityName c.identity, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "vertices=" (verticesName c.vertices), SFT.Host.Text.append "edges=" (edgesName c.edges), SFT.Host.Text.append "degree=" (degreeName c.degree), SFT.Host.Text.append "components=" (componentsName c.components), SFT.Host.Text.append "cycles=" (cyclesName c.cycles), SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-finite-polymer-incidence-graph__held-repeat-and-junction-identities__complete-covalent-incidence-support__degree-of-every-held-vertex__complete-connected-component-census__cycle-rank-retained__exact-labelled-graph-isomorphism-class__vertices-edges-degrees-components-cycles-and-map-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-finite-polymer-incidence-graph" &&
  SFT.Host.Text.equal (verticesName c.vertices) "held-repeat-and-junction-identities" &&
  SFT.Host.Text.equal (edgesName c.edges) "complete-covalent-incidence-support" &&
  SFT.Host.Text.equal (degreeName c.degree) "degree-of-every-held-vertex" &&
  SFT.Host.Text.equal (componentsName c.components) "complete-connected-component-census" &&
  SFT.Host.Text.equal (cyclesName c.cycles) "cycle-rank-retained" &&
  SFT.Host.Text.equal (identityName c.identity) "exact-labelled-graph-isomorphism-class" &&
  SFT.Host.Text.equal (certificateName c.certificate) "vertices-edges-degrees-components-cycles-and-map-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-finite-polymer-incidence-graph") then "architecture-name-only closes a distinction required by carrier." else
  if !(SFT.Host.Text.equal (verticesName c.vertices) "held-repeat-and-junction-identities") then "unlabelled-node-total closes a distinction required by vertices." else
  if !(SFT.Host.Text.equal (edgesName c.edges) "complete-covalent-incidence-support") then "connectivity-summary closes a distinction required by edges." else
  if !(SFT.Host.Text.equal (degreeName c.degree) "degree-of-every-held-vertex") then "branch-count-only closes a distinction required by degree." else
  if !(SFT.Host.Text.equal (componentsName c.components) "complete-connected-component-census") then "disconnected-pieces-conflated closes a distinction required by components." else
  if !(SFT.Host.Text.equal (cyclesName c.cycles) "cycle-rank-retained") then "tree-assumed closes a distinction required by cycles." else
  if !(SFT.Host.Text.equal (identityName c.identity) "exact-labelled-graph-isomorphism-class") then "drawing-layout-identity closes a distinction required by identity." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "vertices-edges-degrees-components-cycles-and-map-trace") then "architecture-label-only closes a distinction required by certificate." else
  "complete-finite-polymer-incidence-graph__held-repeat-and-junction-identities__complete-covalent-incidence-support__degree-of-every-held-vertex__complete-connected-component-census__cycle-rank-retained__exact-labelled-graph-isomorphism-class__vertices-edges-degrees-components-cycles-and-map-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-008 decisions."
def grammarBoundary : String := "The eight POLY-008 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Vertices.rejected,Vertices.admitted]).flatMap fun vertices =>
  ([Edges.rejected,Edges.admitted]).flatMap fun edges =>
  ([Degree.rejected,Degree.admitted]).flatMap fun degree =>
  ([Components.rejected,Components.admitted]).flatMap fun components =>
  ([Cycles.rejected,Cycles.admitted]).flatMap fun cycles =>
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨carrier,vertices,edges,degree,components,cycles,identity,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier vertices edges degree components cycles identity certificate =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hvertices : vertices ∈ [Vertices.rejected,Vertices.admitted] := by
      cases vertices <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hedges : edges ∈ [Edges.rejected,Edges.admitted] := by
      cases edges <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdegree : degree ∈ [Degree.rejected,Degree.admitted] := by
      cases degree <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomponents : components ∈ [Components.rejected,Components.admitted] := by
      cases components <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcycles : cycles ∈ [Cycles.rejected,Cycles.admitted] := by
      cases cycles <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ vertices _ hvertices
    apply CommonRefinement.memFlatMap _ _ edges _ hedges
    apply CommonRefinement.memFlatMap _ _ degree _ hdegree
    apply CommonRefinement.memFlatMap _ _ components _ hcomponents
    apply CommonRefinement.memFlatMap _ _ cycles _ hcycles
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (components : Components) (cycles : Cycles) (identity : Identity) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,components,cycles,identity,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,components,cycles,identity,certificate⟩ := by
 cases components <;> cases cycles <;> cases identity <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier vertices edges degree components cycles identity certificate =>
  cases carrier <;> cases vertices <;> cases edges <;> cases degree
  · exact sourceDecisionBlock0000 components cycles identity certificate
  · exact sourceDecisionBlock0001 components cycles identity certificate
  · exact sourceDecisionBlock0010 components cycles identity certificate
  · exact sourceDecisionBlock0011 components cycles identity certificate
  · exact sourceDecisionBlock0100 components cycles identity certificate
  · exact sourceDecisionBlock0101 components cycles identity certificate
  · exact sourceDecisionBlock0110 components cycles identity certificate
  · exact sourceDecisionBlock0111 components cycles identity certificate
  · exact sourceDecisionBlock1000 components cycles identity certificate
  · exact sourceDecisionBlock1001 components cycles identity certificate
  · exact sourceDecisionBlock1010 components cycles identity certificate
  · exact sourceDecisionBlock1011 components cycles identity certificate
  · exact sourceDecisionBlock1100 components cycles identity certificate
  · exact sourceDecisionBlock1101 components cycles identity certificate
  · exact sourceDecisionBlock1110 components cycles identity certificate
  · exact sourceDecisionBlock1111 components cycles identity certificate

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-finite-polymer-incidence-graph" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem verticesCriterion (value : Vertices) : SFT.Host.Text.equal (verticesName value) "held-repeat-and-junction-identities" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem edgesCriterion (value : Edges) : SFT.Host.Text.equal (edgesName value) "complete-covalent-incidence-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem degreeCriterion (value : Degree) : SFT.Host.Text.equal (degreeName value) "degree-of-every-held-vertex" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem componentsCriterion (value : Components) : SFT.Host.Text.equal (componentsName value) "complete-connected-component-census" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem cyclesCriterion (value : Cycles) : SFT.Host.Text.equal (cyclesName value) "cycle-rank-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "exact-labelled-graph-isomorphism-class" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "vertices-edges-degrees-components-cycles-and-map-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, verticesCriterion, edgesCriterion, degreeCriterion, componentsCriterion, cyclesCriterion, identityCriterion, certificateCriterion]
  cases c with
  | mk carrier vertices edges degree components cycles identity certificate =>
    cases carrier <;> cases vertices <;> cases edges <;> cases degree <;> cases components <;> cases cycles <;> cases identity <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.vertices = .admitted ∧ c.edges = .admitted ∧ c.degree = .admitted ∧ c.components = .admitted ∧ c.cycles = .admitted ∧ c.identity = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier vertices edges degree components cycles identity certificate =>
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

theorem vertices_rejected_rejected (c : Candidate) (h : c.vertices = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.vertices eq
    rw [h] at field
    cases field

theorem edges_rejected_rejected (c : Candidate) (h : c.edges = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.edges eq
    rw [h] at field
    cases field

theorem degree_rejected_rejected (c : Candidate) (h : c.degree = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.degree eq
    rw [h] at field
    cases field

theorem components_rejected_rejected (c : Candidate) (h : c.components = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.components eq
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

theorem identity_rejected_rejected (c : Candidate) (h : c.identity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.identity eq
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

end SFT.Chemistry.PolymerArchitectureGrammar
