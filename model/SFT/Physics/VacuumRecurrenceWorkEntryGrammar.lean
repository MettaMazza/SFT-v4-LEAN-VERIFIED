import SFT.Historical.Vacuum
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.VacuumRecurrenceWorkEntryGrammar
open SFT.Foundation
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

inductive AxisSource where
  | rejected | admitted

def axisSourceName : AxisSource → String
  | .rejected => "unrecorded-external-source"
  | .admitted => "admitted-Fold-recurrence"

inductive AxisOutward where
  | rejected | admitted

def axisOutwardName : AxisOutward → String
  | .rejected => "work-only-without-residual"
  | .admitted => "half-equals-third-plus-sixth"

inductive AxisReturn where
  | rejected | admitted

def axisReturnName : AxisReturn → String
  | .rejected => "repay-first-work-directly"
  | .admitted => "Fold-third-to-two-thirds-then-take-half"

inductive AxisOutputs where
  | rejected | admitted

def axisOutputsName : AxisOutputs → String
  | .rejected => "merge-or-discard-one-leg"
  | .admitted => "two-distinct-positive-sixths"

inductive AxisSubsystem where
  | rejected | admitted

def axisSubsystemName : AxisSubsystem → String
  | .rejected => "vacuum-state-left-open"
  | .admitted => "vacuum-half-One-restored"

inductive AxisRecord where
  | rejected | admitted

def axisRecordName : AxisRecord → String
  | .rejected => "outcome-only-record"
  | .admitted => "complete-source-transition-output-record"

inductive AxisRepetition where
  | rejected | admitted

def axisRepetitionName : AxisRepetition → String
  | .rejected => "completed-infinite-total"
  | .admitted => "every-positive-finite-cycle-count"

inductive AxisExtension where
  | rejected | admitted

def axisExtensionName : AxisExtension → String
  | .rejected => "free-extra-rule"
  | .admitted => "no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  axisSource : AxisSource
  axisOutward : AxisOutward
  axisReturn : AxisReturn
  axisOutputs : AxisOutputs
  axisSubsystem : AxisSubsystem
  axisRecord : AxisRecord
  axisRepetition : AxisRepetition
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


def sourceFields (c : Candidate) : List String := [axisSourceName c.axisSource, axisOutwardName c.axisOutward, axisReturnName c.axisReturn, axisOutputsName c.axisOutputs, axisSubsystemName c.axisSubsystem, axisRecordName c.axisRecord, axisRepetitionName c.axisRepetition, axisExtensionName c.axisExtension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "source=" (axisSourceName c.axisSource), SFT.Host.Text.append "outward=" (axisOutwardName c.axisOutward), SFT.Host.Text.append "return=" (axisReturnName c.axisReturn), SFT.Host.Text.append "outputs=" (axisOutputsName c.axisOutputs), SFT.Host.Text.append "subsystem=" (axisSubsystemName c.axisSubsystem), SFT.Host.Text.append "record=" (axisRecordName c.axisRecord), SFT.Host.Text.append "repetition=" (axisRepetitionName c.axisRepetition), SFT.Host.Text.append "extension=" (axisExtensionName c.axisExtension)]
def survivorId : String := "admitted-Fold-recurrence__half-equals-third-plus-sixth__Fold-third-to-two-thirds-then-take-half__two-distinct-positive-sixths__vacuum-half-One-restored__complete-source-transition-output-record__every-positive-finite-cycle-count__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (axisSourceName c.axisSource) "admitted-Fold-recurrence" &&
  SFT.Host.Text.equal (axisOutwardName c.axisOutward) "half-equals-third-plus-sixth" &&
  SFT.Host.Text.equal (axisReturnName c.axisReturn) "Fold-third-to-two-thirds-then-take-half" &&
  SFT.Host.Text.equal (axisOutputsName c.axisOutputs) "two-distinct-positive-sixths" &&
  SFT.Host.Text.equal (axisSubsystemName c.axisSubsystem) "vacuum-half-One-restored" &&
  SFT.Host.Text.equal (axisRecordName c.axisRecord) "complete-source-transition-output-record" &&
  SFT.Host.Text.equal (axisRepetitionName c.axisRepetition) "every-positive-finite-cycle-count" &&
  SFT.Host.Text.equal (axisExtensionName c.axisExtension) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (axisSourceName c.axisSource) "unrecorded-external-source" then "An unnamed source cannot close a conservation ledger." else
  if SFT.Host.Text.equal (axisOutwardName c.axisOutward) "work-only-without-residual" then "Omitting the residual carrier prevents reconstruction." else
  if SFT.Host.Text.equal (axisReturnName c.axisReturn) "repay-first-work-directly" then "Direct repayment is the already admitted narrower route and does not enumerate Fold recurrence." else
  if SFT.Host.Text.equal (axisOutputsName c.axisOutputs) "merge-or-discard-one-leg" then "Discarding either leg changes the complete cycle." else
  if SFT.Host.Text.equal (axisSubsystemName c.axisSubsystem) "vacuum-state-left-open" then "An open final vacuum state is not cyclic." else
  if SFT.Host.Text.equal (axisRecordName c.axisRecord) "outcome-only-record" then "An outcome-only record hides the Fold act and transfer boundary." else
  if SFT.Host.Text.equal (axisRepetitionName c.axisRepetition) "completed-infinite-total" then "A completed infinity is outside the admitted finite grammar." else
  if SFT.Host.Text.equal (axisExtensionName c.axisExtension) "free-extra-rule" then "An added selector is a free parameter." else
  "The exact Fold-sourced cycle is 1/2 -> 1/3 + work 1/6; Fold(1/3) -> 2/3; 2/3 -> 1/2 + work 1/6. The local vacuum carrier returns to 1/2 while two distinct positive 1/6 work carriers, jointly 1/3, remain. Every positive finite repetition retains one such work pair per cycle. This is a Fold-recurrence source ledger, not creation from numerical nothing and not yet a measured apparatus-power claim."

def generationRule : String := "Generate the complete eight-axis product of source, outward split, restoration route, retained outputs, cyclic subsystem, record, finite repetition and extension forms."
def grammarBoundary : String := "The exact positive half-One, one-third, two-thirds and one-sixth carriers; the complete one-third Fold recurrence; both work outputs; every positive finite repetition count; and all 256 registered structural alternatives."

def candidates : List Candidate :=
  ([AxisSource.rejected,AxisSource.admitted]).flatMap fun axisSource =>
  ([AxisOutward.rejected,AxisOutward.admitted]).flatMap fun axisOutward =>
  ([AxisReturn.rejected,AxisReturn.admitted]).flatMap fun axisReturn =>
  ([AxisOutputs.rejected,AxisOutputs.admitted]).flatMap fun axisOutputs =>
  ([AxisSubsystem.rejected,AxisSubsystem.admitted]).flatMap fun axisSubsystem =>
  ([AxisRecord.rejected,AxisRecord.admitted]).flatMap fun axisRecord =>
  ([AxisRepetition.rejected,AxisRepetition.admitted]).flatMap fun axisRepetition =>
  ([AxisExtension.rejected,AxisExtension.admitted]).map fun axisExtension =>
  ⟨axisSource,axisOutward,axisReturn,axisOutputs,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk axisSource axisOutward axisReturn axisOutputs axisSubsystem axisRecord axisRepetition axisExtension =>
    have haxisSource : axisSource ∈ [AxisSource.rejected,AxisSource.admitted] := by
      cases axisSource <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisOutward : axisOutward ∈ [AxisOutward.rejected,AxisOutward.admitted] := by
      cases axisOutward <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisReturn : axisReturn ∈ [AxisReturn.rejected,AxisReturn.admitted] := by
      cases axisReturn <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisOutputs : axisOutputs ∈ [AxisOutputs.rejected,AxisOutputs.admitted] := by
      cases axisOutputs <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisSubsystem : axisSubsystem ∈ [AxisSubsystem.rejected,AxisSubsystem.admitted] := by
      cases axisSubsystem <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisRecord : axisRecord ∈ [AxisRecord.rejected,AxisRecord.admitted] := by
      cases axisRecord <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisRepetition : axisRepetition ∈ [AxisRepetition.rejected,AxisRepetition.admitted] := by
      cases axisRepetition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxisExtension : axisExtension ∈ [AxisExtension.rejected,AxisExtension.admitted] := by
      cases axisExtension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ axisSource _ haxisSource
    apply CommonRefinement.memFlatMap _ _ axisOutward _ haxisOutward
    apply CommonRefinement.memFlatMap _ _ axisReturn _ haxisReturn
    apply CommonRefinement.memFlatMap _ _ axisOutputs _ haxisOutputs
    apply CommonRefinement.memFlatMap _ _ axisSubsystem _ haxisSubsystem
    apply CommonRefinement.memFlatMap _ _ axisRecord _ haxisRecord
    apply CommonRefinement.memFlatMap _ _ axisRepetition _ haxisRepetition
    exact Count.TraceDerivation.memMap _ axisExtension _ haxisExtension

