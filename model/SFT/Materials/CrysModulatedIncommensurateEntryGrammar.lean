import SFT.Materials.CrysModulatedIncommensurate
import SFT.Foundation.CommonRefinement
namespace SFT.Materials.CrysModulatedIncommensurateEntryGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive CarrierAxis where
  | rejected | admitted

def carrierAxisName : CarrierAxis → String
  | .rejected => "answer-only-or-erased-carrier"
  | .admitted => "complete-positive-material-carrier"

inductive RelationAxis where
  | rejected | admitted

def relationAxisName : RelationAxis → String
  | .rejected => "imported-continuum-or-fitted-relation"
  | .admitted => "independent-modulation-successor-and-compound-index-ledger"

inductive OrganizationAxis where
  | rejected | admitted

def organizationAxisName : OrganizationAxis → String
  | .rejected => "average-structure-only"
  | .admitted => "complete-local-and-reciprocal-organization"

inductive ObservationAxis where
  | rejected | admitted

def observationAxisName : ObservationAxis → String
  | .rejected => "method-condition-boundary-erased"
  | .admitted => "probe-condition-scale-and-uncertainty-held"

inductive RecordAxis where
  | rejected | admitted

def recordAxisName : RecordAxis → String
  | .rejected => "headline-value-only"
  | .admitted => "complete-state-transition-resource-trace"

inductive ProvenanceAxis where
  | rejected | admitted

def provenanceAxisName : ProvenanceAxis → String
  | .rejected => "authority-measurement-or-prior-model"
  | .admitted => "root-bound-forward-forcing"

inductive GeneralityAxis where
  | rejected | admitted

def generalityAxisName : GeneralityAxis → String
  | .rejected => "selected-example-or-finite-lookup"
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
  organizationAxis : OrganizationAxis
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


def sourceFields (c : Candidate) : List String := [carrierAxisName c.carrierAxis, relationAxisName c.relationAxis, organizationAxisName c.organizationAxis, observationAxisName c.observationAxis, recordAxisName c.recordAxis, provenanceAxisName c.provenanceAxis, generalityAxisName c.generalityAxis, extensionAxisName c.extensionAxis]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierAxisName c.carrierAxis), SFT.Host.Text.append "relation=" (relationAxisName c.relationAxis), SFT.Host.Text.append "organization=" (organizationAxisName c.organizationAxis), SFT.Host.Text.append "observation=" (observationAxisName c.observationAxis), SFT.Host.Text.append "record=" (recordAxisName c.recordAxis), SFT.Host.Text.append "provenance=" (provenanceAxisName c.provenanceAxis), SFT.Host.Text.append "generality=" (generalityAxisName c.generalityAxis), SFT.Host.Text.append "extension=" (extensionAxisName c.extensionAxis)]
def survivorId : String := "complete-positive-material-carrier__independent-modulation-successor-and-compound-index-ledger__complete-local-and-reciprocal-organization__probe-condition-scale-and-uncertainty-held__complete-state-transition-resource-trace__root-bound-forward-forcing__positive-finite-successor-closure__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierAxisName c.carrierAxis) "complete-positive-material-carrier" &&
  SFT.Host.Text.equal (relationAxisName c.relationAxis) "independent-modulation-successor-and-compound-index-ledger" &&
  SFT.Host.Text.equal (organizationAxisName c.organizationAxis) "complete-local-and-reciprocal-organization" &&
  SFT.Host.Text.equal (observationAxisName c.observationAxis) "probe-condition-scale-and-uncertainty-held" &&
  SFT.Host.Text.equal (recordAxisName c.recordAxis) "complete-state-transition-resource-trace" &&
  SFT.Host.Text.equal (provenanceAxisName c.provenanceAxis) "root-bound-forward-forcing" &&
  SFT.Host.Text.equal (generalityAxisName c.generalityAxis) "positive-finite-successor-closure" &&
  SFT.Host.Text.equal (extensionAxisName c.extensionAxis) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (carrierAxisName c.carrierAxis) "answer-only-or-erased-carrier" then "An answer without its specimen and constituent carrier cannot be reconstructed." else
  if SFT.Host.Text.equal (relationAxisName c.relationAxis) "imported-continuum-or-fitted-relation" then "An imported equation or fitted target relation does not follow from Fold structure." else
  if SFT.Host.Text.equal (organizationAxisName c.organizationAxis) "average-structure-only" then "Averages merge phase, disorder and domain distinctions required by the claim." else
  if SFT.Host.Text.equal (observationAxisName c.observationAxis) "method-condition-boundary-erased" then "An unrecorded probe, condition or scale cannot identify the observation." else
  if SFT.Host.Text.equal (recordAxisName c.recordAxis) "headline-value-only" then "A headline cannot reproduce the state transition or eliminated alternatives." else
  if SFT.Host.Text.equal (provenanceAxisName c.provenanceAxis) "authority-measurement-or-prior-model" then "Authority and target data can test but cannot select a Fold law." else
  if SFT.Host.Text.equal (generalityAxisName c.generalityAxis) "selected-example-or-finite-lookup" then "A favourable instance has no successor certificate." else
  if SFT.Host.Text.equal (extensionAxisName c.extensionAxis) "free-fit-exception-or-extra-rule" then "A free choice can manufacture the target answer." else
  "CRYS-007 uniquely retains independent-modulation-successor-and-compound-index-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule."

