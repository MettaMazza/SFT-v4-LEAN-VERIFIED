import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.MolecularDiffusionGrammar
set_option maxHeartbeats 100000000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "detached-diffusion-number-or-continuum-field"
  | .admitted => "complete-molecular-transition-condition-account"

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "anonymous-particle-or-erased-medium"
  | .admitted => "distinct-held-migrating-and-medium-identities"

inductive Adjacency where
  | rejected | admitted

def adjacencyName : Adjacency → String
  | .rejected => "unbounded-continuous-displacement"
  | .admitted => "counted-adjacent-generated-cell-transition"

inductive Conservation where
  | rejected | admitted

def conservationName : Conservation → String
  | .rejected => "created-lost-or-merged-constituent"
  | .admitted => "complete-global-constituent-conservation"

inductive Resource where
  | rejected | admitted

def resourceName : Resource → String
  | .rejected => "unrecorded-time-space-or-random-premise"
  | .admitted => "exact-positive-tick-cell-and-path-support"

inductive Magnitude where
  | rejected | admitted

def magnitudeName : Magnitude → String
  | .rejected => "imported-Fick-Brownian-Stokes-Einstein-or-fit"
  | .admitted => "exact-positive-postseal-diffusion-support"

inductive Prediction where
  | rejected | admitted

def predictionName : Prediction → String
  | .rejected => "species-condition-method-or-value-readable-before-seal"
  | .admitted => "complete-value-free-164-record-identity-seal"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refit-after-transition-replication-or-record-append"
  | .admitted => "depth-independent-common-replication-and-record-append"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  identity : Identity
  adjacency : Adjacency
  conservation : Conservation
  resource : Resource
  magnitude : Magnitude
  prediction : Prediction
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, identityName c.identity, adjacencyName c.adjacency, conservationName c.conservation, resourceName c.resource, magnitudeName c.magnitude, predictionName c.prediction, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "adjacency=" (adjacencyName c.adjacency), SFT.Host.Text.append "conservation=" (conservationName c.conservation), SFT.Host.Text.append "resource=" (resourceName c.resource), SFT.Host.Text.append "magnitude=" (magnitudeName c.magnitude), SFT.Host.Text.append "prediction=" (predictionName c.prediction), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-molecular-transition-condition-account__distinct-held-migrating-and-medium-identities__counted-adjacent-generated-cell-transition__complete-global-constituent-conservation__exact-positive-tick-cell-and-path-support__exact-positive-postseal-diffusion-support__complete-value-free-164-record-identity-seal__depth-independent-common-replication-and-record-append"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-molecular-transition-condition-account" &&
  SFT.Host.Text.equal (identityName c.identity) "distinct-held-migrating-and-medium-identities" &&
  SFT.Host.Text.equal (adjacencyName c.adjacency) "counted-adjacent-generated-cell-transition" &&
  SFT.Host.Text.equal (conservationName c.conservation) "complete-global-constituent-conservation" &&
  SFT.Host.Text.equal (resourceName c.resource) "exact-positive-tick-cell-and-path-support" &&
  SFT.Host.Text.equal (magnitudeName c.magnitude) "exact-positive-postseal-diffusion-support" &&
  SFT.Host.Text.equal (predictionName c.prediction) "complete-value-free-164-record-identity-seal" &&
  SFT.Host.Text.equal (extensionName c.extension) "depth-independent-common-replication-and-record-append"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-molecular-transition-condition-account") then "A detached number or field erases molecular transitions." else
  if !(SFT.Host.Text.equal (identityName c.identity) "distinct-held-migrating-and-medium-identities") then "Anonymous transport cannot preserve chemical ownership." else
  if !(SFT.Host.Text.equal (adjacencyName c.adjacency) "counted-adjacent-generated-cell-transition") then "A continuous displacement imports an ungenerated continuum." else
  if !(SFT.Host.Text.equal (conservationName c.conservation) "complete-global-constituent-conservation") then "Creation, loss or merging violates the complete material account." else
  if !(SFT.Host.Text.equal (resourceName c.resource) "exact-positive-tick-cell-and-path-support") then "Unrecorded resources or random premises cannot reconstruct transport." else
  if !(SFT.Host.Text.equal (magnitudeName c.magnitude) "exact-positive-postseal-diffusion-support") then "An imported equation or fit selects the magnitude." else
  if !(SFT.Host.Text.equal (predictionName c.prediction) "complete-value-free-164-record-identity-seal") then "Readable targets could select the law." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "depth-independent-common-replication-and-record-append") then "Refitting destroys exact transition provenance." else
  "complete-molecular-transition-condition-account__distinct-held-migrating-and-medium-identities__counted-adjacent-generated-cell-transition__complete-global-constituent-conservation__exact-positive-tick-cell-and-path-support__exact-positive-postseal-diffusion-support__complete-value-free-164-record-identity-seal__depth-independent-common-replication-and-record-append"

