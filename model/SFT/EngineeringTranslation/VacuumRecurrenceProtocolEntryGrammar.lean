import SFT.Historical.Vacuum
import SFT.Foundation.CommonRefinement
namespace SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryGrammar
open SFT.Foundation
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

inductive AxisAuthority where
  | rejected | admitted

def axisAuthorityName : AxisAuthority → String
  | .rejected => "application-selected-law"
  | .admitted => "sealed-upstream-receipts"

inductive AxisRelation where
  | rejected | admitted

def axisRelationName : AxisRelation → String
  | .rejected => "informal-apparatus-sketch"
  | .admitted => "two-output-Fold-recurrence-complete-boundary-protocol"

inductive AxisRecord where
  | rejected | admitted

def axisRecordName : AxisRecord → String
  | .rejected => "reported-outcome-only"
  | .admitted => "complete-common-and-domain-record"

inductive AxisControls where
  | rejected | admitted

def axisControlsName : AxisControls → String
  | .rejected => "favourable-control-only"
  | .admitted => "complete-declared-control-family"

inductive AxisOutcomes where
  | rejected | admitted

def axisOutcomesName : AxisOutcomes → String
  | .rejected => "success-only"
  | .admitted => "favourable-adverse-absent-unresolved"

inductive AxisSafety where
  | rejected | admitted

def axisSafetyName : AxisSafety → String
  | .rejected => "continue-after-violation"
  | .admitted => "visible-halt-and-bounded-safe-state"

inductive AxisMeasurement where
  | rejected | admitted

def axisMeasurementName : AxisMeasurement → String
  | .rejected => "outcome-before-protocol-seal"
  | .admitted => "protocol-seal-before-outcome"

inductive AxisExtension where
  | rejected | admitted

def axisExtensionName : AxisExtension → String
  | .rejected => "implementation-exception"
  | .admitted => "no-law-rewrite"

set_option genInjectivity false in
structure Candidate where
  axisAuthority : AxisAuthority
  axisRelation : AxisRelation
  axisRecord : AxisRecord
  axisControls : AxisControls
  axisOutcomes : AxisOutcomes
  axisSafety : AxisSafety
  axisMeasurement : AxisMeasurement
  axisExtension : AxisExtension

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


def sourceFields (c : Candidate) : List String := [axisAuthorityName c.axisAuthority, axisRelationName c.axisRelation, axisRecordName c.axisRecord, axisControlsName c.axisControls, axisOutcomesName c.axisOutcomes, axisSafetyName c.axisSafety, axisMeasurementName c.axisMeasurement, axisExtensionName c.axisExtension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "authority=" (axisAuthorityName c.axisAuthority), SFT.Host.Text.append "relation=" (axisRelationName c.axisRelation), SFT.Host.Text.append "record=" (axisRecordName c.axisRecord), SFT.Host.Text.append "controls=" (axisControlsName c.axisControls), SFT.Host.Text.append "outcomes=" (axisOutcomesName c.axisOutcomes), SFT.Host.Text.append "safety=" (axisSafetyName c.axisSafety), SFT.Host.Text.append "measurement=" (axisMeasurementName c.axisMeasurement), SFT.Host.Text.append "extension=" (axisExtensionName c.axisExtension)]
def survivorId : String := "sealed-upstream-receipts__two-output-Fold-recurrence-complete-boundary-protocol__complete-common-and-domain-record__complete-declared-control-family__favourable-adverse-absent-unresolved__visible-halt-and-bounded-safe-state__protocol-seal-before-outcome__no-law-rewrite"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (axisAuthorityName c.axisAuthority) "sealed-upstream-receipts" &&
  SFT.Host.Text.equal (axisRelationName c.axisRelation) "two-output-Fold-recurrence-complete-boundary-protocol" &&
  SFT.Host.Text.equal (axisRecordName c.axisRecord) "complete-common-and-domain-record" &&
  SFT.Host.Text.equal (axisControlsName c.axisControls) "complete-declared-control-family" &&
  SFT.Host.Text.equal (axisOutcomesName c.axisOutcomes) "favourable-adverse-absent-unresolved" &&
  SFT.Host.Text.equal (axisSafetyName c.axisSafety) "visible-halt-and-bounded-safe-state" &&
  SFT.Host.Text.equal (axisMeasurementName c.axisMeasurement) "protocol-seal-before-outcome" &&
  SFT.Host.Text.equal (axisExtensionName c.axisExtension) "no-law-rewrite"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (axisAuthorityName c.axisAuthority) "application-selected-law" then "An application cannot select its scientific law." else
  if SFT.Host.Text.equal (axisRelationName c.axisRelation) "informal-apparatus-sketch" then "A sketch cannot force a reproducible test." else
  if SFT.Host.Text.equal (axisRecordName c.axisRecord) "reported-outcome-only" then "An outcome hides source, loss, uncertainty and failure." else
  if SFT.Host.Text.equal (axisControlsName c.axisControls) "favourable-control-only" then "Selective controls cannot expose confounds." else
  if SFT.Host.Text.equal (axisOutcomesName c.axisOutcomes) "success-only" then "Success-only retention is not empirical." else
  if SFT.Host.Text.equal (axisSafetyName c.axisSafety) "continue-after-violation" then "Continuing destroys the declared boundary." else
  if SFT.Host.Text.equal (axisMeasurementName c.axisMeasurement) "outcome-before-protocol-seal" then "Opening outcomes first permits fitting." else
  if SFT.Host.Text.equal (axisExtensionName c.axisExtension) "implementation-exception" then "An exception introduces an unforced choice." else
  "The protocol preregisters the half-One initial carrier, one-third residual, first one-sixth receiver, one-third to two-thirds Fold-recurrence proxy, second one-sixth receiver, returned half-One carrier, identical controller configuration, switching/coupling/loss ledgers and append-only audit output. It requires calorimetric, electrical, mechanical, thermal, electromagnetic and controller ledgers; eight adverse controls; and a visible halt for every open source, output, restoration, information, loss or safety boundary. No apparatus success, efficiency, net dimensional power or source-free experimental result is asserted before execution."

