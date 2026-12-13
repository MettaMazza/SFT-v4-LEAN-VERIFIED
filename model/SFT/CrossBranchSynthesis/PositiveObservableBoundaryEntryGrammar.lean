import SFT.CrossBranchSynthesis.PositiveObservableBoundary
import SFT.Foundation.CommonRefinement
namespace SFT.CrossBranchSynthesis.PositiveObservableBoundaryEntryGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Authority where
  | rejected | admitted

def authorityName : Authority → String
  | .rejected => "synthesis-invented-law"
  | .admitted => "named-admitted-branch-receipts"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "verbal-analogy"
  | .admitted => "positive-measured-carrier-versus-typed-absence"

inductive Types where
  | rejected | admitted

def typesName : Types → String
  | .rejected => "collapsed-domain-substances"
  | .admitted => "typed-carriers-preserved"

inductive Enumeration where
  | rejected | admitted

def enumerationName : Enumeration → String
  | .rejected => "selected-example"
  | .admitted => "complete-declared-product"

inductive Trace where
  | rejected | admitted

def traceName : Trace → String
  | .rejected => "headline-without-dependencies"
  | .admitted => "receipt-and-root-trace"

inductive Evidence where
  | rejected | admitted

def evidenceName : Evidence → String
  | .rejected => "favourable-only"
  | .admitted => "favourable-adverse-absent-unresolved"

inductive Closure where
  | rejected | admitted

def closureName : Closure → String
  | .rejected => "permanent-totality"
  | .admitted => "dated-complete-extension-open"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "cross-branch-rescue"
  | .admitted => "return-to-owning-branch"

set_option genInjectivity false in
structure Candidate where
  authority : Authority
  relation : Relation
  types : Types
  enumeration : Enumeration
  trace : Trace
  evidence : Evidence
  closure : Closure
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


def sourceFields (c : Candidate) : List String := [authorityName c.authority, relationName c.relation, typesName c.types, enumerationName c.enumeration, traceName c.trace, evidenceName c.evidence, closureName c.closure, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "authority=" (authorityName c.authority), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "types=" (typesName c.types), SFT.Host.Text.append "enumeration=" (enumerationName c.enumeration), SFT.Host.Text.append "trace=" (traceName c.trace), SFT.Host.Text.append "evidence=" (evidenceName c.evidence), SFT.Host.Text.append "closure=" (closureName c.closure), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "named-admitted-branch-receipts__positive-measured-carrier-versus-typed-absence__typed-carriers-preserved__complete-declared-product__receipt-and-root-trace__favourable-adverse-absent-unresolved__dated-complete-extension-open__return-to-owning-branch"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (authorityName c.authority) "named-admitted-branch-receipts" &&
  SFT.Host.Text.equal (relationName c.relation) "positive-measured-carrier-versus-typed-absence" &&
  SFT.Host.Text.equal (typesName c.types) "typed-carriers-preserved" &&
  SFT.Host.Text.equal (enumerationName c.enumeration) "complete-declared-product" &&
  SFT.Host.Text.equal (traceName c.trace) "receipt-and-root-trace" &&
  SFT.Host.Text.equal (evidenceName c.evidence) "favourable-adverse-absent-unresolved" &&
  SFT.Host.Text.equal (closureName c.closure) "dated-complete-extension-open" &&
  SFT.Host.Text.equal (extensionName c.extension) "return-to-owning-branch"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (authorityName c.authority) "synthesis-invented-law" then "Synthesis owns no primitive law." else
  if SFT.Host.Text.equal (relationName c.relation) "verbal-analogy" then "Analogy does not establish exact identity." else
  if SFT.Host.Text.equal (typesName c.types) "collapsed-domain-substances" then "A common relation does not make substances identical." else
  if SFT.Host.Text.equal (enumerationName c.enumeration) "selected-example" then "One example cannot prove uniqueness." else
  if SFT.Host.Text.equal (traceName c.trace) "headline-without-dependencies" then "A detached headline cannot return to the theorem." else
  if SFT.Host.Text.equal (evidenceName c.evidence) "favourable-only" then "Selective evidence is not empirical." else
  if SFT.Host.Text.equal (closureName c.closure) "permanent-totality" then "A dated census cannot prohibit discovery." else
  if SFT.Host.Text.equal (extensionName c.extension) "cross-branch-rescue" then "That would evade categorical derivation." else
  "Within the current exact physical grammar, a present observable magnitude is positive; a missing, forbidden, unresolved or unoccupied channel is the typed structural EmptyOne record. Experimental central inscriptions compatible with null retain positive uncertainty or limits and do not create a numerical-zero SFT value."

def generationRule : String := "Generate the complete eight-axis cross-branch identity product for SFT-SYNTH-POSITIVE-OBSERVABLE-ABSENCE-BOUNDARY-001 and independently reconstruct the typed relation."
def grammarBoundary : String := "Every admitted physical observable and absence record in the frozen pre-Synthesis census; later observables require a successor audit."

def candidates : List Candidate :=
  ([Authority.rejected,Authority.admitted]).flatMap fun authority =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Types.rejected,Types.admitted]).flatMap fun types =>
  ([Enumeration.rejected,Enumeration.admitted]).flatMap fun enumeration =>
  ([Trace.rejected,Trace.admitted]).flatMap fun trace =>
  ([Evidence.rejected,Evidence.admitted]).flatMap fun evidence =>
  ([Closure.rejected,Closure.admitted]).flatMap fun closure =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨authority,relation,types,enumeration,trace,evidence,closure,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk authority relation types enumeration trace evidence closure extension =>
    have hauthority : authority ∈ [Authority.rejected,Authority.admitted] := by
      cases authority <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htypes : types ∈ [Types.rejected,Types.admitted] := by
      cases types <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have henumeration : enumeration ∈ [Enumeration.rejected,Enumeration.admitted] := by
      cases enumeration <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htrace : trace ∈ [Trace.rejected,Trace.admitted] := by
      cases trace <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hevidence : evidence ∈ [Evidence.rejected,Evidence.admitted] := by
      cases evidence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hclosure : closure ∈ [Closure.rejected,Closure.admitted] := by
      cases closure <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ authority _ hauthority
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ types _ htypes
    apply CommonRefinement.memFlatMap _ _ enumeration _ henumeration
    apply CommonRefinement.memFlatMap _ _ trace _ htrace
    apply CommonRefinement.memFlatMap _ _ evidence _ hevidence
    apply CommonRefinement.memFlatMap _ _ closure _ hclosure
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (trace : Trace) (evidence : Evidence) (closure : Closure) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,trace,evidence,closure,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,trace,evidence,closure,extension⟩ := by
 cases trace <;> cases evidence <;> cases closure <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk authority relation types enumeration trace evidence closure extension =>
  cases authority <;> cases relation <;> cases types <;> cases enumeration
  · exact sourceDecisionBlock0000 trace evidence closure extension
  · exact sourceDecisionBlock0001 trace evidence closure extension
  · exact sourceDecisionBlock0010 trace evidence closure extension
  · exact sourceDecisionBlock0011 trace evidence closure extension
  · exact sourceDecisionBlock0100 trace evidence closure extension
  · exact sourceDecisionBlock0101 trace evidence closure extension
  · exact sourceDecisionBlock0110 trace evidence closure extension
  · exact sourceDecisionBlock0111 trace evidence closure extension
  · exact sourceDecisionBlock1000 trace evidence closure extension
  · exact sourceDecisionBlock1001 trace evidence closure extension
  · exact sourceDecisionBlock1010 trace evidence closure extension
  · exact sourceDecisionBlock1011 trace evidence closure extension
  · exact sourceDecisionBlock1100 trace evidence closure extension
  · exact sourceDecisionBlock1101 trace evidence closure extension
  · exact sourceDecisionBlock1110 trace evidence closure extension
  · exact sourceDecisionBlock1111 trace evidence closure extension