def generationRule : String := "Generate the literal product of carrier, identity, adjacency, conservation, resource, magnitude, prediction and extension forms; decide all 256 candidates only from admitted identity, adjacency, state-transition, resource, conservation, structural absence and finite-successor laws."
def grammarBoundary : String := "Every finite binary, self or tracer diffusion record with complete constituent identities, held phase, exact conditions, counted adjacent cells, transitions and ticks. External testing preserves every direct diffusion point from three complete NIST sources and every non-diffusion companion dataset as excluded provenance."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Adjacency.rejected,Adjacency.admitted]).flatMap fun adjacency =>
  ([Conservation.rejected,Conservation.admitted]).flatMap fun conservation =>
  ([Resource.rejected,Resource.admitted]).flatMap fun resource =>
  ([Magnitude.rejected,Magnitude.admitted]).flatMap fun magnitude =>
  ([Prediction.rejected,Prediction.admitted]).flatMap fun prediction =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,identity,adjacency,conservation,resource,magnitude,prediction,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier identity adjacency conservation resource magnitude prediction extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadjacency : adjacency ∈ [Adjacency.rejected,Adjacency.admitted] := by
      cases adjacency <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hconservation : conservation ∈ [Conservation.rejected,Conservation.admitted] := by
      cases conservation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresource : resource ∈ [Resource.rejected,Resource.admitted] := by
      cases resource <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmagnitude : magnitude ∈ [Magnitude.rejected,Magnitude.admitted] := by
      cases magnitude <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hprediction : prediction ∈ [Prediction.rejected,Prediction.admitted] := by
      cases prediction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ adjacency _ hadjacency
    apply CommonRefinement.memFlatMap _ _ conservation _ hconservation
    apply CommonRefinement.memFlatMap _ _ resource _ hresource
    apply CommonRefinement.memFlatMap _ _ magnitude _ hmagnitude
    apply CommonRefinement.memFlatMap _ _ prediction _ hprediction
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (resource : Resource) (magnitude : Magnitude) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,resource,magnitude,prediction,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,resource,magnitude,prediction,extension⟩ := by
 cases resource <;> cases magnitude <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier identity adjacency conservation resource magnitude prediction extension =>
  cases carrier <;> cases identity <;> cases adjacency <;> cases conservation
  · exact sourceDecisionBlock0000 resource magnitude prediction extension
  · exact sourceDecisionBlock0001 resource magnitude prediction extension
  · exact sourceDecisionBlock0010 resource magnitude prediction extension
  · exact sourceDecisionBlock0011 resource magnitude prediction extension
  · exact sourceDecisionBlock0100 resource magnitude prediction extension
  · exact sourceDecisionBlock0101 resource magnitude prediction extension
  · exact sourceDecisionBlock0110 resource magnitude prediction extension
  · exact sourceDecisionBlock0111 resource magnitude prediction extension
  · exact sourceDecisionBlock1000 resource magnitude prediction extension
  · exact sourceDecisionBlock1001 resource magnitude prediction extension
  · exact sourceDecisionBlock1010 resource magnitude prediction extension
  · exact sourceDecisionBlock1011 resource magnitude prediction extension
  · exact sourceDecisionBlock1100 resource magnitude prediction extension
  · exact sourceDecisionBlock1101 resource magnitude prediction extension
  · exact sourceDecisionBlock1110 resource magnitude prediction extension
  · exact sourceDecisionBlock1111 resource magnitude prediction extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-molecular-transition-condition-account" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "distinct-held-migrating-and-medium-identities" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adjacencyCriterion (value : Adjacency) : SFT.Host.Text.equal (adjacencyName value) "counted-adjacent-generated-cell-transition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conservationCriterion (value : Conservation) : SFT.Host.Text.equal (conservationName value) "complete-global-constituent-conservation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resourceCriterion (value : Resource) : SFT.Host.Text.equal (resourceName value) "exact-positive-tick-cell-and-path-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem magnitudeCriterion (value : Magnitude) : SFT.Host.Text.equal (magnitudeName value) "exact-positive-postseal-diffusion-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem predictionCriterion (value : Prediction) : SFT.Host.Text.equal (predictionName value) "complete-value-free-164-record-identity-seal" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "depth-independent-common-replication-and-record-append" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, identityCriterion, adjacencyCriterion, conservationCriterion, resourceCriterion, magnitudeCriterion, predictionCriterion, extensionCriterion]
  cases c with
  | mk carrier identity adjacency conservation resource magnitude prediction extension =>
    cases carrier <;> cases identity <;> cases adjacency <;> cases conservation <;> cases resource <;> cases magnitude <;> cases prediction <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.identity = .admitted ∧ c.adjacency = .admitted ∧ c.conservation = .admitted ∧ c.resource = .admitted ∧ c.magnitude = .admitted ∧ c.prediction = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier identity adjacency conservation resource magnitude prediction extension =>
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

theorem identity_rejected_rejected (c : Candidate) (h : c.identity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.identity eq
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

theorem conservation_rejected_rejected (c : Candidate) (h : c.conservation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.conservation eq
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

theorem magnitude_rejected_rejected (c : Candidate) (h : c.magnitude = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.magnitude eq
    rw [h] at field
    cases field

theorem prediction_rejected_rejected (c : Candidate) (h : c.prediction = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.prediction eq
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

end SFT.Chemistry.MolecularDiffusionGrammar
