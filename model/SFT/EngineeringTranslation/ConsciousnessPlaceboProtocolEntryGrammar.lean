import SFT.EngineeringTranslation.ConsciousnessPlaceboProtocol
import SFT.Foundation.CommonRefinement
namespace SFT.EngineeringTranslation.ConsciousnessPlaceboProtocolEntryGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Authority where
  | rejected | admitted

def authorityName : Authority → String
  | .rejected => "application-selected-law"
  | .admitted => "sealed-upstream-receipts"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "informal-apparatus-sketch"
  | .admitted => "ethics-bound-interior-objective-cross-binding-protocol"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "reported-outcome-only"
  | .admitted => "complete-common-and-domain-record"

inductive Controls where
  | rejected | admitted

def controlsName : Controls → String
  | .rejected => "favourable-control-only"
  | .admitted => "complete-declared-control-family"

inductive Outcomes where
  | rejected | admitted

def outcomesName : Outcomes → String
  | .rejected => "success-only"
  | .admitted => "favourable-adverse-absent-unresolved"

inductive Safety where
  | rejected | admitted

def safetyName : Safety → String
  | .rejected => "continue-after-violation"
  | .admitted => "visible-halt-and-bounded-safe-state"

inductive Measurement where
  | rejected | admitted

def measurementName : Measurement → String
  | .rejected => "outcome-before-protocol-seal"
  | .admitted => "protocol-seal-before-outcome"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "implementation-exception"
  | .admitted => "no-law-rewrite"

set_option genInjectivity false in
structure Candidate where
  authority : Authority
  relation : Relation
  record : Record
  controls : Controls
  outcomes : Outcomes
  safety : Safety
  measurement : Measurement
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


def sourceFields (c : Candidate) : List String := [authorityName c.authority, relationName c.relation, recordName c.record, controlsName c.controls, outcomesName c.outcomes, safetyName c.safety, measurementName c.measurement, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "authority=" (authorityName c.authority), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "controls=" (controlsName c.controls), SFT.Host.Text.append "outcomes=" (outcomesName c.outcomes), SFT.Host.Text.append "safety=" (safetyName c.safety), SFT.Host.Text.append "measurement=" (measurementName c.measurement), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "sealed-upstream-receipts__ethics-bound-interior-objective-cross-binding-protocol__complete-common-and-domain-record__complete-declared-control-family__favourable-adverse-absent-unresolved__visible-halt-and-bounded-safe-state__protocol-seal-before-outcome__no-law-rewrite"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (authorityName c.authority) "sealed-upstream-receipts" &&
  SFT.Host.Text.equal (relationName c.relation) "ethics-bound-interior-objective-cross-binding-protocol" &&
  SFT.Host.Text.equal (recordName c.record) "complete-common-and-domain-record" &&
  SFT.Host.Text.equal (controlsName c.controls) "complete-declared-control-family" &&
  SFT.Host.Text.equal (outcomesName c.outcomes) "favourable-adverse-absent-unresolved" &&
  SFT.Host.Text.equal (safetyName c.safety) "visible-halt-and-bounded-safe-state" &&
  SFT.Host.Text.equal (measurementName c.measurement) "protocol-seal-before-outcome" &&
  SFT.Host.Text.equal (extensionName c.extension) "no-law-rewrite"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (authorityName c.authority) "application-selected-law" then "An application cannot select its scientific law." else
  if SFT.Host.Text.equal (relationName c.relation) "informal-apparatus-sketch" then "A sketch cannot force a reproducible test." else
  if SFT.Host.Text.equal (recordName c.record) "reported-outcome-only" then "An outcome hides source, loss, uncertainty and failure." else
  if SFT.Host.Text.equal (controlsName c.controls) "favourable-control-only" then "Selective controls cannot expose confounds." else
  if SFT.Host.Text.equal (outcomesName c.outcomes) "success-only" then "Success-only retention is not empirical." else
  if SFT.Host.Text.equal (safetyName c.safety) "continue-after-violation" then "Continuing destroys the declared boundary." else
  if SFT.Host.Text.equal (measurementName c.measurement) "outcome-before-protocol-seal" then "Opening outcomes first permits fitting." else
  if SFT.Host.Text.equal (extensionName c.extension) "implementation-exception" then "An exception introduces an unforced choice." else
  "The protocol preregisters separate qualitative report, physiological and behavioural channels; directional and expectation controls; consent, withdrawal, privacy and adverse-event halts; and makes no experimental success claim before a lawful participant study."

def generationRule : String := "Generate the complete eight-axis append-only engineering protocol product for SFT-ENG-CONSCIOUSNESS-PLACEBO-CROSS-BINDING-PROTOCOL-002 and independently reconstruct its no-omission witness."
def grammarBoundary : String := "Every open, reproducible cross-binding and placebo/nocebo test represented by the named Consciousness and Medicine receipts, with human-participant ethics retained."

def candidates : List Candidate :=
  ([Authority.rejected,Authority.admitted]).flatMap fun authority =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Controls.rejected,Controls.admitted]).flatMap fun controls =>
  ([Outcomes.rejected,Outcomes.admitted]).flatMap fun outcomes =>
  ([Safety.rejected,Safety.admitted]).flatMap fun safety =>
  ([Measurement.rejected,Measurement.admitted]).flatMap fun measurement =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨authority,relation,record,controls,outcomes,safety,measurement,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk authority relation record controls outcomes safety measurement extension =>
    have hauthority : authority ∈ [Authority.rejected,Authority.admitted] := by
      cases authority <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcontrols : controls ∈ [Controls.rejected,Controls.admitted] := by
      cases controls <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have houtcomes : outcomes ∈ [Outcomes.rejected,Outcomes.admitted] := by
      cases outcomes <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsafety : safety ∈ [Safety.rejected,Safety.admitted] := by
      cases safety <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmeasurement : measurement ∈ [Measurement.rejected,Measurement.admitted] := by
      cases measurement <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ authority _ hauthority
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    apply CommonRefinement.memFlatMap _ _ controls _ hcontrols
    apply CommonRefinement.memFlatMap _ _ outcomes _ houtcomes
    apply CommonRefinement.memFlatMap _ _ safety _ hsafety
    apply CommonRefinement.memFlatMap _ _ measurement _ hmeasurement
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (outcomes : Outcomes) (safety : Safety) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,outcomes,safety,measurement,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,outcomes,safety,measurement,extension⟩ := by
 cases outcomes <;> cases safety <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk authority relation record controls outcomes safety measurement extension =>
  cases authority <;> cases relation <;> cases record <;> cases controls
  · exact sourceDecisionBlock0000 outcomes safety measurement extension
  · exact sourceDecisionBlock0001 outcomes safety measurement extension
  · exact sourceDecisionBlock0010 outcomes safety measurement extension
  · exact sourceDecisionBlock0011 outcomes safety measurement extension
  · exact sourceDecisionBlock0100 outcomes safety measurement extension
  · exact sourceDecisionBlock0101 outcomes safety measurement extension
  · exact sourceDecisionBlock0110 outcomes safety measurement extension
  · exact sourceDecisionBlock0111 outcomes safety measurement extension
  · exact sourceDecisionBlock1000 outcomes safety measurement extension
  · exact sourceDecisionBlock1001 outcomes safety measurement extension
  · exact sourceDecisionBlock1010 outcomes safety measurement extension
  · exact sourceDecisionBlock1011 outcomes safety measurement extension
  · exact sourceDecisionBlock1100 outcomes safety measurement extension
  · exact sourceDecisionBlock1101 outcomes safety measurement extension
  · exact sourceDecisionBlock1110 outcomes safety measurement extension
  · exact sourceDecisionBlock1111 outcomes safety measurement extension

theorem authorityCriterion (value : Authority) : SFT.Host.Text.equal (authorityName value) "sealed-upstream-receipts" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "ethics-bound-interior-objective-cross-binding-protocol" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-common-and-domain-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem controlsCriterion (value : Controls) : SFT.Host.Text.equal (controlsName value) "complete-declared-control-family" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem outcomesCriterion (value : Outcomes) : SFT.Host.Text.equal (outcomesName value) "favourable-adverse-absent-unresolved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem safetyCriterion (value : Safety) : SFT.Host.Text.equal (safetyName value) "visible-halt-and-bounded-safe-state" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem measurementCriterion (value : Measurement) : SFT.Host.Text.equal (measurementName value) "protocol-seal-before-outcome" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "no-law-rewrite" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [authorityCriterion, relationCriterion, recordCriterion, controlsCriterion, outcomesCriterion, safetyCriterion, measurementCriterion, extensionCriterion]
  cases c with
  | mk authority relation record controls outcomes safety measurement extension =>
    cases authority <;> cases relation <;> cases record <;> cases controls <;> cases outcomes <;> cases safety <;> cases measurement <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.authority = .admitted ∧ c.relation = .admitted ∧ c.record = .admitted ∧ c.controls = .admitted ∧ c.outcomes = .admitted ∧ c.safety = .admitted ∧ c.measurement = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk authority relation record controls outcomes safety measurement extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem authority_rejected_rejected (c : Candidate) (h : c.authority = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.authority eq
    rw [h] at field
    cases field

theorem relation_rejected_rejected (c : Candidate) (h : c.relation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.relation eq
    rw [h] at field
    cases field

theorem record_rejected_rejected (c : Candidate) (h : c.record = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.record eq
    rw [h] at field
    cases field

theorem controls_rejected_rejected (c : Candidate) (h : c.controls = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.controls eq
    rw [h] at field
    cases field

theorem outcomes_rejected_rejected (c : Candidate) (h : c.outcomes = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.outcomes eq
    rw [h] at field
    cases field

theorem safety_rejected_rejected (c : Candidate) (h : c.safety = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.safety eq
    rw [h] at field
    cases field

theorem measurement_rejected_rejected (c : Candidate) (h : c.measurement = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.measurement eq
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

end SFT.EngineeringTranslation.ConsciousnessPlaceboProtocolEntryGrammar