def generationRule : String := "Generate the complete literal product of the eight registered CRYS-007 preservation axes before external target release."
def grammarBoundary : String := "Every positive finite generated material carrier in CRYS-007, retaining its exact local, reciprocal, specimen, method, condition, uncertainty and proof-trace distinctions."

def candidates : List Candidate :=
  ([CarrierAxis.rejected,CarrierAxis.admitted]).flatMap fun carrierAxis =>
  ([RelationAxis.rejected,RelationAxis.admitted]).flatMap fun relationAxis =>
  ([OrganizationAxis.rejected,OrganizationAxis.admitted]).flatMap fun organizationAxis =>
  ([ObservationAxis.rejected,ObservationAxis.admitted]).flatMap fun observationAxis =>
  ([RecordAxis.rejected,RecordAxis.admitted]).flatMap fun recordAxis =>
  ([ProvenanceAxis.rejected,ProvenanceAxis.admitted]).flatMap fun provenanceAxis =>
  ([GeneralityAxis.rejected,GeneralityAxis.admitted]).flatMap fun generalityAxis =>
  ([ExtensionAxis.rejected,ExtensionAxis.admitted]).map fun extensionAxis =>
  ⟨carrierAxis,relationAxis,organizationAxis,observationAxis,recordAxis,provenanceAxis,generalityAxis,extensionAxis⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrierAxis relationAxis organizationAxis observationAxis recordAxis provenanceAxis generalityAxis extensionAxis =>
    have hcarrierAxis : carrierAxis ∈ [CarrierAxis.rejected,CarrierAxis.admitted] := by
      cases carrierAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelationAxis : relationAxis ∈ [RelationAxis.rejected,RelationAxis.admitted] := by
      cases relationAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horganizationAxis : organizationAxis ∈ [OrganizationAxis.rejected,OrganizationAxis.admitted] := by
      cases organizationAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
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
    apply CommonRefinement.memFlatMap _ _ organizationAxis _ horganizationAxis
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
 | mk carrierAxis relationAxis organizationAxis observationAxis recordAxis provenanceAxis generalityAxis extensionAxis =>
  cases carrierAxis <;> cases relationAxis <;> cases organizationAxis <;> cases observationAxis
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

theorem carrierAxisCriterion (value : CarrierAxis) : SFT.Host.Text.equal (carrierAxisName value) "complete-positive-material-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationAxisCriterion (value : RelationAxis) : SFT.Host.Text.equal (relationAxisName value) "independent-modulation-successor-and-compound-index-ledger" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem organizationAxisCriterion (value : OrganizationAxis) : SFT.Host.Text.equal (organizationAxisName value) "complete-local-and-reciprocal-organization" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationAxisCriterion (value : ObservationAxis) : SFT.Host.Text.equal (observationAxisName value) "probe-condition-scale-and-uncertainty-held" = (match value with | .rejected => false | .admitted => true) := by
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
  rw [carrierAxisCriterion, relationAxisCriterion, organizationAxisCriterion, observationAxisCriterion, recordAxisCriterion, provenanceAxisCriterion, generalityAxisCriterion, extensionAxisCriterion]
  cases c with
  | mk carrierAxis relationAxis organizationAxis observationAxis recordAxis provenanceAxis generalityAxis extensionAxis =>
    cases carrierAxis <;> cases relationAxis <;> cases organizationAxis <;> cases observationAxis <;> cases recordAxis <;> cases provenanceAxis <;> cases generalityAxis <;> cases extensionAxis
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrierAxis = .admitted ∧ c.relationAxis = .admitted ∧ c.organizationAxis = .admitted ∧ c.observationAxis = .admitted ∧ c.recordAxis = .admitted ∧ c.provenanceAxis = .admitted ∧ c.generalityAxis = .admitted ∧ c.extensionAxis = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrierAxis relationAxis organizationAxis observationAxis recordAxis provenanceAxis generalityAxis extensionAxis =>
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

theorem organizationAxis_rejected_rejected (c : Candidate) (h : c.organizationAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.organizationAxis eq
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

end SFT.Materials.CrysModulatedIncommensurateEntryGrammar