theorem authorityCriterion (value : Authority) : SFT.Host.Text.equal (authorityName value) "named-admitted-branch-receipts" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "positive-measured-carrier-versus-typed-absence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem typesCriterion (value : Types) : SFT.Host.Text.equal (typesName value) "typed-carriers-preserved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem enumerationCriterion (value : Enumeration) : SFT.Host.Text.equal (enumerationName value) "complete-declared-product" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem traceCriterion (value : Trace) : SFT.Host.Text.equal (traceName value) "receipt-and-root-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem evidenceCriterion (value : Evidence) : SFT.Host.Text.equal (evidenceName value) "favourable-adverse-absent-unresolved" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem closureCriterion (value : Closure) : SFT.Host.Text.equal (closureName value) "dated-complete-extension-open" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "return-to-owning-branch" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [authorityCriterion, relationCriterion, typesCriterion, enumerationCriterion, traceCriterion, evidenceCriterion, closureCriterion, extensionCriterion]
  cases c with
  | mk authority relation types enumeration trace evidence closure extension =>
    cases authority <;> cases relation <;> cases types <;> cases enumeration <;> cases trace <;> cases evidence <;> cases closure <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.authority = .admitted ∧ c.relation = .admitted ∧ c.types = .admitted ∧ c.enumeration = .admitted ∧ c.trace = .admitted ∧ c.evidence = .admitted ∧ c.closure = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk authority relation types enumeration trace evidence closure extension =>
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

theorem types_rejected_rejected (c : Candidate) (h : c.types = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.types eq
    rw [h] at field
    cases field

theorem enumeration_rejected_rejected (c : Candidate) (h : c.enumeration = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.enumeration eq
    rw [h] at field
    cases field

theorem trace_rejected_rejected (c : Candidate) (h : c.trace = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.trace eq
    rw [h] at field
    cases field

theorem evidence_rejected_rejected (c : Candidate) (h : c.evidence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.evidence eq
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

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.CrossBranchSynthesis.PositiveObservableBoundaryEntryGrammar
