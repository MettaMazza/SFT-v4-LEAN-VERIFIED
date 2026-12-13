import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ConstitutionalIsomerGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Composition where
  | rejected | admitted

def compositionName : Composition → String
  | .rejected => "unheld-formula-total"
  | .admitted => "held-element-multiplicity-support"

inductive Edges where
  | rejected | admitted

def edgesName : Edges → String
  | .rejected => "catalogued-bond-patterns"
  | .admitted => "complete-generated-incidence-support"

inductive Connectedness where
  | rejected | admitted

def connectednessName : Connectedness → String
  | .rejected => "disconnected-fragment-admission"
  | .admitted => "one-connected-molecular-carrier"

inductive Valence where
  | rejected | admitted

def valenceName : Valence → String
  | .rejected => "unbounded-edge-placement"
  | .admitted => "admitted-element-capacity-bound"

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "drawing-name-identity"
  | .admitted => "canonical-graph-equivalence-quotient"

inductive Enumeration where
  | rejected | admitted

def enumerationName : Enumeration → String
  | .rejected => "known-isomer-list"
  | .admitted => "complete-bounded-candidate-census"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "count-without-members"
  | .admitted => "every-member-and-rejection-witness"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "retroactive-recount"
  | .admitted => "new-support-appends-new-census"

set_option genInjectivity false in
structure Candidate where
  composition : Composition
  edges : Edges
  connectedness : Connectedness
  valence : Valence
  identity : Identity
  enumeration : Enumeration
  certificate : Certificate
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


def sourceFields (c : Candidate) : List String := [compositionName c.composition, edgesName c.edges, connectednessName c.connectedness, valenceName c.valence, identityName c.identity, enumerationName c.enumeration, certificateName c.certificate, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "composition=" (compositionName c.composition), SFT.Host.Text.append "edges=" (edgesName c.edges), SFT.Host.Text.append "connectedness=" (connectednessName c.connectedness), SFT.Host.Text.append "valence=" (valenceName c.valence), SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "enumeration=" (enumerationName c.enumeration), SFT.Host.Text.append "certificate=" (certificateName c.certificate), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-element-multiplicity-support__complete-generated-incidence-support__one-connected-molecular-carrier__admitted-element-capacity-bound__canonical-graph-equivalence-quotient__complete-bounded-candidate-census__every-member-and-rejection-witness__new-support-appends-new-census"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (compositionName c.composition) "held-element-multiplicity-support" &&
  SFT.Host.Text.equal (edgesName c.edges) "complete-generated-incidence-support" &&
  SFT.Host.Text.equal (connectednessName c.connectedness) "one-connected-molecular-carrier" &&
  SFT.Host.Text.equal (valenceName c.valence) "admitted-element-capacity-bound" &&
  SFT.Host.Text.equal (identityName c.identity) "canonical-graph-equivalence-quotient" &&
  SFT.Host.Text.equal (enumerationName c.enumeration) "complete-bounded-candidate-census" &&
  SFT.Host.Text.equal (certificateName c.certificate) "every-member-and-rejection-witness" &&
  SFT.Host.Text.equal (extensionName c.extension) "new-support-appends-new-census"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (compositionName c.composition) "held-element-multiplicity-support") then "unheld-formula-total closes a distinction required by composition." else
  if !(SFT.Host.Text.equal (edgesName c.edges) "complete-generated-incidence-support") then "catalogued-bond-patterns closes a distinction required by edges." else
  if !(SFT.Host.Text.equal (connectednessName c.connectedness) "one-connected-molecular-carrier") then "disconnected-fragment-admission closes a distinction required by connectedness." else
  if !(SFT.Host.Text.equal (valenceName c.valence) "admitted-element-capacity-bound") then "unbounded-edge-placement closes a distinction required by valence." else
  if !(SFT.Host.Text.equal (identityName c.identity) "canonical-graph-equivalence-quotient") then "drawing-name-identity closes a distinction required by identity." else
  if !(SFT.Host.Text.equal (enumerationName c.enumeration) "complete-bounded-candidate-census") then "known-isomer-list closes a distinction required by enumeration." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "every-member-and-rejection-witness") then "count-without-members closes a distinction required by certificate." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "new-support-appends-new-census") then "retroactive-recount closes a distinction required by extension." else
  "held-element-multiplicity-support__complete-generated-incidence-support__one-connected-molecular-carrier__admitted-element-capacity-bound__canonical-graph-equivalence-quotient__complete-bounded-candidate-census__every-member-and-rejection-witness__new-support-appends-new-census"

def generationRule : String := "Generate the literal product of the eight frozen COMP-004 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-004 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Composition.rejected,Composition.admitted]).flatMap fun composition =>
  ([Edges.rejected,Edges.admitted]).flatMap fun edges =>
  ([Connectedness.rejected,Connectedness.admitted]).flatMap fun connectedness =>
  ([Valence.rejected,Valence.admitted]).flatMap fun valence =>
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Enumeration.rejected,Enumeration.admitted]).flatMap fun enumeration =>
  ([Certificate.rejected,Certificate.admitted]).flatMap fun certificate =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨composition,edges,connectedness,valence,identity,enumeration,certificate,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk composition edges connectedness valence identity enumeration certificate extension =>
    have hcomposition : composition ∈ [Composition.rejected,Composition.admitted] := by
      cases composition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hedges : edges ∈ [Edges.rejected,Edges.admitted] := by
      cases edges <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hconnectedness : connectedness ∈ [Connectedness.rejected,Connectedness.admitted] := by
      cases connectedness <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hvalence : valence ∈ [Valence.rejected,Valence.admitted] := by
      cases valence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have henumeration : enumeration ∈ [Enumeration.rejected,Enumeration.admitted] := by
      cases enumeration <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ composition _ hcomposition
    apply CommonRefinement.memFlatMap _ _ edges _ hedges
    apply CommonRefinement.memFlatMap _ _ connectedness _ hconnectedness
    apply CommonRefinement.memFlatMap _ _ valence _ hvalence
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ enumeration _ henumeration
    apply CommonRefinement.memFlatMap _ _ certificate _ hcertificate
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (identity : Identity) (enumeration : Enumeration) (certificate : Certificate) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,identity,enumeration,certificate,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,identity,enumeration,certificate,extension⟩ := by
 cases identity <;> cases enumeration <;> cases certificate <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk composition edges connectedness valence identity enumeration certificate extension =>
  cases composition <;> cases edges <;> cases connectedness <;> cases valence
  · exact sourceDecisionBlock0000 identity enumeration certificate extension
  · exact sourceDecisionBlock0001 identity enumeration certificate extension
  · exact sourceDecisionBlock0010 identity enumeration certificate extension
  · exact sourceDecisionBlock0011 identity enumeration certificate extension
  · exact sourceDecisionBlock0100 identity enumeration certificate extension
  · exact sourceDecisionBlock0101 identity enumeration certificate extension
  · exact sourceDecisionBlock0110 identity enumeration certificate extension
  · exact sourceDecisionBlock0111 identity enumeration certificate extension
  · exact sourceDecisionBlock1000 identity enumeration certificate extension
  · exact sourceDecisionBlock1001 identity enumeration certificate extension
  · exact sourceDecisionBlock1010 identity enumeration certificate extension
  · exact sourceDecisionBlock1011 identity enumeration certificate extension
  · exact sourceDecisionBlock1100 identity enumeration certificate extension
  · exact sourceDecisionBlock1101 identity enumeration certificate extension
  · exact sourceDecisionBlock1110 identity enumeration certificate extension
  · exact sourceDecisionBlock1111 identity enumeration certificate extension

theorem compositionCriterion (value : Composition) : SFT.Host.Text.equal (compositionName value) "held-element-multiplicity-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem edgesCriterion (value : Edges) : SFT.Host.Text.equal (edgesName value) "complete-generated-incidence-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem connectednessCriterion (value : Connectedness) : SFT.Host.Text.equal (connectednessName value) "one-connected-molecular-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem valenceCriterion (value : Valence) : SFT.Host.Text.equal (valenceName value) "admitted-element-capacity-bound" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "canonical-graph-equivalence-quotient" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem enumerationCriterion (value : Enumeration) : SFT.Host.Text.equal (enumerationName value) "complete-bounded-candidate-census" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "every-member-and-rejection-witness" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "new-support-appends-new-census" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [compositionCriterion, edgesCriterion, connectednessCriterion, valenceCriterion, identityCriterion, enumerationCriterion, certificateCriterion, extensionCriterion]
  cases c with
  | mk composition edges connectedness valence identity enumeration certificate extension =>
    cases composition <;> cases edges <;> cases connectedness <;> cases valence <;> cases identity <;> cases enumeration <;> cases certificate <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.composition = .admitted ∧ c.edges = .admitted ∧ c.connectedness = .admitted ∧ c.valence = .admitted ∧ c.identity = .admitted ∧ c.enumeration = .admitted ∧ c.certificate = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk composition edges connectedness valence identity enumeration certificate extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem composition_rejected_rejected (c : Candidate) (h : c.composition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.composition eq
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

theorem connectedness_rejected_rejected (c : Candidate) (h : c.connectedness = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.connectedness eq
    rw [h] at field
    cases field

theorem valence_rejected_rejected (c : Candidate) (h : c.valence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.valence eq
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

theorem enumeration_rejected_rejected (c : Candidate) (h : c.enumeration = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.enumeration eq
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

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Chemistry.ConstitutionalIsomerGrammar
