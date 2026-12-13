import SFT.Materials.MatValidCrystallography
import SFT.Foundation.CommonRefinement
namespace SFT.Materials.MatValidCrystallographyEntryGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive AuthorityAxis where
  | rejected | admitted

def authorityAxisName : AuthorityAxis → String
  | .rejected => "selected-headline"
  | .admitted => "complete-receipt-bound-membership"

inductive RelationAxis where
  | rejected | admitted

def relationAxisName : RelationAxis → String
  | .rejected => "aggregate-score-or-fit"
  | .admitted => "complete-valid-001-typed-evidence-vector"

inductive CustodyAxis where
  | rejected | admitted

def custodyAxisName : CustodyAxis → String
  | .rejected => "outcomes-in-forcing"
  | .admitted => "sealed-law-then-capability-closed-release"

inductive ResultsAxis where
  | rejected | admitted

def resultsAxisName : ResultsAxis → String
  | .rejected => "favourable-only"
  | .admitted => "favourable-adverse-absent-unavailable-unresolved"

inductive ClosureAxis where
  | rejected | admitted

def closureAxisName : ClosureAxis → String
  | .rejected => "single-universal-scope"
  | .admitted => "each-declared-closure-scope-held"

inductive FormalAxis where
  | rejected | admitted

def formalAxisName : FormalAxis → String
  | .rejected => "invented-empirical-success"
  | .admitted => "explicit-formal-standing-boundary"

inductive ControlsAxis where
  | rejected | admitted

def controlsAxisName : ControlsAxis → String
  | .rejected => "omission-tolerated"
  | .admitted => "omission-tamper-and-boundary-halt"

inductive ExtensionAxis where
  | rejected | admitted

def extensionAxisName : ExtensionAxis → String
  | .rejected => "permanent-lock"
  | .admitted => "dated-complete-extension-open"

set_option genInjectivity false in
structure Candidate where
  authorityAxis : AuthorityAxis
  relationAxis : RelationAxis
  custodyAxis : CustodyAxis
  resultsAxis : ResultsAxis
  closureAxis : ClosureAxis
  formalAxis : FormalAxis
  controlsAxis : ControlsAxis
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


def sourceFields (c : Candidate) : List String := [authorityAxisName c.authorityAxis, relationAxisName c.relationAxis, custodyAxisName c.custodyAxis, resultsAxisName c.resultsAxis, closureAxisName c.closureAxis, formalAxisName c.formalAxis, controlsAxisName c.controlsAxis, extensionAxisName c.extensionAxis]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "authority=" (authorityAxisName c.authorityAxis), SFT.Host.Text.append "relation=" (relationAxisName c.relationAxis), SFT.Host.Text.append "custody=" (custodyAxisName c.custodyAxis), SFT.Host.Text.append "results=" (resultsAxisName c.resultsAxis), SFT.Host.Text.append "closure=" (closureAxisName c.closureAxis), SFT.Host.Text.append "formal=" (formalAxisName c.formalAxis), SFT.Host.Text.append "controls=" (controlsAxisName c.controlsAxis), SFT.Host.Text.append "extension=" (extensionAxisName c.extensionAxis)]
def survivorId : String := "complete-receipt-bound-membership__complete-valid-001-typed-evidence-vector__sealed-law-then-capability-closed-release__favourable-adverse-absent-unavailable-unresolved__each-declared-closure-scope-held__explicit-formal-standing-boundary__omission-tamper-and-boundary-halt__dated-complete-extension-open"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (authorityAxisName c.authorityAxis) "complete-receipt-bound-membership" &&
  SFT.Host.Text.equal (relationAxisName c.relationAxis) "complete-valid-001-typed-evidence-vector" &&
  SFT.Host.Text.equal (custodyAxisName c.custodyAxis) "sealed-law-then-capability-closed-release" &&
  SFT.Host.Text.equal (resultsAxisName c.resultsAxis) "favourable-adverse-absent-unavailable-unresolved" &&
  SFT.Host.Text.equal (closureAxisName c.closureAxis) "each-declared-closure-scope-held" &&
  SFT.Host.Text.equal (formalAxisName c.formalAxis) "explicit-formal-standing-boundary" &&
  SFT.Host.Text.equal (controlsAxisName c.controlsAxis) "omission-tamper-and-boundary-halt" &&
  SFT.Host.Text.equal (extensionAxisName c.extensionAxis) "dated-complete-extension-open"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (authorityAxisName c.authorityAxis) "selected-headline" then "A headline omits the evidence surface." else
  if SFT.Host.Text.equal (relationAxisName c.relationAxis) "aggregate-score-or-fit" then "A score or fit can hide distinct failures." else
  if SFT.Host.Text.equal (custodyAxisName c.custodyAxis) "outcomes-in-forcing" then "Outcome access may select the law." else
  if SFT.Host.Text.equal (resultsAxisName c.resultsAxis) "favourable-only" then "Selective evidence invalidates the vector." else
  if SFT.Host.Text.equal (closureAxisName c.closureAxis) "single-universal-scope" then "That overwrites finite boundaries." else
  if SFT.Host.Text.equal (formalAxisName c.formalAxis) "invented-empirical-success" then "That fabricates data." else
  if SFT.Host.Text.equal (controlsAxisName c.controlsAxis) "omission-tolerated" then "A missing row cannot close a vector." else
  if SFT.Host.Text.equal (extensionAxisName c.extensionAxis) "permanent-lock" then "A dated vector cannot bar discovery." else
  "VALID-001 uniquely requires a complete member-by-member, receipt-bound, post-seal evidence vector across all 8 registered claims, retaining actual closure scopes, all outcomes and every explicit unmeasured boundary."

def generationRule : String := "Generate the complete eight-axis VALID-001 evidence-preservation product before capability-closed release of its frozen vector."
def grammarBoundary : String := "Exactly the 8 value-free claim identities registered for Materials VALID-001, their current receipt-bound evidence and all result classes."

def candidates : List Candidate :=
  ([AuthorityAxis.rejected,AuthorityAxis.admitted]).flatMap fun authorityAxis =>
  ([RelationAxis.rejected,RelationAxis.admitted]).flatMap fun relationAxis =>
  ([CustodyAxis.rejected,CustodyAxis.admitted]).flatMap fun custodyAxis =>
  ([ResultsAxis.rejected,ResultsAxis.admitted]).flatMap fun resultsAxis =>
  ([ClosureAxis.rejected,ClosureAxis.admitted]).flatMap fun closureAxis =>
  ([FormalAxis.rejected,FormalAxis.admitted]).flatMap fun formalAxis =>
  ([ControlsAxis.rejected,ControlsAxis.admitted]).flatMap fun controlsAxis =>
  ([ExtensionAxis.rejected,ExtensionAxis.admitted]).map fun extensionAxis =>
  ⟨authorityAxis,relationAxis,custodyAxis,resultsAxis,closureAxis,formalAxis,controlsAxis,extensionAxis⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk authorityAxis relationAxis custodyAxis resultsAxis closureAxis formalAxis controlsAxis extensionAxis =>
    have hauthorityAxis : authorityAxis ∈ [AuthorityAxis.rejected,AuthorityAxis.admitted] := by
      cases authorityAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelationAxis : relationAxis ∈ [RelationAxis.rejected,RelationAxis.admitted] := by
      cases relationAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustodyAxis : custodyAxis ∈ [CustodyAxis.rejected,CustodyAxis.admitted] := by
      cases custodyAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresultsAxis : resultsAxis ∈ [ResultsAxis.rejected,ResultsAxis.admitted] := by
      cases resultsAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hclosureAxis : closureAxis ∈ [ClosureAxis.rejected,ClosureAxis.admitted] := by
      cases closureAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hformalAxis : formalAxis ∈ [FormalAxis.rejected,FormalAxis.admitted] := by
      cases formalAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcontrolsAxis : controlsAxis ∈ [ControlsAxis.rejected,ControlsAxis.admitted] := by
      cases controlsAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextensionAxis : extensionAxis ∈ [ExtensionAxis.rejected,ExtensionAxis.admitted] := by
      cases extensionAxis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ authorityAxis _ hauthorityAxis
    apply CommonRefinement.memFlatMap _ _ relationAxis _ hrelationAxis
    apply CommonRefinement.memFlatMap _ _ custodyAxis _ hcustodyAxis
    apply CommonRefinement.memFlatMap _ _ resultsAxis _ hresultsAxis
    apply CommonRefinement.memFlatMap _ _ closureAxis _ hclosureAxis
    apply CommonRefinement.memFlatMap _ _ formalAxis _ hformalAxis
    apply CommonRefinement.memFlatMap _ _ controlsAxis _ hcontrolsAxis
    exact Count.TraceDerivation.memMap _ extensionAxis _ hextensionAxis

theorem sourceDecisionBlock0000 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0001 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0010 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0011 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0100 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0101 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0110 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock0111 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1000 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1001 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1010 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1011 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1100 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1101 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1110 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionBlock1111 (closureAxis : ClosureAxis) (formalAxis : FormalAxis) (controlsAxis : ControlsAxis) (extensionAxis : ExtensionAxis) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,closureAxis,formalAxis,controlsAxis,extensionAxis⟩ := by
 cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk authorityAxis relationAxis custodyAxis resultsAxis closureAxis formalAxis controlsAxis extensionAxis =>
  cases authorityAxis <;> cases relationAxis <;> cases custodyAxis <;> cases resultsAxis
  · exact sourceDecisionBlock0000 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock0001 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock0010 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock0011 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock0100 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock0101 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock0110 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock0111 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock1000 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock1001 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock1010 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock1011 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock1100 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock1101 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock1110 closureAxis formalAxis controlsAxis extensionAxis
  · exact sourceDecisionBlock1111 closureAxis formalAxis controlsAxis extensionAxis

theorem authorityAxisCriterion (value : AuthorityAxis) : SFT.Host.Text.equal (authorityAxisName value) "complete-receipt-bound-membership" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationAxisCriterion (value : RelationAxis) : SFT.Host.Text.equal (relationAxisName value) "complete-valid-001-typed-evidence-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyAxisCriterion (value : CustodyAxis) : SFT.Host.Text.equal (custodyAxisName value) "sealed-law-then-capability-closed-release" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resultsAxisCriterion (value : ResultsAxis) : SFT.Host.Text.equal (resultsAxisName value) "favourable-adverse-absent-unavailable-unresolved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem closureAxisCriterion (value : ClosureAxis) : SFT.Host.Text.equal (closureAxisName value) "each-declared-closure-scope-held" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem formalAxisCriterion (value : FormalAxis) : SFT.Host.Text.equal (formalAxisName value) "explicit-formal-standing-boundary" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem controlsAxisCriterion (value : ControlsAxis) : SFT.Host.Text.equal (controlsAxisName value) "omission-tamper-and-boundary-halt" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionAxisCriterion (value : ExtensionAxis) : SFT.Host.Text.equal (extensionAxisName value) "dated-complete-extension-open" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [authorityAxisCriterion, relationAxisCriterion, custodyAxisCriterion, resultsAxisCriterion, closureAxisCriterion, formalAxisCriterion, controlsAxisCriterion, extensionAxisCriterion]
  cases c with
  | mk authorityAxis relationAxis custodyAxis resultsAxis closureAxis formalAxis controlsAxis extensionAxis =>
    cases authorityAxis <;> cases relationAxis <;> cases custodyAxis <;> cases resultsAxis <;> cases closureAxis <;> cases formalAxis <;> cases controlsAxis <;> cases extensionAxis
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.authorityAxis = .admitted ∧ c.relationAxis = .admitted ∧ c.custodyAxis = .admitted ∧ c.resultsAxis = .admitted ∧ c.closureAxis = .admitted ∧ c.formalAxis = .admitted ∧ c.controlsAxis = .admitted ∧ c.extensionAxis = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk authorityAxis relationAxis custodyAxis resultsAxis closureAxis formalAxis controlsAxis extensionAxis =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem authorityAxis_rejected_rejected (c : Candidate) (h : c.authorityAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.authorityAxis eq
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

theorem custodyAxis_rejected_rejected (c : Candidate) (h : c.custodyAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.custodyAxis eq
    rw [h] at field
    cases field

theorem resultsAxis_rejected_rejected (c : Candidate) (h : c.resultsAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.resultsAxis eq
    rw [h] at field
    cases field

theorem closureAxis_rejected_rejected (c : Candidate) (h : c.closureAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.closureAxis eq
    rw [h] at field
    cases field

theorem formalAxis_rejected_rejected (c : Candidate) (h : c.formalAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.formalAxis eq
    rw [h] at field
    cases field

theorem controlsAxis_rejected_rejected (c : Candidate) (h : c.controlsAxis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.controlsAxis eq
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

end SFT.Materials.MatValidCrystallographyEntryGrammar
