import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.RamanTransitionIntensityGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "detached-raman-number"
  | .admitted => "held-molecular-carrier"

inductive States where
  | rejected | admitted

def statesName : States → String
  | .rejected => "peak-without-state-transition"
  | .admitted => "held-initial-and-final-state"

inductive Polarizability where
  | rejected | admitted

def polarizabilityName : Polarizability → String
  | .rejected => "imported-raman-selection-rule"
  | .admitted => "held-polarizability-state-transformation"

inductive Position where
  | rejected | admitted

def positionName : Position → String
  | .rejected => "signed-floating-line-position"
  | .admitted => "held-side-positive-exact-shift-or-EmptyOne"

inductive Intensity where
  | rejected | admitted

def intensityName : Intensity → String
  | .rejected => "arbitrary-normalized-height"
  | .admitted => "exact-positive-event-ratio-or-EmptyOne"

inductive Condition where
  | rejected | admitted

def conditionName : Condition → String
  | .rejected => "unconditioned-universal-spectrum"
  | .admitted => "held-excitation-condition-and-unit"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-prominent-lines"
  | .admitted => "complete-line-intensity-uncertainty-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-added-spectrum"
  | .admitted => "successor-retains-and-appends-complete-lines"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  states : States
  polarizability : Polarizability
  position : Position
  intensity : Intensity
  condition : Condition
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, statesName c.states, polarizabilityName c.polarizability, positionName c.position, intensityName c.intensity, conditionName c.condition, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "states=" (statesName c.states), SFT.Host.Text.append "polarizability=" (polarizabilityName c.polarizability), SFT.Host.Text.append "position=" (positionName c.position), SFT.Host.Text.append "intensity=" (intensityName c.intensity), SFT.Host.Text.append "condition=" (conditionName c.condition), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-molecular-carrier__held-initial-and-final-state__held-polarizability-state-transformation__held-side-positive-exact-shift-or-EmptyOne__exact-positive-event-ratio-or-EmptyOne__held-excitation-condition-and-unit__complete-line-intensity-uncertainty-custody__successor-retains-and-appends-complete-lines"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "held-molecular-carrier" &&
  SFT.Host.Text.equal (statesName c.states) "held-initial-and-final-state" &&
  SFT.Host.Text.equal (polarizabilityName c.polarizability) "held-polarizability-state-transformation" &&
  SFT.Host.Text.equal (positionName c.position) "held-side-positive-exact-shift-or-EmptyOne" &&
  SFT.Host.Text.equal (intensityName c.intensity) "exact-positive-event-ratio-or-EmptyOne" &&
  SFT.Host.Text.equal (conditionName c.condition) "held-excitation-condition-and-unit" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-line-intensity-uncertainty-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-lines"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-molecular-carrier") then "A number cannot identify the scattering molecule." else
  if !(SFT.Host.Text.equal (statesName c.states) "held-initial-and-final-state") then "A peak alone loses its molecular transition." else
  if !(SFT.Host.Text.equal (polarizabilityName c.polarizability) "held-polarizability-state-transformation") then "A named rule cannot replace the derived response change." else
  if !(SFT.Host.Text.equal (positionName c.position) "held-side-positive-exact-shift-or-EmptyOne") then "A signed float is not a native exact relation." else
  if !(SFT.Host.Text.equal (intensityName c.intensity) "exact-positive-event-ratio-or-EmptyOne") then "An arbitrary height loses counted comparison support." else
  if !(SFT.Host.Text.equal (conditionName c.condition) "held-excitation-condition-and-unit") then "Excitation, phase, temperature and instrument boundary affect observation." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-line-intensity-uncertainty-custody") then "Selecting peaks hides weak, adverse, unresolved and absent rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-lines") then "Renormalizing after extension changes prior evidence." else
  "held-molecular-carrier__held-initial-and-final-state__held-polarizability-state-transformation__held-side-positive-exact-shift-or-EmptyOne__exact-positive-event-ratio-or-EmptyOne__held-excitation-condition-and-unit__complete-line-intensity-uncertainty-custody__successor-retains-and-appends-complete-lines"

