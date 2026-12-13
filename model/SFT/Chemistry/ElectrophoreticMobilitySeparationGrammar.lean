import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ElectrophoreticMobilitySeparationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Species where
  | rejected | admitted

def speciesName : Species → String
  | .rejected => "mobility-without-species"
  | .admitted => "held-species-and-particle-identity"

inductive Charge where
  | rejected | admitted

def chargeName : Charge → String
  | .rejected => "signed-negative-mobility"
  | .admitted => "held-charge-motion-side"

inductive Medium where
  | rejected | admitted

def mediumName : Medium → String
  | .rejected => "medium-free-mobility"
  | .admitted => "held-medium-pH-temperature-condition"

inductive Field where
  | rejected | admitted

def fieldName : Field → String
  | .rejected => "unrecorded-field"
  | .admitted => "held-field-direction-and-resource"

inductive Mobility where
  | rejected | admitted

def mobilityName : Mobility → String
  | .rejected => "floating-mobility"
  | .admitted => "exact-positive-mobility-magnitude-or-EmptyOne"

inductive Separation where
  | rejected | admitted

def separationName : Separation → String
  | .rejected => "named-separated-or-not"
  | .admitted => "exact-trajectory-and-pairwise-separation"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-mobile-fraction"
  | .admitted => "complete-mobility-error-absence-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-added-species"
  | .admitted => "successor-retains-and-appends-species"

set_option genInjectivity false in
structure Candidate where
  species : Species
  charge : Charge
  medium : Medium
  field : Field
  mobility : Mobility
  separation : Separation
  custody : Custody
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


