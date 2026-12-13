import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ReactionGraphGenerationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Source where
  | rejected | admitted

def sourceName : Source → String
  | .rejected => "reaction-name-without-reactants"
  | .admitted => "complete-held-reactant-graphs"

inductive Moves where
  | rejected | admitted

def movesName : Moves → String
  | .rejected => "imported-template-library"
  | .admitted => "registered-identity-conserving-graph-transitions"

inductive Carriers where
  | rejected | admitted

def carriersName : Carriers → String
  | .rejected => "untracked-atom-creation-loss"
  | .admitted => "complete-carrier-conservation"

inductive Bonds where
  | rejected | admitted

def bondsName : Bonds → String
  | .rejected => "product-only-connectivity"
  | .admitted => "complete-bond-change-trace"

inductive Generation where
  | rejected | admitted

def generationName : Generation → String
  | .rejected => "major-product-search"
  | .admitted => "all-reachable-product-support"

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "string-product-deduplication"
  | .admitted => "canonical-product-graph-quotient"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "favorable-products-only"
  | .admitted => "all-products-absence-and-rejection-custody"

inductive Resource where
  | rejected | admitted

def resourceName : Resource → String
  | .rejected => "unbounded-reaction-claim"
  | .admitted => "declared-depth-and-transition-resource"

set_option genInjectivity false in
structure Candidate where
  source : Source
  moves : Moves
  carriers : Carriers
  bonds : Bonds
  generation : Generation
  identity : Identity
  custody : Custody
  resource : Resource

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


def sourceFields (c : Candidate) : List String := [sourceName c.source, movesName c.moves, carriersName c.carriers, bondsName c.bonds, generationName c.generation, identityName c.identity, custodyName c.custody, resourceName c.resource]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "source=" (sourceName c.source), SFT.Host.Text.append "moves=" (movesName c.moves), SFT.Host.Text.append "carriers=" (carriersName c.carriers), SFT.Host.Text.append "bonds=" (bondsName c.bonds), SFT.Host.Text.append "generation=" (generationName c.generation), SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "resource=" (resourceName c.resource)]
def survivorId : String := "complete-held-reactant-graphs__registered-identity-conserving-graph-transitions__complete-carrier-conservation__complete-bond-change-trace__all-reachable-product-support__canonical-product-graph-quotient__all-products-absence-and-rejection-custody__declared-depth-and-transition-resource"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (sourceName c.source) "complete-held-reactant-graphs" &&
  SFT.Host.Text.equal (movesName c.moves) "registered-identity-conserving-graph-transitions" &&
  SFT.Host.Text.equal (carriersName c.carriers) "complete-carrier-conservation" &&
  SFT.Host.Text.equal (bondsName c.bonds) "complete-bond-change-trace" &&
  SFT.Host.Text.equal (generationName c.generation) "all-reachable-product-support" &&
  SFT.Host.Text.equal (identityName c.identity) "canonical-product-graph-quotient" &&
  SFT.Host.Text.equal (custodyName c.custody) "all-products-absence-and-rejection-custody" &&
  SFT.Host.Text.equal (resourceName c.resource) "declared-depth-and-transition-resource"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (sourceName c.source) "complete-held-reactant-graphs") then "reaction-name-without-reactants closes a distinction required by source." else
  if !(SFT.Host.Text.equal (movesName c.moves) "registered-identity-conserving-graph-transitions") then "imported-template-library closes a distinction required by moves." else
  if !(SFT.Host.Text.equal (carriersName c.carriers) "complete-carrier-conservation") then "untracked-atom-creation-loss closes a distinction required by carriers." else
  if !(SFT.Host.Text.equal (bondsName c.bonds) "complete-bond-change-trace") then "product-only-connectivity closes a distinction required by bonds." else
  if !(SFT.Host.Text.equal (generationName c.generation) "all-reachable-product-support") then "major-product-search closes a distinction required by generation." else
  if !(SFT.Host.Text.equal (identityName c.identity) "canonical-product-graph-quotient") then "string-product-deduplication closes a distinction required by identity." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "all-products-absence-and-rejection-custody") then "favorable-products-only closes a distinction required by custody." else
  if !(SFT.Host.Text.equal (resourceName c.resource) "declared-depth-and-transition-resource") then "unbounded-reaction-claim closes a distinction required by resource." else
  "complete-held-reactant-graphs__registered-identity-conserving-graph-transitions__complete-carrier-conservation__complete-bond-change-trace__all-reachable-product-support__canonical-product-graph-quotient__all-products-absence-and-rejection-custody__declared-depth-and-transition-resource"