def generationRule : String := "Generate the literal product of eight registered photoluminescence-custody decisions."
def grammarBoundary : String := "Eight dimensions exhaust carrier, states, polarizability, position, intensity, condition, custody and extension."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([States.rejected,States.admitted]).flatMap fun states =>
  ([Polarizability.rejected,Polarizability.admitted]).flatMap fun polarizability =>
  ([Position.rejected,Position.admitted]).flatMap fun position =>
  ([Intensity.rejected,Intensity.admitted]).flatMap fun intensity =>
  ([Condition.rejected,Condition.admitted]).flatMap fun condition =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,states,polarizability,position,intensity,condition,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier states polarizability position intensity condition custody extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstates : states ∈ [States.rejected,States.admitted] := by
      cases states <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpolarizability : polarizability ∈ [Polarizability.rejected,Polarizability.admitted] := by
      cases polarizability <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hposition : position ∈ [Position.rejected,Position.admitted] := by
      cases position <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hintensity : intensity ∈ [Intensity.rejected,Intensity.admitted] := by
      cases intensity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcondition : condition ∈ [Condition.rejected,Condition.admitted] := by
      cases condition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ states _ hstates
    apply CommonRefinement.memFlatMap _ _ polarizability _ hpolarizability
    apply CommonRefinement.memFlatMap _ _ position _ hposition
    apply CommonRefinement.memFlatMap _ _ intensity _ hintensity
    apply CommonRefinement.memFlatMap _ _ condition _ hcondition
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (intensity : Intensity) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,intensity,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,intensity,condition,custody,extension⟩ := by
 cases intensity <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier states polarizability position intensity condition custody extension =>
  cases carrier <;> cases states <;> cases polarizability <;> cases position
  · exact sourceDecisionBlock0000 intensity condition custody extension
  · exact sourceDecisionBlock0001 intensity condition custody extension
  · exact sourceDecisionBlock0010 intensity condition custody extension
  · exact sourceDecisionBlock0011 intensity condition custody extension
  · exact sourceDecisionBlock0100 intensity condition custody extension
  · exact sourceDecisionBlock0101 intensity condition custody extension
  · exact sourceDecisionBlock0110 intensity condition custody extension
  · exact sourceDecisionBlock0111 intensity condition custody extension
  · exact sourceDecisionBlock1000 intensity condition custody extension
  · exact sourceDecisionBlock1001 intensity condition custody extension
  · exact sourceDecisionBlock1010 intensity condition custody extension
  · exact sourceDecisionBlock1011 intensity condition custody extension
  · exact sourceDecisionBlock1100 intensity condition custody extension
  · exact sourceDecisionBlock1101 intensity condition custody extension
  · exact sourceDecisionBlock1110 intensity condition custody extension
  · exact sourceDecisionBlock1111 intensity condition custody extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "held-molecular-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem statesCriterion (value : States) : SFT.Host.Text.equal (statesName value) "held-initial-and-final-state" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem polarizabilityCriterion (value : Polarizability) : SFT.Host.Text.equal (polarizabilityName value) "held-polarizability-state-transformation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem positionCriterion (value : Position) : SFT.Host.Text.equal (positionName value) "held-side-positive-exact-shift-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem intensityCriterion (value : Intensity) : SFT.Host.Text.equal (intensityName value) "exact-positive-event-ratio-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conditionCriterion (value : Condition) : SFT.Host.Text.equal (conditionName value) "held-excitation-condition-and-unit" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-line-intensity-uncertainty-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-retains-and-appends-complete-lines" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, statesCriterion, polarizabilityCriterion, positionCriterion, intensityCriterion, conditionCriterion, custodyCriterion, extensionCriterion]
  cases c with
  | mk carrier states polarizability position intensity condition custody extension =>
    cases carrier <;> cases states <;> cases polarizability <;> cases position <;> cases intensity <;> cases condition <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.states = .admitted ∧ c.polarizability = .admitted ∧ c.position = .admitted ∧ c.intensity = .admitted ∧ c.condition = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier states polarizability position intensity condition custody extension =>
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

theorem polarizability_rejected_rejected (c : Candidate) (h : c.polarizability = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.polarizability eq
    rw [h] at field
    cases field

theorem position_rejected_rejected (c : Candidate) (h : c.position = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.position eq
    rw [h] at field
    cases field

theorem intensity_rejected_rejected (c : Candidate) (h : c.intensity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.intensity eq
    rw [h] at field
    cases field

theorem condition_rejected_rejected (c : Candidate) (h : c.condition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.condition eq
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

end SFT.Chemistry.RamanTransitionIntensityGrammar
