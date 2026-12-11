import SFT.Foundation.AdmissionControls
import SFT.Materials.MatValidClassesEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Materials.MatValidClassesEntryEvidence
open SFT.Host.Canonical MatValidClassesEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "authority",.text (authorityAxisName c.authorityAxis)],.array [.text "relation",.text (relationAxisName c.relationAxis)],.array [.text "custody",.text (custodyAxisName c.custodyAxis)],.array [.text "results",.text (resultsAxisName c.resultsAxis)],.array [.text "closure",.text (closureAxisName c.closureAxis)],.array [.text "formal",.text (formalAxisName c.formalAxis)],.array [.text "controls",.text (controlsAxisName c.controlsAxis)],.array [.text "extension",.text (extensionAxisName c.extensionAxis)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "authority"),("question",.text "What is validated?"),("choices",.array [.array [.text "selected-headline",.text "A headline omits the evidence surface."],.array [.text "complete-receipt-bound-membership",.text "Every registered member retains its receipt and evidence files."]])],.object [("key",.text "relation"),("question",.text "What relation survives?"),("choices",.array [.array [.text "aggregate-score-or-fit",.text "A score or fit can hide distinct failures."],.array [.text "complete-valid-009-typed-evidence-vector",.text "The complete typed vector is retained member by member."]])],.object [("key",.text "custody"),("question",.text "When is evidence opened?"),("choices",.array [.array [.text "outcomes-in-forcing",.text "Outcome access may select the law."],.array [.text "sealed-law-then-capability-closed-release",.text "The law emits only a membership-completeness prediction before target release."]])],.object [("key",.text "results"),("question",.text "Which rows survive?"),("choices",.array [.array [.text "favourable-only",.text "Selective evidence invalidates the vector."],.array [.text "favourable-adverse-absent-unavailable-unresolved",.text "All status classes remain source-custodied."]])],.object [("key",.text "closure"),("question",.text "How is claim scope retained?"),("choices",.array [.array [.text "single-universal-scope",.text "That overwrites finite boundaries."],.array [.text "each-declared-closure-scope-held",.text "Finite-complete and depth-independent claims retain their actual types."]])],.object [("key",.text "formal"),("question",.text "How are unmeasured formal rows treated?"),("choices",.array [.array [.text "invented-empirical-success",.text "That fabricates data."],.array [.text "explicit-formal-standing-boundary",.text "Formal-only rows remain unmeasured or operational as registered."]])],.object [("key",.text "controls"),("question",.text "What falsifies completeness?"),("choices",.array [.array [.text "omission-tolerated",.text "A missing row cannot close a vector."],.array [.text "omission-tamper-and-boundary-halt",.text "Any missing or changed identity, row, seal or control halts."]])],.object [("key",.text "extension"),("question",.text "Can this permanently close Materials?"),("choices",.array [.array [.text "permanent-lock",.text "A dated vector cannot bar discovery."],.array [.text "dated-complete-extension-open",.text "Later lawful claims require a successor vector."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-MAT-VALIDATION-MATERIAL-CLASS-PROCESSING-VECTOR-009"
  title := "Material-class and processing validation vector"
  branch := "materials"
  statement := "VALID-009 uniquely requires a complete member-by-member, receipt-bound, post-seal evidence vector across all 22 registered claims, retaining actual closure scopes, all outcomes and every explicit unmeasured boundary."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-MAT-CLASS-ARCHITECTED-CELLULAR-012", "SFT-MAT-CLASS-CEMENTITIOUS-CONCRETE-005", "SFT-MAT-CLASS-CERAMIC-SUBCLASSES-009", "SFT-MAT-CLASS-FIBRE-REINFORCED-006", "SFT-MAT-CLASS-FUNCTIONALLY-GRADED-011", "SFT-MAT-CLASS-HIGH-ENTROPY-BOUNDARY-003", "SFT-MAT-CLASS-INTERMETALLIC-ORDER-002", "SFT-MAT-CLASS-METALLIC-GLASS-008", "SFT-MAT-CLASS-PARTICLE-REINFORCED-007", "SFT-MAT-CLASS-POLYMER-SUBCLASSES-010", "SFT-MAT-CLASS-REFRACTORY-UHT-004", "SFT-MAT-CLASS-SOLID-SOLUTION-ALLOY-001", "SFT-MAT-PROC-ADDITIVE-BUILD-004", "SFT-MAT-PROC-CASTING-HISTORY-001", "SFT-MAT-PROC-EPITAXY-MATCHING-006", "SFT-MAT-PROC-FORMING-TEXTURE-002", "SFT-MAT-PROC-JOINING-INTERFACE-007", "SFT-MAT-PROC-MACHINING-DAMAGE-003", "SFT-MAT-PROC-POLYMER-ORIENTATION-008", "SFT-MAT-PROC-POWDER-COMPACTION-009", "SFT-MAT-PROC-THIN-FILM-GROWTH-005", "SFT-MAT-PROC-WINDOW-PROVENANCE-010", "SFT-MAT-VALIDATION-OPTICAL-PHOTONIC-VECTOR-008"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-VALIDATION-MATERIAL-CLASS-PROCESSING-VECTOR-009",.text generationRule,candidateRecord c])

def censusData : SFT.Engine.CandidateCensus where
  generationRule := generationRule
  grammarBoundary := grammarBoundary
  expectedCardinality := .ofNat candidates.length
  completenessCertificateHash := SFT.Foundation.AdmissionControls.admissionIdentity completenessRecord
  candidates := candidates.map generatedCandidateData

def census : Value := SFT.Engine.censusValue censusData

def decisionData (c : Candidate) : SFT.Engine.CandidateDecision where
  candidateId := candidateId c
  survives := survives c
  reason := decisionReason c
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-VALIDATION-MATERIAL-CLASS-PROCESSING-VECTOR-009",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

def decision (c : Candidate) : Value := SFT.Engine.decisionValue (decisionData c)

def decideCandidate (candidate : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision :=
  match candidates.find? (fun c => SFT.Host.Text.equal (candidateId c) candidate.candidateId) with
  | some c => .ok (decisionData c)
  | none => .error "StopIteration"

def closureData (decisions : List SFT.Engine.CandidateDecision) : SFT.Engine.ClosureEvidence where
  scope := .depthIndependent
  exactBoundary := grammarBoundary
  minimalityPassed := true
  namedShapeUniquenessPassed := true
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [MatValidClassesEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity MatValidClassesEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Materials.MatValidClassesEntryEvidence
