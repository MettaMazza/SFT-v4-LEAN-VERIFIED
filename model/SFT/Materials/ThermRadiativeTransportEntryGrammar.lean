import SFT.Materials.ThermRadiativeTransport
import SFT.Foundation.CommonRefinement
namespace SFT.Materials.ThermRadiativeTransportEntryGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive CarrierAxis where
  | rejected | admitted

def carrierAxisName : CarrierAxis → String
  | .rejected => "answer-only"
  | .admitted => "complete-positive-thermal-carrier"

inductive RelationAxis where
  | rejected | admitted

def relationAxisName : RelationAxis → String
  | .rejected => "imported-fit-or-continuum"
  | .admitted => "spectral-directional-incident-reflected-transmitted-absorbed-partition"

inductive PathAxis where
  | rejected | admitted

def pathAxisName : PathAxis → String
  | .rejected => "endpoint-only"
  | .admitted => "complete-interface-scattering-phase-cycle-path"

inductive ObservationAxis where
  | rejected | admitted

def observationAxisName : ObservationAxis → String
  | .rejected => "condition-erased"
  | .admitted => "specimen-method-temperature-scale-uncertainty-held"

inductive RecordAxis where
  | rejected | admitted

def recordAxisName : RecordAxis → String
  | .rejected => "headline-only"
  | .admitted => "complete-state-transition-resource-trace"

inductive ProvenanceAxis where
  | rejected | admitted

def provenanceAxisName : ProvenanceAxis → String
  | .rejected => "target-authority-or-prior-model"
  | .admitted => "root-bound-forward-forcing"

inductive GeneralityAxis where
  | rejected | admitted

def generalityAxisName : GeneralityAxis → String
  | .rejected => "selected-instance"
  | .admitted => "positive-finite-successor-closure"

inductive ExtensionAxis where
  | rejected | admitted

def extensionAxisName : ExtensionAxis → String
  | .rejected => "free-fit-exception-or-extra-rule"
  | .admitted => "no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  carrierAxis : CarrierAxis
  relationAxis : RelationAxis
  pathAxis : PathAxis
  observationAxis : ObservationAxis
  recordAxis : RecordAxis
  provenanceAxis : ProvenanceAxis
  generalityAxis : GeneralityAxis
  extensionAxis : ExtensionAxis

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


def sourceFields (c : Candidate) : List String := [carrierAxisName c.carrierAxis, relationAxisName c.relationAxis, pathAxisName c.pathAxis, observationAxisName c.observationAxis, recordAxisName c.recordAxis, provenanceAxisName c.provenanceAxis, generalityAxisName c.generalityAxis, extensionAxisName c.extensionAxis]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierAxisName c.carrierAxis), SFT.Host.Text.append "relation=" (relationAxisName c.relationAxis), SFT.Host.Text.append "path=" (pathAxisName c.pathAxis), SFT.Host.Text.append "observation=" (observationAxisName c.observationAxis), SFT.Host.Text.append "record=" (recordAxisName c.recordAxis), SFT.Host.Text.append "provenance=" (provenanceAxisName c.provenanceAxis), SFT.Host.Text.append "generality=" (generalityAxisName c.generalityAxis), SFT.Host.Text.append "extension=" (extensionAxisName c.extensionAxis)]
def survivorId : String := "complete-positive-thermal-carrier__spectral-directional-incident-reflected-transmitted-absorbed-partition__complete-interface-scattering-phase-cycle-path__specimen-method-temperature-scale-uncertainty-held__complete-state-transition-resource-trace__root-bound-forward-forcing__positive-finite-successor-closure__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierAxisName c.carrierAxis) "complete-positive-thermal-carrier" &&
  SFT.Host.Text.equal (relationAxisName c.relationAxis) "spectral-directional-incident-reflected-transmitted-absorbed-partition" &&
  SFT.Host.Text.equal (pathAxisName c.pathAxis) "complete-interface-scattering-phase-cycle-path" &&
  SFT.Host.Text.equal (observationAxisName c.observationAxis) "specimen-method-temperature-scale-uncertainty-held" &&
  SFT.Host.Text.equal (recordAxisName c.recordAxis) "complete-state-transition-resource-trace" &&
  SFT.Host.Text.equal (provenanceAxisName c.provenanceAxis) "root-bound-forward-forcing" &&
  SFT.Host.Text.equal (generalityAxisName c.generalityAxis) "positive-finite-successor-closure" &&
  SFT.Host.Text.equal (extensionAxisName c.extensionAxis) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (carrierAxisName c.carrierAxis) "answer-only" then "thermal carrier erased" else
  if SFT.Host.Text.equal (relationAxisName c.relationAxis) "imported-fit-or-continuum" then "not forced" else
  if SFT.Host.Text.equal (pathAxisName c.pathAxis) "endpoint-only" then "transition erased" else
  if SFT.Host.Text.equal (observationAxisName c.observationAxis) "condition-erased" then "not reproducible" else
  if SFT.Host.Text.equal (recordAxisName c.recordAxis) "headline-only" then "not reproducible" else
  if SFT.Host.Text.equal (provenanceAxisName c.provenanceAxis) "target-authority-or-prior-model" then "external selector" else
  if SFT.Host.Text.equal (generalityAxisName c.generalityAxis) "selected-instance" then "no successor" else
  if SFT.Host.Text.equal (extensionAxisName c.extensionAxis) "free-fit-exception-or-extra-rule" then "manufactured" else
  "THERM-004 uniquely retains spectral-directional-incident-reflected-transmitted-absorbed-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule."

def generationRule : String := "Complete literal product of eight THERM-004 binary axes before target release."
def grammarBoundary : String := "Every positive finite THERM-004 carrier with complete condition, path and observation distinctions."

def candidates : List Candidate :=
  ([CarrierAxis.rejected,CarrierAxis.admitted]).flatMap fun carrierAxis =>
  ([RelationAxis.rejected,RelationAxis.admitted]).flatMap fun relationAxis =>
  ([PathAxis.rejected,PathAxis.admitted]).flatMap fun pathAxis =>
  ([ObservationAxis.rejected,ObservationAxis.admitted]).flatMap fun observationAxis =>
  ([RecordAxis.rejected,RecordAxis.admitted]).flatMap fun recordAxis =>
  ([ProvenanceAxis.rejected,ProvenanceAxis.admitted]).flatMap fun provenanceAxis =>
  ([GeneralityAxis.rejected,GeneralityAxis.admitted]).flatMap fun generalityAxis =>
  ([ExtensionAxis.rejected,ExtensionAxis.admitted]).map fun extensionAxis =>
  ⟨carrierAxis,relationAxis,pathAxis,observationAxis,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrierAxis relationAxis pathAxis observationAxis recordAxis provenanceAxis generalityAxis extensionAxis =>
    have hcarrierAxis : carrierAxis ∈ [CarrierAxis.rejected,CarrierAxis.admitted] := by
      cases carrierAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelationAxis : relationAxis ∈ [RelationAxis.rejected,RelationAxis.admitted] := by
      cases relationAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpathAxis : pathAxis ∈ [PathAxis.rejected,PathAxis.admitted] := by
      cases pathAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hobservationAxis : observationAxis ∈ [ObservationAxis.rejected,ObservationAxis.admitted] := by
      cases observationAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecordAxis : recordAxis ∈ [RecordAxis.rejected,RecordAxis.admitted] := by
      cases recordAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hprovenanceAxis : provenanceAxis ∈ [ProvenanceAxis.rejected,ProvenanceAxis.admitted] := by
      cases provenanceAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hgeneralityAxis : generalityAxis ∈ [GeneralityAxis.rejected,GeneralityAxis.admitted] := by
      cases generalityAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextensionAxis : extensionAxis ∈ [ExtensionAxis.rejected,ExtensionAxis.admitted] := by
      cases extensionAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrierAxis _ hcarrierAxis
    apply CommonRefinement.memFlatMap _ _ relationAxis _ hrelationAxis
    apply CommonRefinement.memFlatMap _ _ pathAxis _ hpathAxis
    apply CommonRefinement.memFlatMap _ _ observationAxis _ hobservationAxis
    apply CommonRefinement.memFlatMap _ _ recordAxis _ hrecordAxis
    apply CommonRefinement.memFlatMap _ _ provenanceAxis _ hprovenanceAxis
    apply CommonRefinement.memFlatMap _ _ generalityAxis _ hgeneralityAxis
    exact Count.TraceDerivation.memMap _ extensionAxis _ hextensionAxis

theorem sourceDecisionBlock0000 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0001 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0010 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0011 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0100 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0101 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0110 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0111 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1000 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1001 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1010 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1011 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1100 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1101 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1110 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1111 (recordAxis : RecordAxis) (provenanceAxis : ProvenanceAxis) (generalityAxis : GeneralityAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩ := by
 cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrierAxis relationAxis pathAxis observationAxis recordAxis provenanceAxis generalityAxis extensionAxis =>
  cases carrierAxis <;> cases relationAxis <;> cases pathAxis <;> cases observationAxis
  · exact sourceDecisionBlock0000 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock0001 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock0010 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock0011 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock0100 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock0101 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock0110 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock0111 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock1000 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock1001 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock1010 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock1011 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock1100 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock1101 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock1110 recordAxis provenanceAxis generalityAxis extensionAxis
  · exact sourceDecisionBlock1111 recordAxis provenanceAxis generalityAxis extensionAxis

theorem carrierAxisCriterion (value : CarrierAxis) : SFT.Host.Text.equal (carrierAxisName value) "complete-positive-thermal-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationAxisCriterion (value : RelationAxis) : SFT.Host.Text.equal (relationAxisName value) "spectral-directional-incident-reflected-transmitted-absorbed-partition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pathAxisCriterion (value : PathAxis) : SFT.Host.Text.equal (pathAxisName value) "complete-interface-scattering-phase-cycle-path" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationAxisCriterion (value : ObservationAxis) : SFT.Host.Text.equal (observationAxisName value) "specimen-method-temperature-scale-uncertainty-held" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordAxisCriterion (value : RecordAxis) : SFT.Host.Text.equal (recordAxisName value) "complete-state-transition-resource-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem provenanceAxisCriterion (value : ProvenanceAxis) : SFT.Host.Text.equal (provenanceAxisName value) "root-bound-forward-forcing" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem generalityAxisCriterion (value : GeneralityAxis) : SFT.Host.Text.equal (generalityAxisName value) "positive-finite-successor-closure" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionAxisCriterion (value : ExtensionAxis) : SFT.Host.Text.equal (extensionAxisName value) "no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierAxisCriterion, relationAxisCriterion, pathAxisCriterion, observationAxisCriterion, recordAxisCriterion, provenanceAxisCriterion, generalityAxisCriterion, extensionAxisCriterion]
  cases c with
  | mk carrierAxis relationAxis pathAxis observationAxis recordAxis provenanceAxis generalityAxis extensionAxis =>
    cases carrierAxis <;> cases relationAxis <;> cases pathAxis <;> cases observationAxis <;> cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrierAxis = .admitted ∧ c.relationAxis = .admitted ∧ c.pathAxis = .admitted ∧ c.observationAxis = .admitted ∧ c.recordAxis = .admitted ∧ c.provenanceAxis = .admitted ∧ c.generalityAxis = .admitted ∧ c.extensionAxis = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrierAxis relationAxis pathAxis observationAxis recordAxis provenanceAxis generalityAxis extensionAxis =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem carrierAxis_rejected_rejected (c : Candidate) (h : c.carrierAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.carrierAxis eq
    rw [h] at field
    cases field

theorem relationAxis_rejected_rejected (c : Candidate) (h : c.relationAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.relationAxis eq
    rw [h] at field
    cases field

theorem pathAxis_rejected_rejected (c : Candidate) (h : c.pathAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.pathAxis eq
    rw [h] at field
    cases field

theorem observationAxis_rejected_rejected (c : Candidate) (h : c.observationAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.observationAxis eq
    rw [h] at field
    cases field

theorem recordAxis_rejected_rejected (c : Candidate) (h : c.recordAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.recordAxis eq
    rw [h] at field
    cases field

theorem provenanceAxis_rejected_rejected (c : Candidate) (h : c.provenanceAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.provenanceAxis eq
    rw [h] at field
    cases field

theorem generalityAxis_rejected_rejected (c : Candidate) (h : c.generalityAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.generalityAxis eq
    rw [h] at field
    cases field

theorem extensionAxis_rejected_rejected (c : Candidate) (h : c.extensionAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extensionAxis eq
    rw [h] at field
    cases field

end SFT.Materials.ThermRadiativeTransportEntryGrammar