def sourceFields (c : Candidate) : List String := [speciesName c.species, chargeName c.charge, mediumName c.medium, fieldName c.field, mobilityName c.mobility, separationName c.separation, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "species=" (speciesName c.species), SFT.Host.Text.append "charge=" (chargeName c.charge), SFT.Host.Text.append "medium=" (mediumName c.medium), SFT.Host.Text.append "field=" (fieldName c.field), SFT.Host.Text.append "mobility=" (mobilityName c.mobility), SFT.Host.Text.append "separation=" (separationName c.separation), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-species-and-particle-identity__held-charge-motion-side__held-medium-pH-temperature-condition__held-field-direction-and-resource__exact-positive-mobility-magnitude-or-EmptyOne__exact-trajectory-and-pairwise-separation__complete-mobility-error-absence-custody__successor-retains-and-appends-species"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (speciesName c.species) "held-species-and-particle-identity" &&
  SFT.Host.Text.equal (chargeName c.charge) "held-charge-motion-side" &&
  SFT.Host.Text.equal (mediumName c.medium) "held-medium-pH-temperature-condition" &&
  SFT.Host.Text.equal (fieldName c.field) "held-field-direction-and-resource" &&
  SFT.Host.Text.equal (mobilityName c.mobility) "exact-positive-mobility-magnitude-or-EmptyOne" &&
  SFT.Host.Text.equal (separationName c.separation) "exact-trajectory-and-pairwise-separation" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-mobility-error-absence-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-species"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (speciesName c.species) "held-species-and-particle-identity") then "A mobility value loses species identity." else
  if !(SFT.Host.Text.equal (chargeName c.charge) "held-charge-motion-side") then "A signed number conflates orientation and magnitude." else
  if !(SFT.Host.Text.equal (mediumName c.medium) "held-medium-pH-temperature-condition") then "Medium and pH affect motion." else
  if !(SFT.Host.Text.equal (fieldName c.field) "held-field-direction-and-resource") then "Motion needs a retained applied-field boundary." else
  if !(SFT.Host.Text.equal (mobilityName c.mobility) "exact-positive-mobility-magnitude-or-EmptyOne") then "A float is not native exact support." else
  if !(SFT.Host.Text.equal (separationName c.separation) "exact-trajectory-and-pairwise-separation") then "A category loses trajectories and distances." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-mobility-error-absence-custody") then "Selection erases immobile and adverse rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-species") then "Refitting changes earlier mobilities." else
  "held-species-and-particle-identity__held-charge-motion-side__held-medium-pH-temperature-condition__held-field-direction-and-resource__exact-positive-mobility-magnitude-or-EmptyOne__exact-trajectory-and-pairwise-separation__complete-mobility-error-absence-custody__successor-retains-and-appends-species"

def generationRule : String := "Generate the literal product of the eight frozen ANAL-019 custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered ANAL-019 carrier, relation, exact-support, condition, custody and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Species.rejected,Species.admitted]).flatMap fun species =>
  ([Charge.rejected,Charge.admitted]).flatMap fun charge =>
  ([Medium.rejected,Medium.admitted]).flatMap fun medium =>
  ([Field.rejected,Field.admitted]).flatMap fun field =>
  ([Mobility.rejected,Mobility.admitted]).flatMap fun mobility =>
  ([Separation.rejected,Separation.admitted]).flatMap fun separation =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨species,charge,medium,field,mobility,separation,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk species charge medium field mobility separation custody extension =>
    have hspecies : species ∈ [Species.rejected,Species.admitted] := by
      cases species <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcharge : charge ∈ [Charge.rejected,Charge.admitted] := by
      cases charge <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmedium : medium ∈ [Medium.rejected,Medium.admitted] := by
      cases medium <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hfield : field ∈ [Field.rejected,Field.admitted] := by
      cases field <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmobility : mobility ∈ [Mobility.rejected,Mobility.admitted] := by
      cases mobility <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hseparation : separation ∈ [Separation.rejected,Separation.admitted] := by
      cases separation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ species _ hspecies
    apply CommonRefinement.memFlatMap _ _ charge _ hcharge
    apply CommonRefinement.memFlatMap _ _ medium _ hmedium
    apply CommonRefinement.memFlatMap _ _ field _ hfield
    apply CommonRefinement.memFlatMap _ _ mobility _ hmobility
    apply CommonRefinement.memFlatMap _ _ separation _ hseparation
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (mobility : Mobility) (separation : Separation) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,mobility,separation,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,mobility,separation,custody,extension⟩ := by
 cases mobility <;> cases separation <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk species charge medium field mobility separation custody extension =>
  cases species <;> cases charge <;> cases medium <;> cases field
  · exact sourceDecisionBlock0000 mobility separation custody extension
  · exact sourceDecisionBlock0001 mobility separation custody extension
  · exact sourceDecisionBlock0010 mobility separation custody extension
  · exact sourceDecisionBlock0011 mobility separation custody extension
  · exact sourceDecisionBlock0100 mobility separation custody extension
  · exact sourceDecisionBlock0101 mobility separation custody extension
  · exact sourceDecisionBlock0110 mobility separation custody extension
  · exact sourceDecisionBlock0111 mobility separation custody extension
  · exact sourceDecisionBlock1000 mobility separation custody extension
  · exact sourceDecisionBlock1001 mobility separation custody extension
  · exact sourceDecisionBlock1010 mobility separation custody extension
  · exact sourceDecisionBlock1011 mobility separation custody extension
  · exact sourceDecisionBlock1100 mobility separation custody extension
  · exact sourceDecisionBlock1101 mobility separation custody extension
  · exact sourceDecisionBlock1110 mobility separation custody extension
  · exact sourceDecisionBlock1111 mobility separation custody extension

theorem speciesCriterion (value : Species) : SFT.Host.Text.equal (speciesName value) "held-species-and-particle-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem chargeCriterion (value : Charge) : SFT.Host.Text.equal (chargeName value) "held-charge-motion-side" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem mediumCriterion (value : Medium) : SFT.Host.Text.equal (mediumName value) "held-medium-pH-temperature-condition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem fieldCriterion (value : Field) : SFT.Host.Text.equal (fieldName value) "held-field-direction-and-resource" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem mobilityCriterion (value : Mobility) : SFT.Host.Text.equal (mobilityName value) "exact-positive-mobility-magnitude-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem separationCriterion (value : Separation) : SFT.Host.Text.equal (separationName value) "exact-trajectory-and-pairwise-separation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-mobility-error-absence-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-retains-and-appends-species" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [speciesCriterion, chargeCriterion, mediumCriterion, fieldCriterion, mobilityCriterion, separationCriterion, custodyCriterion, extensionCriterion]
  cases c with
  | mk species charge medium field mobility separation custody extension =>
    cases species <;> cases charge <;> cases medium <;> cases field <;> cases mobility <;> cases separation <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.species = .admitted ∧ c.charge = .admitted ∧ c.medium = .admitted ∧ c.field = .admitted ∧ c.mobility = .admitted ∧ c.separation = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk species charge medium field mobility separation custody extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem species_rejected_rejected (c : Candidate) (h : c.species = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.species eq
    rw [h] at field
    cases field

theorem charge_rejected_rejected (c : Candidate) (h : c.charge = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.charge eq
    rw [h] at field
    cases field

theorem medium_rejected_rejected (c : Candidate) (h : c.medium = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.medium eq
    rw [h] at field
    cases field

theorem field_rejected_rejected (c : Candidate) (h : c.field = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.field eq
    rw [h] at field
    cases field

theorem mobility_rejected_rejected (c : Candidate) (h : c.mobility = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.mobility eq
    rw [h] at field
    cases field

theorem separation_rejected_rejected (c : Candidate) (h : c.separation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.separation eq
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

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Chemistry.ElectrophoreticMobilitySeparationGrammar