def generationRule : String := "Generate the complete eight-axis engineering protocol product for SFT-ENG-VACUUM-RECURRENCE-CYCLE-PROTOCOL-003, then reconstruct every source, state, output, control, loss, switching, audit and stop field independently."
def grammarBoundary : String := "Every apparatus translation of the sealed recurrence cycle, both work-output channels, the recurrent carrier transition, restored cyclic subsystem, controller and audit outputs, six independent ledgers, eight adverse controls, seven stop conditions, four result classes and all 256 registered protocol alternatives."

def candidates : List Candidate :=
  ([AxisAuthority.rejected,AxisAuthority.admitted]).flatMap fun axisAuthority =>
  ([AxisRelation.rejected,AxisRelation.admitted]).flatMap fun axisRelation =>
  ([AxisRecord.rejected,AxisRecord.admitted]).flatMap fun axisRecord =>
  ([AxisControls.rejected,AxisControls.admitted]).flatMap fun axisControls =>
  ([AxisOutcomes.rejected,AxisOutcomes.admitted]).flatMap fun axisOutcomes =>
  ([AxisSafety.rejected,AxisSafety.admitted]).flatMap fun axisSafety =>
  ([AxisMeasurement.rejected,AxisMeasurement.admitted]).flatMap fun axisMeasurement =>
  ([AxisExtension.rejected,AxisExtension.admitted]).map fun axisExtension =>
  ⟨axisAuthority,axisRelation,axisRecord,axisControls,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk axisAuthority axisRelation axisRecord axisControls axisOutcomes axisSafety axisMeasurement axisExtension =>
    have haxisAuthority : axisAuthority ∈ [AxisAuthority.rejected,AxisAuthority.admitted] := by
      cases axisAuthority <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisRelation : axisRelation ∈ [AxisRelation.rejected,AxisRelation.admitted] := by
      cases axisRelation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisRecord : axisRecord ∈ [AxisRecord.rejected,AxisRecord.admitted] := by
      cases axisRecord <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisControls : axisControls ∈ [AxisControls.rejected,AxisControls.admitted] := by
      cases axisControls <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisOutcomes : axisOutcomes ∈ [AxisOutcomes.rejected,AxisOutcomes.admitted] := by
      cases axisOutcomes <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisSafety : axisSafety ∈ [AxisSafety.rejected,AxisSafety.admitted] := by
      cases axisSafety <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisMeasurement : axisMeasurement ∈ [AxisMeasurement.rejected,AxisMeasurement.admitted] := by
      cases axisMeasurement <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisExtension : axisExtension ∈ [AxisExtension.rejected,AxisExtension.admitted] := by
      cases axisExtension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ axisAuthority _ haxisAuthority
    apply CommonRefinement.memFlatMap _ _ axisRelation _ haxisRelation
    apply CommonRefinement.memFlatMap _ _ axisRecord _ haxisRecord
    apply CommonRefinement.memFlatMap _ _ axisControls _ haxisControls
    apply CommonRefinement.memFlatMap _ _ axisOutcomes _ haxisOutcomes
    apply CommonRefinement.memFlatMap _ _ axisSafety _ haxisSafety
    apply CommonRefinement.memFlatMap _ _ axisMeasurement _ haxisMeasurement
    exact Count.TraceDerivation.memMap _ axisExtension _ haxisExtension

