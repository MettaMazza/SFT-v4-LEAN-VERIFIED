import SFT.Historical.Vacuum
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.VacuumRecurrenceBoundaryEntryGrammar
open SFT.Foundation
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

inductive AxisBoundary where
  | rejected | admitted

def axisBoundaryName : AxisBoundary → String
  | .rejected => "globally-identical-state-with-retained-output"
  | .admitted => "restored-cyclic-subsystem-with-explicit-outputs"

inductive AxisSource where
  | rejected | admitted

def axisSourceName : AxisSource → String
  | .rejected => "source-free-as-source-absent"
  | .admitted => "Fold-recurrence-source-recorded"

inductive AxisApparatus where
  | rejected | admitted

def axisApparatusName : AxisApparatus → String
  | .rejected => "unmodelled-device-efficiency"
  | .admitted => "repeatable-controller-configuration"

inductive AxisInformation where
  | rejected | admitted

def axisInformationName : AxisInformation → String
  | .rejected => "erase-all-records-for-free"
  | .admitted => "append-audit-output-and-reset-controller-phase"

inductive AxisConservation where
  | rejected | admitted

def axisConservationName : AxisConservation → String
  | .rejected => "unrecorded-net-support"
  | .admitted => "source-state-and-all-outputs-held"

inductive AxisReconciliation where
  | rejected | admitted

def axisReconciliationName : AxisReconciliation → String
  | .rejected => "rewrite-direct-repayment-result"
  | .admitted => "preserve-narrow-result-add-broader-route"

inductive AxisMeasurement where
  | rejected | admitted

def axisMeasurementName : AxisMeasurement → String
  | .rejected => "declare-measured-device-power"
  | .admitted => "formal-cycle-plus-open-apparatus-test"

inductive AxisExtension where
  | rejected | admitted

def axisExtensionName : AxisExtension → String
  | .rejected => "free-extra-rule"
  | .admitted => "no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  axisBoundary : AxisBoundary
  axisSource : AxisSource
  axisApparatus : AxisApparatus
  axisInformation : AxisInformation
  axisConservation : AxisConservation
  axisReconciliation : AxisReconciliation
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


def sourceFields (c : Candidate) : List String := [axisBoundaryName c.axisBoundary, axisSourceName c.axisSource, axisApparatusName c.axisApparatus, axisInformationName c.axisInformation, axisConservationName c.axisConservation, axisReconciliationName c.axisReconciliation, axisMeasurementName c.axisMeasurement, axisExtensionName c.axisExtension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "boundary=" (axisBoundaryName c.axisBoundary), SFT.Host.Text.append "source=" (axisSourceName c.axisSource), SFT.Host.Text.append "apparatus=" (axisApparatusName c.axisApparatus), SFT.Host.Text.append "information=" (axisInformationName c.axisInformation), SFT.Host.Text.append "conservation=" (axisConservationName c.axisConservation), SFT.Host.Text.append "reconciliation=" (axisReconciliationName c.axisReconciliation), SFT.Host.Text.append "measurement=" (axisMeasurementName c.axisMeasurement), SFT.Host.Text.append "extension=" (axisExtensionName c.axisExtension)]
def survivorId : String := "restored-cyclic-subsystem-with-explicit-outputs__Fold-recurrence-source-recorded__repeatable-controller-configuration__append-audit-output-and-reset-controller-phase__source-state-and-all-outputs-held__preserve-narrow-result-add-broader-route__formal-cycle-plus-open-apparatus-test__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (axisBoundaryName c.axisBoundary) "restored-cyclic-subsystem-with-explicit-outputs" &&
  SFT.Host.Text.equal (axisSourceName c.axisSource) "Fold-recurrence-source-recorded" &&
  SFT.Host.Text.equal (axisApparatusName c.axisApparatus) "repeatable-controller-configuration" &&
  SFT.Host.Text.equal (axisInformationName c.axisInformation) "append-audit-output-and-reset-controller-phase" &&
  SFT.Host.Text.equal (axisConservationName c.axisConservation) "source-state-and-all-outputs-held" &&
  SFT.Host.Text.equal (axisReconciliationName c.axisReconciliation) "preserve-narrow-result-add-broader-route" &&
  SFT.Host.Text.equal (axisMeasurementName c.axisMeasurement) "formal-cycle-plus-open-apparatus-test" &&
  SFT.Host.Text.equal (axisExtensionName c.axisExtension) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (axisBoundaryName c.axisBoundary) "globally-identical-state-with-retained-output" then "A global state cannot be identical while new output carriers remain." else
  if SFT.Host.Text.equal (axisSourceName c.axisSource) "source-free-as-source-absent" then "Absence of a source record breaks conservation." else
  if SFT.Host.Text.equal (axisApparatusName c.axisApparatus) "unmodelled-device-efficiency" then "An unmeasured efficiency cannot enter a formal theorem." else
  if SFT.Host.Text.equal (axisInformationName c.axisInformation) "erase-all-records-for-free" then "Free erasure conflicts with the admitted information ledger." else
  if SFT.Host.Text.equal (axisConservationName c.axisConservation) "unrecorded-net-support" then "Unrecorded support is forbidden." else
  if SFT.Host.Text.equal (axisReconciliationName c.axisReconciliation) "rewrite-direct-repayment-result" then "An admitted receipt is immutable." else
  if SFT.Host.Text.equal (axisMeasurementName c.axisMeasurement) "declare-measured-device-power" then "No apparatus run is present in the formal package." else
  if SFT.Host.Text.equal (axisExtensionName c.axisExtension) "free-extra-rule" then "An unforced exception is a parameter." else
  "The recurrence-mediated cycle restores the cyclic subsystem consisting of the half-One vacuum carrier and repeatable controller configuration. It does not restore the global state: two positive one-sixth work carriers and an append-only audit carrier remain as outputs. The Fold recurrence is the named structural source. Thus SFT-PHYS-VACUUM-COMPLETE-CYCLE-LEDGER-003 remains correct for direct repayment or a globally returned state, while SFT-PHYS-VACUUM-FOLD-RECURRENCE-WORK-CYCLE-096 proves the omitted subsystem-restored output route. Apparatus losses, switching costs and dimensional power remain unmeasured empirical obligations."

def generationRule : String := "Generate the complete eight-axis product of cycle boundary, source, controller state, information custody, conservation ledger, predecessor reconciliation, measurement direction and extension forms."
def grammarBoundary : String := "Every exact carrier in the recurrence-mediated cycle; restored vacuum and controller configuration; retained work and audit outputs; the direct-repayment predecessor boundary; every positive finite repetition; and all 256 registered structural alternatives."

def candidates : List Candidate :=
  ([AxisBoundary.rejected,AxisBoundary.admitted]).flatMap fun axisBoundary =>
  ([AxisSource.rejected,AxisSource.admitted]).flatMap fun axisSource =>
  ([AxisApparatus.rejected,AxisApparatus.admitted]).flatMap fun axisApparatus =>
  ([AxisInformation.rejected,AxisInformation.admitted]).flatMap fun axisInformation =>
  ([AxisConservation.rejected,AxisConservation.admitted]).flatMap fun axisConservation =>
  ([AxisReconciliation.rejected,AxisReconciliation.admitted]).flatMap fun axisReconciliation =>
  ([AxisMeasurement.rejected,AxisMeasurement.admitted]).flatMap fun axisMeasurement =>
  ([AxisExtension.rejected,AxisExtension.admitted]).map fun axisExtension =>
  ⟨axisBoundary,axisSource,axisApparatus,axisInformation,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk axisBoundary axisSource axisApparatus axisInformation axisConservation axisReconciliation axisMeasurement axisExtension =>
    have haxisBoundary : axisBoundary ∈ [AxisBoundary.rejected,AxisBoundary.admitted] := by
      cases axisBoundary <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisSource : axisSource ∈ [AxisSource.rejected,AxisSource.admitted] := by
      cases axisSource <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisApparatus : axisApparatus ∈ [AxisApparatus.rejected,AxisApparatus.admitted] := by
      cases axisApparatus <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisInformation : axisInformation ∈ [AxisInformation.rejected,AxisInformation.admitted] := by
      cases axisInformation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisConservation : axisConservation ∈ [AxisConservation.rejected,AxisConservation.admitted] := by
      cases axisConservation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisReconciliation : axisReconciliation ∈ [AxisReconciliation.rejected,AxisReconciliation.admitted] := by
      cases axisReconciliation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisMeasurement : axisMeasurement ∈ [AxisMeasurement.rejected,AxisMeasurement.admitted] := by
      cases axisMeasurement <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisExtension : axisExtension ∈ [AxisExtension.rejected,AxisExtension.admitted] := by
      cases axisExtension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ axisBoundary _ haxisBoundary
    apply CommonRefinement.memFlatMap _ _ axisSource _ haxisSource
    apply CommonRefinement.memFlatMap _ _ axisApparatus _ haxisApparatus
    apply CommonRefinement.memFlatMap _ _ axisInformation _ haxisInformation
    apply CommonRefinement.memFlatMap _ _ axisConservation _ haxisConservation
    apply CommonRefinement.memFlatMap _ _ axisReconciliation _ haxisReconciliation
    apply CommonRefinement.memFlatMap _ _ axisMeasurement _ haxisMeasurement
    exact Count.TraceDerivation.memMap _ axisExtension _ haxisExtension

theorem sourceDecisionBlock0000 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0001 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0010 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0011 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0100 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0101 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0110 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0111 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1000 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1001 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1010 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1011 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1100 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1101 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1110 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1111 (axisConservation : AxisConservation) (axisReconciliation : AxisReconciliation) (axisMeasurement : AxisMeasurement) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,axisConservation,axisReconciliation,axisMeasurement,axisExtension⟩ := by
 cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk axisBoundary axisSource axisApparatus axisInformation axisConservation axisReconciliation axisMeasurement axisExtension =>
  cases axisBoundary <;> cases axisSource <;> cases axisApparatus <;> cases axisInformation
  · exact sourceDecisionBlock0000 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock0001 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock0010 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock0011 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock0100 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock0101 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock0110 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock0111 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock1000 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock1001 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock1010 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock1011 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock1100 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock1101 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock1110 axisConservation axisReconciliation axisMeasurement axisExtension
  · exact sourceDecisionBlock1111 axisConservation axisReconciliation axisMeasurement axisExtension

theorem axisBoundaryCriterion (value : AxisBoundary) : SFT.Host.Text.equal (axisBoundaryName value) "restored-cyclic-subsystem-with-explicit-outputs" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisSourceCriterion (value : AxisSource) : SFT.Host.Text.equal (axisSourceName value) "Fold-recurrence-source-recorded" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisApparatusCriterion (value : AxisApparatus) : SFT.Host.Text.equal (axisApparatusName value) "repeatable-controller-configuration" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisInformationCriterion (value : AxisInformation) : SFT.Host.Text.equal (axisInformationName value) "append-audit-output-and-reset-controller-phase" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisConservationCriterion (value : AxisConservation) : SFT.Host.Text.equal (axisConservationName value) "source-state-and-all-outputs-held" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisReconciliationCriterion (value : AxisReconciliation) : SFT.Host.Text.equal (axisReconciliationName value) "preserve-narrow-result-add-broader-route" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisMeasurementCriterion (value : AxisMeasurement) : SFT.Host.Text.equal (axisMeasurementName value) "formal-cycle-plus-open-apparatus-test" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisExtensionCriterion (value : AxisExtension) : SFT.Host.Text.equal (axisExtensionName value) "no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [axisBoundaryCriterion, axisSourceCriterion, axisApparatusCriterion, axisInformationCriterion, axisConservationCriterion, axisReconciliationCriterion, axisMeasurementCriterion, axisExtensionCriterion]
  cases c with
  | mk axisBoundary axisSource axisApparatus axisInformation axisConservation axisReconciliation axisMeasurement axisExtension =>
    cases axisBoundary <;> cases axisSource <;> cases axisApparatus <;> cases axisInformation <;> cases axisConservation <;> cases axisReconciliation <;> cases axisMeasurement <;> cases axisExtension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.axisBoundary = .admitted ∧ c.axisSource = .admitted ∧ c.axisApparatus = .admitted ∧ c.axisInformation = .admitted ∧ c.axisConservation = .admitted ∧ c.axisReconciliation = .admitted ∧ c.axisMeasurement = .admitted ∧ c.axisExtension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk axisBoundary axisSource axisApparatus axisInformation axisConservation axisReconciliation axisMeasurement axisExtension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem axisBoundary_rejected_rejected (c : Candidate) (h : c.axisBoundary = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisBoundary eq
    rw [h] at field
    cases field

theorem axisSource_rejected_rejected (c : Candidate) (h : c.axisSource = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisSource eq
    rw [h] at field
    cases field

theorem axisApparatus_rejected_rejected (c : Candidate) (h : c.axisApparatus = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisApparatus eq
    rw [h] at field
    cases field

theorem axisInformation_rejected_rejected (c : Candidate) (h : c.axisInformation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisInformation eq
    rw [h] at field
    cases field

theorem axisConservation_rejected_rejected (c : Candidate) (h : c.axisConservation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisConservation eq
    rw [h] at field
    cases field

theorem axisReconciliation_rejected_rejected (c : Candidate) (h : c.axisReconciliation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisReconciliation eq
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

end SFT.Physics.VacuumRecurrenceBoundaryEntryGrammar
