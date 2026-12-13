import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ConformerEnumerationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "formula-only-conformer"
  | .admitted => "held-canonical-molecular-graph"

inductive Rotors where
  | rejected | admitted

def rotorsName : Rotors → String
  | .rejected => "all-single-bonds-assumed-rotatable"
  | .admitted => "forced-rotatable-bond-support"

inductive Resolution where
  | rejected | admitted

def resolutionName : Resolution → String
  | .rejected => "continuum-angle-premise"
  | .admitted => "declared-finite-torsion-fibre-resolution"

inductive Generation where
  | rejected | admitted

def generationName : Generation → String
  | .rejected => "sampled-random-conformers"
  | .admitted => "complete-torsion-word-support"

inductive Symmetry where
  | rejected | admitted

def symmetryName : Symmetry → String
  | .rejected => "duplicate-conformers-retained"
  | .admitted => "exact-graph-symmetry-quotient"

inductive Energy where
  | rejected | admitted

def energyName : Energy → String
  | .rejected => "fitted-force-field-selection"
  | .admitted => "admitted-state-order-consumer-only"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "lowest-only-output"
  | .admitted => "complete-member-and-equivalence-certificate"

inductive Boundary where
  | rejected | admitted

def boundaryName : Boundary → String
  | .rejected => "unbounded-conformer-claim"
  | .admitted => "explicit-graph-and-resolution-boundary"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  rotors : Rotors
  resolution : Resolution
  generation : Generation
  symmetry : Symmetry
  energy : Energy
  certificate : Certificate
  boundary : Boundary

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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, rotorsName c.rotors, resolutionName c.resolution, generationName c.generation, symmetryName c.symmetry, energyName c.energy, certificateName c.certificate, boundaryName c.boundary]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "rotors=" (rotorsName c.rotors), SFT.Host.Text.append "resolution=" (resolutionName c.resolution), SFT.Host.Text.append "generation=" (generationName c.generation), SFT.Host.Text.append "symmetry=" (symmetryName c.symmetry), SFT.Host.Text.append "energy=" (energyName c.energy), SFT.Host.Text.append "certificate=" (certificateName c.certificate), SFT.Host.Text.append "boundary=" (boundaryName c.boundary)]
def survivorId : String := "held-canonical-molecular-graph__forced-rotatable-bond-support__declared-finite-torsion-fibre-resolution__complete-torsion-word-support__exact-graph-symmetry-quotient__admitted-state-order-consumer-only__complete-member-and-equivalence-certificate__explicit-graph-and-resolution-boundary"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "held-canonical-molecular-graph" &&
  SFT.Host.Text.equal (rotorsName c.rotors) "forced-rotatable-bond-support" &&
  SFT.Host.Text.equal (resolutionName c.resolution) "declared-finite-torsion-fibre-resolution" &&
  SFT.Host.Text.equal (generationName c.generation) "complete-torsion-word-support" &&
  SFT.Host.Text.equal (symmetryName c.symmetry) "exact-graph-symmetry-quotient" &&
  SFT.Host.Text.equal (energyName c.energy) "admitted-state-order-consumer-only" &&
  SFT.Host.Text.equal (certificateName c.certificate) "complete-member-and-equivalence-certificate" &&
  SFT.Host.Text.equal (boundaryName c.boundary) "explicit-graph-and-resolution-boundary"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-canonical-molecular-graph") then "formula-only-conformer closes a distinction required by carrier." else
  if !(SFT.Host.Text.equal (rotorsName c.rotors) "forced-rotatable-bond-support") then "all-single-bonds-assumed-rotatable closes a distinction required by rotors." else
  if !(SFT.Host.Text.equal (resolutionName c.resolution) "declared-finite-torsion-fibre-resolution") then "continuum-angle-premise closes a distinction required by resolution." else
  if !(SFT.Host.Text.equal (generationName c.generation) "complete-torsion-word-support") then "sampled-random-conformers closes a distinction required by generation." else
  if !(SFT.Host.Text.equal (symmetryName c.symmetry) "exact-graph-symmetry-quotient") then "duplicate-conformers-retained closes a distinction required by symmetry." else
  if !(SFT.Host.Text.equal (energyName c.energy) "admitted-state-order-consumer-only") then "fitted-force-field-selection closes a distinction required by energy." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "complete-member-and-equivalence-certificate") then "lowest-only-output closes a distinction required by certificate." else
  if !(SFT.Host.Text.equal (boundaryName c.boundary) "explicit-graph-and-resolution-boundary") then "unbounded-conformer-claim closes a distinction required by boundary." else
  "held-canonical-molecular-graph__forced-rotatable-bond-support__declared-finite-torsion-fibre-resolution__complete-torsion-word-support__exact-graph-symmetry-quotient__admitted-state-order-consumer-only__complete-member-and-equivalence-certificate__explicit-graph-and-resolution-boundary"

def generationRule : String := "Generate the literal product of the eight frozen COMP-006 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-006 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Rotors.rejected,Rotors.admitted]).flatMap fun rotors =>
  ([Resolution.rejected,Resolution.admitted]).flatMap fun resolution =>
  ([Generation.rejected,Generation.admitted]).flatMap fun generation =>
  ([Symmetry.rejected,Symmetry.admitted]).flatMap fun symmetry =>
  ([Energy.rejected,Energy.admitted]).flatMap fun energy =>
  ([Certificate.rejected,Certificate.admitted]).flatMap fun certificate =>
  ([Boundary.rejected,Boundary.admitted]).map fun boundary =>
  ⟨carrier,rotors,resolution,generation,symmetry,energy,certificate,boundary⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier rotors resolution generation symmetry energy certificate boundary =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrotors : rotors ∈ [Rotors.rejected,Rotors.admitted] := by
      cases rotors <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresolution : resolution ∈ [Resolution.rejected,Resolution.admitted] := by
      cases resolution <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hgeneration : generation ∈ [Generation.rejected,Generation.admitted] := by
      cases generation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsymmetry : symmetry ∈ [Symmetry.rejected,Symmetry.admitted] := by
      cases symmetry <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have henergy : energy ∈ [Energy.rejected,Energy.admitted] := by
      cases energy <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hboundary : boundary ∈ [Boundary.rejected,Boundary.admitted] := by
      cases boundary <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ rotors _ hrotors
    apply CommonRefinement.memFlatMap _ _ resolution _ hresolution
    apply CommonRefinement.memFlatMap _ _ generation _ hgeneration
    apply CommonRefinement.memFlatMap _ _ symmetry _ hsymmetry
    apply CommonRefinement.memFlatMap _ _ energy _ henergy
    apply CommonRefinement.memFlatMap _ _ certificate _ hcertificate
    exact Count.TraceDerivation.memMap _ boundary _ hboundary

theorem sourceDecisionBlock0000 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock0001 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock0010 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock0011 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock0100 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock0101 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock0110 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock0111 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock1000 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock1001 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock1010 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock1011 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock1100 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock1101 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock1110 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionBlock1111 (symmetry : Symmetry) (energy : Energy) (certificate : Certificate) (boundary : Boundary) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,symmetry,energy,certificate,boundary⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,symmetry,energy,certificate,boundary⟩ := by
 cases symmetry <;> cases energy <;> cases certificate <;> cases boundary <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier rotors resolution generation symmetry energy certificate boundary =>
  cases carrier <;> cases rotors <;> cases resolution <;> cases generation
  · exact sourceDecisionBlock0000 symmetry energy certificate boundary
  · exact sourceDecisionBlock0001 symmetry energy certificate boundary
  · exact sourceDecisionBlock0010 symmetry energy certificate boundary
  · exact sourceDecisionBlock0011 symmetry energy certificate boundary
  · exact sourceDecisionBlock0100 symmetry energy certificate boundary
  · exact sourceDecisionBlock0101 symmetry energy certificate boundary
  · exact sourceDecisionBlock0110 symmetry energy certificate boundary
  · exact sourceDecisionBlock0111 symmetry energy certificate boundary
  · exact sourceDecisionBlock1000 symmetry energy certificate boundary
  · exact sourceDecisionBlock1001 symmetry energy certificate boundary
  · exact sourceDecisionBlock1010 symmetry energy certificate boundary
  · exact sourceDecisionBlock1011 symmetry energy certificate boundary
  · exact sourceDecisionBlock1100 symmetry energy certificate boundary
  · exact sourceDecisionBlock1101 symmetry energy certificate boundary
  · exact sourceDecisionBlock1110 symmetry energy certificate boundary
  · exact sourceDecisionBlock1111 symmetry energy certificate boundary

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "held-canonical-molecular-graph" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem rotorsCriterion (value : Rotors) : SFT.Host.Text.equal (rotorsName value) "forced-rotatable-bond-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resolutionCriterion (value : Resolution) : SFT.Host.Text.equal (resolutionName value) "declared-finite-torsion-fibre-resolution" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem generationCriterion (value : Generation) : SFT.Host.Text.equal (generationName value) "complete-torsion-word-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem symmetryCriterion (value : Symmetry) : SFT.Host.Text.equal (symmetryName value) "exact-graph-symmetry-quotient" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem energyCriterion (value : Energy) : SFT.Host.Text.equal (energyName value) "admitted-state-order-consumer-only" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "complete-member-and-equivalence-certificate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem boundaryCriterion (value : Boundary) : SFT.Host.Text.equal (boundaryName value) "explicit-graph-and-resolution-boundary" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, rotorsCriterion, resolutionCriterion, generationCriterion, symmetryCriterion, energyCriterion, certificateCriterion, boundaryCriterion]
  cases c with
  | mk carrier rotors resolution generation symmetry energy certificate boundary =>
    cases carrier <;> cases rotors <;> cases resolution <;> cases generation <;> cases symmetry <;> cases energy <;> cases certificate <;> cases boundary
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.rotors = .admitted ∧ c.resolution = .admitted ∧ c.generation = .admitted ∧ c.symmetry = .admitted ∧ c.energy = .admitted ∧ c.certificate = .admitted ∧ c.boundary = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier rotors resolution generation symmetry energy certificate boundary =>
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

theorem rotors_rejected_rejected (c : Candidate) (h : c.rotors = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.rotors eq
    rw [h] at field
    cases field

theorem resolution_rejected_rejected (c : Candidate) (h : c.resolution = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.resolution eq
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

theorem symmetry_rejected_rejected (c : Candidate) (h : c.symmetry = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.symmetry eq
    rw [h] at field
    cases field

theorem energy_rejected_rejected (c : Candidate) (h : c.energy = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.energy eq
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

theorem boundary_rejected_rejected (c : Candidate) (h : c.boundary = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.boundary eq
    rw [h] at field
    cases field

end SFT.Chemistry.ConformerEnumerationGrammar