theorem sourceDecisionBlock0000 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0001 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0010 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0011 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0100 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0101 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0110 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0111 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1000 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1001 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1010 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1011 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1100 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1101 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1110 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1111 (axisOutcomes : AxisOutcomes) (axisSafety : AxisSafety) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,axisOutcomes,axisSafety,axisMeasurement,axisExtension⟩ := by
 cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk axisAuthority axisRelation axisRecord axisControls axisOutcomes axisSafety axisMeasurement axisExtension =>
  cases axisAuthority <;> cases axisRelation <;> cases axisRecord <;> cases axisControls
  · exact sourceDecisionBlock0000 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock0001 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock0010 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock0011 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock0100 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock0101 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock0110 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock0111 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock1000 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock1001 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock1010 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock1011 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock1100 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock1101 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock1110 axisOutcomes axisSafety axisMeasurement axisExtension
  · exact sourceDecisionBlock1111 axisOutcomes axisSafety axisMeasurement axisExtension

theorem axisAuthorityCriterion (value : AxisAuthority) : SFT.Host.Text.equal (axisAuthorityName value) "sealed-upstream-receipts" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisRelationCriterion (value : AxisRelation) : SFT.Host.Text.equal (axisRelationName value) "two-output-Fold-recurrence-complete-boundary-protocol" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisRecordCriterion (value : AxisRecord) : SFT.Host.Text.equal (axisRecordName value) "complete-common-and-domain-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisControlsCriterion (value : AxisControls) : SFT.Host.Text.equal (axisControlsName value) "complete-declared-control-family" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisOutcomesCriterion (value : AxisOutcomes) : SFT.Host.Text.equal (axisOutcomesName value) "favourable-adverse-absent-unresolved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisSafetyCriterion (value : AxisSafety) : SFT.Host.Text.equal (axisSafetyName value) "visible-halt-and-bounded-safe-state" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisMeasurementCriterion (value : AxisMeasurement) : SFT.Host.Text.equal (axisMeasurementName value) "protocol-seal-before-outcome" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisExtensionCriterion (value : AxisExtension) : SFT.Host.Text.equal (axisExtensionName value) "no-law-rewrite" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [axisAuthorityCriterion, axisRelationCriterion, axisRecordCriterion, axisControlsCriterion, axisOutcomesCriterion, axisSafetyCriterion, axisMeasurementCriterion, axisExtensionCriterion]
  cases c with
  | mk axisAuthority axisRelation axisRecord axisControls axisOutcomes axisSafety axisMeasurement axisExtension =>
    cases axisAuthority <;> cases axisRelation <;> cases axisRecord <;> cases axisControls <;> cases axisOutcomes <;> cases axisSafety <;> cases axisMeasurement <;> cases axisExtension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.axisAuthority = .admitted ∧ c.axisRelation = .admitted ∧ c.axisRecord = .admitted ∧ c.axisControls = .admitted ∧ c.axisOutcomes = .admitted ∧ c.axisSafety = .admitted ∧ c.axisMeasurement = .admitted ∧ c.axisExtension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk axisAuthority axisRelation axisRecord axisControls axisOutcomes axisSafety axisMeasurement axisExtension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem axisAuthority_rejected_rejected (c : Candidate) (h : c.axisAuthority = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisAuthority eq
    rw [h] at field
    cases field

theorem axisRelation_rejected_rejected (c : Candidate) (h : c.axisRelation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisRelation eq
    rw [h] at field
    cases field

theorem axisRecord_rejected_rejected (c : Candidate) (h : c.axisRecord = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisRecord eq
    rw [h] at field
    cases field

theorem axisControls_rejected_rejected (c : Candidate) (h : c.axisControls = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisControls eq
    rw [h] at field
    cases field

theorem axisOutcomes_rejected_rejected (c : Candidate) (h : c.axisOutcomes = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisOutcomes eq
    rw [h] at field
    cases field

theorem axisSafety_rejected_rejected (c : Candidate) (h : c.axisSafety = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisSafety eq
    rw [h] at field
    cases field

theorem axisMeasurement_rejected_rejected (c : Candidate) (h : c.axisMeasurement = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisMeasurement eq
    rw [h] at field
    cases field

theorem axisExtension_rejected_rejected (c : Candidate) (h : c.axisExtension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisExtension eq
    rw [h] at field
    cases field

end SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryGrammar
