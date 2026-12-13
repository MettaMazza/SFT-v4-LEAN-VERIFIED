import SFT.Chemistry.CrossSourceReproducibilityValidationVector
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Authority where
  | rejected | admitted

def authorityName : Authority → String
  | .rejected => "selected-headline"
  | .admitted => "complete-receipt-bound-membership"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "aggregate-score-or-fit"
  | .admitted => "complete-valid-010-typed-evidence-vector"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "outcomes-in-forcing"
  | .admitted => "sealed-law-then-capability-closed-release"

inductive Results where
  | rejected | admitted

def resultsName : Results → String
  | .rejected => "favourable-only"
  | .admitted => "favourable-adverse-absent-unavailable-unresolved"

inductive Closure where
  | rejected | admitted

def closureName : Closure → String
  | .rejected => "single-universal-scope"
  | .admitted => "each-declared-closure-scope-held"

inductive Formal where
  | rejected | admitted

def formalName : Formal → String
  | .rejected => "invented-empirical-success"
  | .admitted => "explicit-formal-standing-boundary"

inductive Controls where
  | rejected | admitted

def controlsName : Controls → String
  | .rejected => "omission-tolerated"
  | .admitted => "omission-tamper-and-boundary-halt"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "permanent-lock"
  | .admitted => "dated-complete-extension-open"

set_option genInjectivity false in
structure Candidate where
  authority : Authority
  relation : Relation
  custody : Custody
  results : Results
  closure : Closure
  formal : Formal
  controls : Controls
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


def sourceFields (c : Candidate) : List String := [authorityName c.authority, relationName c.relation, custodyName c.custody, resultsName c.results, closureName c.closure, formalName c.formal, controlsName c.controls, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "authority=" (authorityName c.authority), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "results=" (resultsName c.results), SFT.Host.Text.append "closure=" (closureName c.closure), SFT.Host.Text.append "formal=" (formalName c.formal), SFT.Host.Text.append "controls=" (controlsName c.controls), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-receipt-bound-membership__complete-valid-010-typed-evidence-vector__sealed-law-then-capability-closed-release__favourable-adverse-absent-unavailable-unresolved__each-declared-closure-scope-held__explicit-formal-standing-boundary__omission-tamper-and-boundary-halt__dated-complete-extension-open"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (authorityName c.authority) "complete-receipt-bound-membership" &&
  SFT.Host.Text.equal (relationName c.relation) "complete-valid-010-typed-evidence-vector" &&
  SFT.Host.Text.equal (custodyName c.custody) "sealed-law-then-capability-closed-release" &&
  SFT.Host.Text.equal (resultsName c.results) "favourable-adverse-absent-unavailable-unresolved" &&
  SFT.Host.Text.equal (closureName c.closure) "each-declared-closure-scope-held" &&
  SFT.Host.Text.equal (formalName c.formal) "explicit-formal-standing-boundary" &&
  SFT.Host.Text.equal (controlsName c.controls) "omission-tamper-and-boundary-halt" &&
  SFT.Host.Text.equal (extensionName c.extension) "dated-complete-extension-open"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (authorityName c.authority) "selected-headline" then "A headline omits the evidence surface." else
  if SFT.Host.Text.equal (relationName c.relation) "aggregate-score-or-fit" then "A score or fit can hide distinct failures." else
  if SFT.Host.Text.equal (custodyName c.custody) "outcomes-in-forcing" then "Outcome access may select the law." else
  if SFT.Host.Text.equal (resultsName c.results) "favourable-only" then "Selective evidence invalidates the vector." else
  if SFT.Host.Text.equal (closureName c.closure) "single-universal-scope" then "That overwrites finite boundaries." else
  if SFT.Host.Text.equal (formalName c.formal) "invented-empirical-success" then "That fabricates data." else
  if SFT.Host.Text.equal (controlsName c.controls) "omission-tolerated" then "A missing row cannot close a vector." else
  if SFT.Host.Text.equal (extensionName c.extension) "permanent-lock" then "A dated vector cannot bar discovery." else
  "VALID-010 uniquely requires a complete member-by-member, receipt-bound, post-seal evidence vector across all 129 registered claims, retaining actual closure scopes, all outcomes and every explicit unmeasured boundary."

def generationRule : String := "Generate the complete eight-axis VALID-010 evidence-preservation product before capability-closed release of its frozen vector."
def grammarBoundary : String := "Exactly the 129 value-free claim identities registered for Chemistry VALID-010, their current receipt-bound evidence and all result classes."

def candidates : List Candidate :=
  ([Authority.rejected,Authority.admitted]).flatMap fun authority =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Results.rejected,Results.admitted]).flatMap fun results =>
  ([Closure.rejected,Closure.admitted]).flatMap fun closure =>
  ([Formal.rejected,Formal.admitted]).flatMap fun formal =>
  ([Controls.rejected,Controls.admitted]).flatMap fun controls =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨authority,relation,custody,results,closure,formal,controls,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk authority relation custody results closure formal controls extension =>
    have hauthority : authority ∈ [Authority.rejected,Authority.admitted] := by
      cases authority <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresults : results ∈ [Results.rejected,Results.admitted] := by
      cases results <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hclosure : closure ∈ [Closure.rejected,Closure.admitted] := by
      cases closure <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hformal : formal ∈ [Formal.rejected,Formal.admitted] := by
      cases formal <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcontrols : controls ∈ [Controls.rejected,Controls.admitted] := by
      cases controls <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ authority _ hauthority
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    apply CommonRefinement.memFlatMap _ _ results _ hresults
    apply CommonRefinement.memFlatMap _ _ closure _ hclosure
    apply CommonRefinement.memFlatMap _ _ formal _ hformal
    apply CommonRefinement.memFlatMap _ _ controls _ hcontrols
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,closure,formal,controls,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,closure,formal,controls,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,closure,formal,controls,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,closure,formal,controls,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,closure,formal,controls,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,closure,formal,controls,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,closure,formal,controls,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,closure,formal,controls,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,closure,formal,controls,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,closure,formal,controls,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,closure,formal,controls,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,closure,formal,controls,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,closure,formal,controls,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,closure,formal,controls,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,closure,formal,controls,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (closure : Closure) (formal : Formal) (controls : Controls) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,closure,formal,controls,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,closure,formal,controls,extension⟩ := by
 cases closure <;> cases formal <;> cases controls <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk authority relation custody results closure formal controls extension =>
  cases authority <;> cases relation <;> cases custody <;> cases results
  · exact sourceDecisionBlock0000 closure formal controls extension
  · exact sourceDecisionBlock0001 closure formal controls extension
  · exact sourceDecisionBlock0010 closure formal controls extension
  · exact sourceDecisionBlock0011 closure formal controls extension
  · exact sourceDecisionBlock0100 closure formal controls extension
  · exact sourceDecisionBlock0101 closure formal controls extension
  · exact sourceDecisionBlock0110 closure formal controls extension
  · exact sourceDecisionBlock0111 closure formal controls extension
  · exact sourceDecisionBlock1000 closure formal controls extension
  · exact sourceDecisionBlock1001 closure formal controls extension
  · exact sourceDecisionBlock1010 closure formal controls extension
  · exact sourceDecisionBlock1011 closure formal controls extension
  · exact sourceDecisionBlock1100 closure formal controls extension
  · exact sourceDecisionBlock1101 closure formal controls extension
  · exact sourceDecisionBlock1110 closure formal controls extension
  · exact sourceDecisionBlock1111 closure formal controls extension

theorem authorityCriterion (value : Authority) : SFT.Host.Text.equal (authorityName value) "complete-receipt-bound-membership" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "complete-valid-010-typed-evidence-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "sealed-law-then-capability-closed-release" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resultsCriterion (value : Results) : SFT.Host.Text.equal (resultsName value) "favourable-adverse-absent-unavailable-unresolved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem closureCriterion (value : Closure) : SFT.Host.Text.equal (closureName value) "each-declared-closure-scope-held" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem formalCriterion (value : Formal) : SFT.Host.Text.equal (formalName value) "explicit-formal-standing-boundary" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem controlsCriterion (value : Controls) : SFT.Host.Text.equal (controlsName value) "omission-tamper-and-boundary-halt" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "dated-complete-extension-open" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [authorityCriterion, relationCriterion, custodyCriterion, resultsCriterion, closureCriterion, formalCriterion, controlsCriterion, extensionCriterion]
  cases c with
  | mk authority relation custody results closure formal controls extension =>
    cases authority <;> cases relation <;> cases custody <;> cases results <;> cases closure <;> cases formal <;> cases controls <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.authority = .admitted ∧ c.relation = .admitted ∧ c.custody = .admitted ∧ c.results = .admitted ∧ c.closure = .admitted ∧ c.formal = .admitted ∧ c.controls = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk authority relation custody results closure formal controls extension =>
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

theorem custody_rejected_rejected (c : Candidate) (h : c.custody = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.custody eq
    rw [h] at field
    cases field

theorem results_rejected_rejected (c : Candidate) (h : c.results = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.results eq
    rw [h] at field
    cases field

theorem closure_rejected_rejected (c : Candidate) (h : c.closure = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.closure eq
    rw [h] at field
    cases field

theorem formal_rejected_rejected (c : Candidate) (h : c.formal = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.formal eq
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

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryGrammar
