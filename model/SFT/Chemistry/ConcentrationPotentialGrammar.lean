import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ConcentrationPotentialGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive State where
  | rejected | admitted

def stateName : State → String
  | .rejected => "concentration-number-only"
  | .admitted => "complete-half-reaction-activity-state"

inductive Quotient where
  | rejected | admitted

def quotientName : Quotient → String
  | .rejected => "signed-or-continuum-activity-coordinate"
  | .admitted => "held-product-reactant-or-coincident-orientation"

inductive Support where
  | rejected | admitted

def supportName : Support → String
  | .rejected => "arbitrary-real-activity-premise"
  | .admitted => "complete-generated-doubling-support"

inductive Composition where
  | rejected | admitted

def compositionName : Composition → String
  | .rejected => "imported-logarithm"
  | .admitted => "layer-count-additive-product-composition"

inductive Transfer where
  | rejected | admitted

def transferName : Transfer → String
  | .rejected => "unscaled-electron-count"
  | .admitted => "exact-layer-per-held-carrier-ratio"

inductive Coincidence where
  | rejected | admitted

def coincidenceName : Coincidence → String
  | .rejected => "numerical-zero-standard-state"
  | .admitted => "structural-EmptyOne-standard-state"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-concentration-point"
  | .admitted => "complete-concentration-potential-series"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-concentration-coefficient"
  | .admitted => "common-generator-successor-preserves-separation"

set_option genInjectivity false in
structure Candidate where
  state : State
  quotient : Quotient
  support : Support
  composition : Composition
  transfer : Transfer
  coincidence : Coincidence
  record : Record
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


def sourceFields (c : Candidate) : List String := [stateName c.state, quotientName c.quotient, supportName c.support, compositionName c.composition, transferName c.transfer, coincidenceName c.coincidence, recordName c.record, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "state=" (stateName c.state), SFT.Host.Text.append "quotient=" (quotientName c.quotient), SFT.Host.Text.append "support=" (supportName c.support), SFT.Host.Text.append "composition=" (compositionName c.composition), SFT.Host.Text.append "transfer=" (transferName c.transfer), SFT.Host.Text.append "coincidence=" (coincidenceName c.coincidence), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-half-reaction-activity-state__held-product-reactant-or-coincident-orientation__complete-generated-doubling-support__layer-count-additive-product-composition__exact-layer-per-held-carrier-ratio__structural-EmptyOne-standard-state__complete-concentration-potential-series__common-generator-successor-preserves-separation"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (stateName c.state) "complete-half-reaction-activity-state" &&
  SFT.Host.Text.equal (quotientName c.quotient) "held-product-reactant-or-coincident-orientation" &&
  SFT.Host.Text.equal (supportName c.support) "complete-generated-doubling-support" &&
  SFT.Host.Text.equal (compositionName c.composition) "layer-count-additive-product-composition" &&
  SFT.Host.Text.equal (transferName c.transfer) "exact-layer-per-held-carrier-ratio" &&
  SFT.Host.Text.equal (coincidenceName c.coincidence) "structural-EmptyOne-standard-state" &&
  SFT.Host.Text.equal (recordName c.record) "complete-concentration-potential-series" &&
  SFT.Host.Text.equal (extensionName c.extension) "common-generator-successor-preserves-separation"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (stateName c.state) "complete-half-reaction-activity-state") then "A concentration number does not retain chemical identity or condition." else
  if !(SFT.Host.Text.equal (quotientName c.quotient) "held-product-reactant-or-coincident-orientation") then "A signed continuum coordinate imports an ungenerated domain." else
  if !(SFT.Host.Text.equal (supportName c.support) "complete-generated-doubling-support") then "An arbitrary real activity is outside exact Fold arithmetic." else
  if !(SFT.Host.Text.equal (compositionName c.composition) "layer-count-additive-product-composition") then "A logarithm cannot select the native law." else
  if !(SFT.Host.Text.equal (transferName c.transfer) "exact-layer-per-held-carrier-ratio") then "Potential displacement must retain transferred-carrier multiplicity." else
  if !(SFT.Host.Text.equal (coincidenceName c.coincidence) "structural-EmptyOne-standard-state") then "Numerical zero is not a native proof value." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-concentration-potential-series") then "A selected point can hide adverse curvature and uncertainty." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "common-generator-successor-preserves-separation") then "Refitting at each scale adds free choices." else
  "complete-half-reaction-activity-state__held-product-reactant-or-coincident-orientation__complete-generated-doubling-support__layer-count-additive-product-composition__exact-layer-per-held-carrier-ratio__structural-EmptyOne-standard-state__complete-concentration-potential-series__common-generator-successor-preserves-separation"

def generationRule : String := "Generate the literal product of eight registered concentration-potential decisions."
def grammarBoundary : String := "Eight dimensions exhaust state, quotient, support, composition, transfer, coincidence, record and extension."

def candidates : List Candidate :=
  ([State.rejected,State.admitted]).flatMap fun state =>
  ([Quotient.rejected,Quotient.admitted]).flatMap fun quotient =>
  ([Support.rejected,Support.admitted]).flatMap fun support =>
  ([Composition.rejected,Composition.admitted]).flatMap fun composition =>
  ([Transfer.rejected,Transfer.admitted]).flatMap fun transfer =>
  ([Coincidence.rejected,Coincidence.admitted]).flatMap fun coincidence =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨state,quotient,support,composition,transfer,coincidence,record,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk state quotient support composition transfer coincidence record extension =>
    have hstate : state ∈ [State.rejected,State.admitted] := by
      cases state <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hquotient : quotient ∈ [Quotient.rejected,Quotient.admitted] := by
      cases quotient <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsupport : support ∈ [Support.rejected,Support.admitted] := by
      cases support <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomposition : composition ∈ [Composition.rejected,Composition.admitted] := by
      cases composition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htransfer : transfer ∈ [Transfer.rejected,Transfer.admitted] := by
      cases transfer <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcoincidence : coincidence ∈ [Coincidence.rejected,Coincidence.admitted] := by
      cases coincidence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ state _ hstate
    apply CommonRefinement.memFlatMap _ _ quotient _ hquotient
    apply CommonRefinement.memFlatMap _ _ support _ hsupport
    apply CommonRefinement.memFlatMap _ _ composition _ hcomposition
    apply CommonRefinement.memFlatMap _ _ transfer _ htransfer
    apply CommonRefinement.memFlatMap _ _ coincidence _ hcoincidence
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (transfer : Transfer) (coincidence : Coincidence) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,transfer,coincidence,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,transfer,coincidence,record,extension⟩ := by
 cases transfer <;> cases coincidence <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk state quotient support composition transfer coincidence record extension =>
  cases state <;> cases quotient <;> cases support <;> cases composition
  · exact sourceDecisionBlock0000 transfer coincidence record extension
  · exact sourceDecisionBlock0001 transfer coincidence record extension
  · exact sourceDecisionBlock0010 transfer coincidence record extension
  · exact sourceDecisionBlock0011 transfer coincidence record extension
  · exact sourceDecisionBlock0100 transfer coincidence record extension
  · exact sourceDecisionBlock0101 transfer coincidence record extension
  · exact sourceDecisionBlock0110 transfer coincidence record extension
  · exact sourceDecisionBlock0111 transfer coincidence record extension
  · exact sourceDecisionBlock1000 transfer coincidence record extension
  · exact sourceDecisionBlock1001 transfer coincidence record extension
  · exact sourceDecisionBlock1010 transfer coincidence record extension
  · exact sourceDecisionBlock1011 transfer coincidence record extension
  · exact sourceDecisionBlock1100 transfer coincidence record extension
  · exact sourceDecisionBlock1101 transfer coincidence record extension
  · exact sourceDecisionBlock1110 transfer coincidence record extension
  · exact sourceDecisionBlock1111 transfer coincidence record extension

theorem stateCriterion (value : State) : SFT.Host.Text.equal (stateName value) "complete-half-reaction-activity-state" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem quotientCriterion (value : Quotient) : SFT.Host.Text.equal (quotientName value) "held-product-reactant-or-coincident-orientation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem supportCriterion (value : Support) : SFT.Host.Text.equal (supportName value) "complete-generated-doubling-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem compositionCriterion (value : Composition) : SFT.Host.Text.equal (compositionName value) "layer-count-additive-product-composition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem transferCriterion (value : Transfer) : SFT.Host.Text.equal (transferName value) "exact-layer-per-held-carrier-ratio" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem coincidenceCriterion (value : Coincidence) : SFT.Host.Text.equal (coincidenceName value) "structural-EmptyOne-standard-state" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-concentration-potential-series" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "common-generator-successor-preserves-separation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [stateCriterion, quotientCriterion, supportCriterion, compositionCriterion, transferCriterion, coincidenceCriterion, recordCriterion, extensionCriterion]
  cases c with
  | mk state quotient support composition transfer coincidence record extension =>
    cases state <;> cases quotient <;> cases support <;> cases composition <;> cases transfer <;> cases coincidence <;> cases record <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.state = .admitted ∧ c.quotient = .admitted ∧ c.support = .admitted ∧ c.composition = .admitted ∧ c.transfer = .admitted ∧ c.coincidence = .admitted ∧ c.record = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk state quotient support composition transfer coincidence record extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem state_rejected_rejected (c : Candidate) (h : c.state = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.state eq
    rw [h] at field
    cases field

theorem quotient_rejected_rejected (c : Candidate) (h : c.quotient = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.quotient eq
    rw [h] at field
    cases field

theorem support_rejected_rejected (c : Candidate) (h : c.support = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.support eq
    rw [h] at field
    cases field

theorem composition_rejected_rejected (c : Candidate) (h : c.composition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.composition eq
    rw [h] at field
    cases field

theorem transfer_rejected_rejected (c : Candidate) (h : c.transfer = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.transfer eq
    rw [h] at field
    cases field

theorem coincidence_rejected_rejected (c : Candidate) (h : c.coincidence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.coincidence eq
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

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Chemistry.ConcentrationPotentialGrammar