theorem sourceDecisionBlock0000 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0001 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0010 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0011 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0100 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0101 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0110 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock0111 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1000 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1001 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1010 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1011 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1100 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1101 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1110 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionBlock1111 (axisSubsystem : AxisSubsystem) (axisRecord : AxisRecord) (axisRepetition : AxisRepetition) (axisExtension : AxisExtension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,axisSubsystem,axisRecord,axisRepetition,axisExtension⟩ := by
 cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk axisSource axisOutward axisReturn axisOutputs axisSubsystem axisRecord axisRepetition axisExtension =>
  cases axisSource <;> cases axisOutward <;> cases axisReturn <;> cases axisOutputs
  · exact sourceDecisionBlock0000 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock0001 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock0010 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock0011 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock0100 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock0101 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock0110 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock0111 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock1000 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock1001 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock1010 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock1011 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock1100 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock1101 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock1110 axisSubsystem axisRecord axisRepetition axisExtension
  · exact sourceDecisionBlock1111 axisSubsystem axisRecord axisRepetition axisExtension

theorem axisSourceCriterion (value : AxisSource) : SFT.Host.Text.equal (axisSourceName value) "admitted-Fold-recurrence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisOutwardCriterion (value : AxisOutward) : SFT.Host.Text.equal (axisOutwardName value) "half-equals-third-plus-sixth" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisReturnCriterion (value : AxisReturn) : SFT.Host.Text.equal (axisReturnName value) "Fold-third-to-two-thirds-then-take-half" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisOutputsCriterion (value : AxisOutputs) : SFT.Host.Text.equal (axisOutputsName value) "two-distinct-positive-sixths" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisSubsystemCriterion (value : AxisSubsystem) : SFT.Host.Text.equal (axisSubsystemName value) "vacuum-half-One-restored" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisRecordCriterion (value : AxisRecord) : SFT.Host.Text.equal (axisRecordName value) "complete-source-transition-output-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisRepetitionCriterion (value : AxisRepetition) : SFT.Host.Text.equal (axisRepetitionName value) "every-positive-finite-cycle-count" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem axisExtensionCriterion (value : AxisExtension) : SFT.Host.Text.equal (axisExtensionName value) "no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [axisSourceCriterion, axisOutwardCriterion, axisReturnCriterion, axisOutputsCriterion, axisSubsystemCriterion, axisRecordCriterion, axisRepetitionCriterion, axisExtensionCriterion]
  cases c with
  | mk axisSource axisOutward axisReturn axisOutputs axisSubsystem axisRecord axisRepetition axisExtension =>
    cases axisSource <;> cases axisOutward <;> cases axisReturn <;> cases axisOutputs <;> cases axisSubsystem <;> cases axisRecord <;> cases axisRepetition <;> cases axisExtension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.axisSource = .admitted ∧ c.axisOutward = .admitted ∧ c.axisReturn = .admitted ∧ c.axisOutputs = .admitted ∧ c.axisSubsystem = .admitted ∧ c.axisRecord = .admitted ∧ c.axisRepetition = .admitted ∧ c.axisExtension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk axisSource axisOutward axisReturn axisOutputs axisSubsystem axisRecord axisRepetition axisExtension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem axisSource_rejected_rejected (c : Candidate) (h : c.axisSource = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisSource eq
    rw [h] at field
    cases field

theorem axisOutward_rejected_rejected (c : Candidate) (h : c.axisOutward = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisOutward eq
    rw [h] at field
    cases field

theorem axisReturn_rejected_rejected (c : Candidate) (h : c.axisReturn = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisReturn eq
    rw [h] at field
    cases field

theorem axisOutputs_rejected_rejected (c : Candidate) (h : c.axisOutputs = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisOutputs eq
    rw [h] at field
    cases field

theorem axisSubsystem_rejected_rejected (c : Candidate) (h : c.axisSubsystem = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisSubsystem eq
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

theorem axisRepetition_rejected_rejected (c : Candidate) (h : c.axisRepetition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axisRepetition eq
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

end SFT.Physics.VacuumRecurrenceWorkEntryGrammar