def generationRule : String := "Generate the literal product of the eight frozen COMP-007 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-007 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Source.rejected,Source.admitted]).flatMap fun source =>
  ([Moves.rejected,Moves.admitted]).flatMap fun moves =>
  ([Carriers.rejected,Carriers.admitted]).flatMap fun carriers =>
  ([Bonds.rejected,Bonds.admitted]).flatMap fun bonds =>
  ([Generation.rejected,Generation.admitted]).flatMap fun generation =>
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Resource.rejected,Resource.admitted]).map fun resource =>
  ⟨source,moves,carriers,bonds,generation,identity,custody,resource⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk source moves carriers bonds generation identity custody resource =>
    have hsource : source ∈ [Source.rejected,Source.admitted] := by
      cases source <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmoves : moves ∈ [Moves.rejected,Moves.admitted] := by
      cases moves <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcarriers : carriers ∈ [Carriers.rejected,Carriers.admitted] := by
      cases carriers <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hbonds : bonds ∈ [Bonds.rejected,Bonds.admitted] := by
      cases bonds <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hgeneration : generation ∈ [Generation.rejected,Generation.admitted] := by
      cases generation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresource : resource ∈ [Resource.rejected,Resource.admitted] := by
      cases resource <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ source _ hsource
    apply CommonRefinement.memFlatMap _ _ moves _ hmoves
    apply CommonRefinement.memFlatMap _ _ carriers _ hcarriers
    apply CommonRefinement.memFlatMap _ _ bonds _ hbonds
    apply CommonRefinement.memFlatMap _ _ generation _ hgeneration
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ resource _ hresource

theorem sourceDecisionBlock0000 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,generation,identity,custody,resource⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock0001 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,generation,identity,custody,resource⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock0010 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,generation,identity,custody,resource⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock0011 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,generation,identity,custody,resource⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock0100 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,generation,identity,custody,resource⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock0101 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,generation,identity,custody,resource⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock0110 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,generation,identity,custody,resource⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock0111 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,generation,identity,custody,resource⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock1000 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,generation,identity,custody,resource⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock1001 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,generation,identity,custody,resource⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock1010 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,generation,identity,custody,resource⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock1011 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,generation,identity,custody,resource⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock1100 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,generation,identity,custody,resource⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock1101 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,generation,identity,custody,resource⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock1110 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,generation,identity,custody,resource⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionBlock1111 (generation : Generation) (identity : Identity) (custody : Custody) (resource : Resource) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,generation,identity,custody,resource⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,generation,identity,custody,resource⟩ := by
 cases generation <;> cases identity <;> cases custody <;> cases resource <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk source moves carriers bonds generation identity custody resource =>
  cases source <;> cases moves <;> cases carriers <;> cases bonds
  · exact sourceDecisionBlock0000 generation identity custody resource
  · exact sourceDecisionBlock0001 generation identity custody resource
  · exact sourceDecisionBlock0010 generation identity custody resource
  · exact sourceDecisionBlock0011 generation identity custody resource
  · exact sourceDecisionBlock0100 generation identity custody resource
  · exact sourceDecisionBlock0101 generation identity custody resource
  · exact sourceDecisionBlock0110 generation identity custody resource
  · exact sourceDecisionBlock0111 generation identity custody resource
  · exact sourceDecisionBlock1000 generation identity custody resource
  · exact sourceDecisionBlock1001 generation identity custody resource
  · exact sourceDecisionBlock1010 generation identity custody resource
  · exact sourceDecisionBlock1011 generation identity custody resource
  · exact sourceDecisionBlock1100 generation identity custody resource
  · exact sourceDecisionBlock1101 generation identity custody resource
  · exact sourceDecisionBlock1110 generation identity custody resource
  · exact sourceDecisionBlock1111 generation identity custody resource

theorem sourceCriterion (value : Source) : SFT.Host.Text.equal (sourceName value) "complete-held-reactant-graphs" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem movesCriterion (value : Moves) : SFT.Host.Text.equal (movesName value) "registered-identity-conserving-graph-transitions" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem carriersCriterion (value : Carriers) : SFT.Host.Text.equal (carriersName value) "complete-carrier-conservation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem bondsCriterion (value : Bonds) : SFT.Host.Text.equal (bondsName value) "complete-bond-change-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem generationCriterion (value : Generation) : SFT.Host.Text.equal (generationName value) "all-reachable-product-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "canonical-product-graph-quotient" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "all-products-absence-and-rejection-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resourceCriterion (value : Resource) : SFT.Host.Text.equal (resourceName value) "declared-depth-and-transition-resource" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [sourceCriterion, movesCriterion, carriersCriterion, bondsCriterion, generationCriterion, identityCriterion, custodyCriterion, resourceCriterion]
  cases c with
  | mk source moves carriers bonds generation identity custody resource =>
    cases source <;> cases moves <;> cases carriers <;> cases bonds <;> cases generation <;> cases identity <;> cases custody <;> cases resource
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.source = .admitted ∧ c.moves = .admitted ∧ c.carriers = .admitted ∧ c.bonds = .admitted ∧ c.generation = .admitted ∧ c.identity = .admitted ∧ c.custody = .admitted ∧ c.resource = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk source moves carriers bonds generation identity custody resource =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem source_rejected_rejected (c : Candidate) (h : c.source = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.source eq
    rw [h] at field
    cases field

theorem moves_rejected_rejected (c : Candidate) (h : c.moves = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.moves eq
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

theorem bonds_rejected_rejected (c : Candidate) (h : c.bonds = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.bonds eq
    rw [h] at field
    cases field

theorem generation_rejected_rejected (c : Candidate) (h : c.generation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.generation eq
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

theorem custody_rejected_rejected (c : Candidate) (h : c.custody = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.custody eq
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

end SFT.Chemistry.ReactionGraphGenerationGrammar
