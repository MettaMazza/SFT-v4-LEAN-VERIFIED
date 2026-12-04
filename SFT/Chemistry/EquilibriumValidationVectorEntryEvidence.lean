import SFT.Foundation.AdmissionControls
import SFT.Chemistry.EquilibriumValidationVectorEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.EquilibriumValidationVectorEntryEvidence
open SFT.Host.Canonical EquilibriumValidationVectorEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "authority",.text (authorityName c.authority)],.array [.text "relation",.text (relationName c.relation)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "results",.text (resultsName c.results)],.array [.text "closure",.text (closureName c.closure)],.array [.text "formal",.text (formalName c.formal)],.array [.text "controls",.text (controlsName c.controls)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "authority"),("question",.text "What is validated?"),("choices",.array [.array [.text "selected-headline",.text "A headline omits the evidence surface."],.array [.text "complete-receipt-bound-membership",.text "Every registered member retains its receipt and evidence files."]])],.object [("key",.text "relation"),("question",.text "What relation survives?"),("choices",.array [.array [.text "aggregate-score-or-fit",.text "A score or fit can hide distinct failures."],.array [.text "complete-valid-003-typed-evidence-vector",.text "The complete typed vector is retained member by member."]])],.object [("key",.text "custody"),("question",.text "When is evidence opened?"),("choices",.array [.array [.text "outcomes-in-forcing",.text "Outcome access may select the law."],.array [.text "sealed-law-then-capability-closed-release",.text "The law emits only a membership-completeness prediction before target release."]])],.object [("key",.text "results"),("question",.text "Which rows survive?"),("choices",.array [.array [.text "favourable-only",.text "Selective evidence invalidates the vector."],.array [.text "favourable-adverse-absent-unavailable-unresolved",.text "All status classes remain source-custodied."]])],.object [("key",.text "closure"),("question",.text "How is claim scope retained?"),("choices",.array [.array [.text "single-universal-scope",.text "That overwrites finite boundaries."],.array [.text "each-declared-closure-scope-held",.text "Finite-complete and depth-independent claims retain their actual types."]])],.object [("key",.text "formal"),("question",.text "How are unmeasured formal rows treated?"),("choices",.array [.array [.text "invented-empirical-success",.text "That fabricates data."],.array [.text "explicit-formal-standing-boundary",.text "Formal-only rows remain unmeasured or operational as registered."]])],.object [("key",.text "controls"),("question",.text "What falsifies completeness?"),("choices",.array [.array [.text "omission-tolerated",.text "A missing row cannot close a vector."],.array [.text "omission-tamper-and-boundary-halt",.text "Any missing or changed identity, row, seal or control halts."]])],.object [("key",.text "extension"),("question",.text "Can this permanently close Chemistry?"),("choices",.array [.array [.text "permanent-lock",.text "A dated vector cannot bar discovery."],.array [.text "dated-complete-extension-open",.text "Later lawful claims require a successor vector."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-CHEM-VALIDATION-EQUILIBRIUM-VECTOR-003"
  title := "Substantial equilibrium validation vector"
  branch := "chemistry"
  statement := "The complete frozen chemical, solution and phase equilibrium vector retains every one of its 18 named Chemistry claim memberships, current receipts, controls, target-custody records, sources, measurements, adverse rows and explicit formal-only boundaries without aggregate scoring or omission."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-CHEM-ACTIVITY-NONIDEAL-COMPOSITION-009", "SFT-CHEM-CELL-POTENTIAL-COMPOSITION-003", "SFT-CHEM-CHEMICAL-POTENTIAL-EQUIVALENT-COMPONENT-008", "SFT-CHEM-COLLIGATIVE-COMPOSITION-RESPONSE-014", "SFT-CHEM-CONCENTRATION-DEPENDENT-POTENTIAL-004", "SFT-CHEM-ELECTRODE-POTENTIAL-CHEMICAL-RELATION-002", "SFT-CHEM-EQ-CHEMICAL-001", "SFT-CHEM-EQUILIBRIUM-BOND-LENGTH-001", "SFT-CHEM-EQUILIBRIUM-ISOTOPE-FRACTIONATION-007", "SFT-CHEM-FREE-ENERGY-EQUIVALENT-DIRECTION-007", "SFT-CHEM-FUGACITY-EQUIVALENT-GAS-MIXTURE-010", "SFT-CHEM-MULTICOMPONENT-PHASE-DIAGRAM-013", "SFT-CHEM-ONE-COMPONENT-PHASE-BOUNDARY-012", "SFT-CHEM-PHASE-RULE-STRUCTURAL-011", "SFT-CHEM-RADIOCHEMICAL-EQUILIBRIUM-005", "SFT-CHEM-REVERSIBLE-KINETIC-EQUILIBRIUM-CORRESPONDENCE-009", "SFT-CHEM-SOLUTION-EQUILIBRIUM-001", "SFT-CHEM-SOLVATION-DISSOLUTION-FREE-ORDER-015", "SFT-CHEM-VALIDATION-THERMOCHEMICAL-VECTOR-002"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-EQUILIBRIUM-VECTOR-003",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-EQUILIBRIUM-VECTOR-003",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [EquilibriumValidationVectorEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity EquilibriumValidationVectorEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Chemistry.EquilibriumValidationVectorEntryEvidence
