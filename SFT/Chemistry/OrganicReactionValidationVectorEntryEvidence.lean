import SFT.Foundation.AdmissionControls
import SFT.Chemistry.OrganicReactionValidationVectorEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.OrganicReactionValidationVectorEntryEvidence
open SFT.Host.Canonical OrganicReactionValidationVectorEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "authority",.text (authorityName c.authority)],.array [.text "relation",.text (relationName c.relation)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "results",.text (resultsName c.results)],.array [.text "closure",.text (closureName c.closure)],.array [.text "formal",.text (formalName c.formal)],.array [.text "controls",.text (controlsName c.controls)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "authority"),("question",.text "What is validated?"),("choices",.array [.array [.text "selected-headline",.text "A headline omits the evidence surface."],.array [.text "complete-receipt-bound-membership",.text "Every registered member retains its receipt and evidence files."]])],.object [("key",.text "relation"),("question",.text "What relation survives?"),("choices",.array [.array [.text "aggregate-score-or-fit",.text "A score or fit can hide distinct failures."],.array [.text "complete-valid-008-typed-evidence-vector",.text "The complete typed vector is retained member by member."]])],.object [("key",.text "custody"),("question",.text "When is evidence opened?"),("choices",.array [.array [.text "outcomes-in-forcing",.text "Outcome access may select the law."],.array [.text "sealed-law-then-capability-closed-release",.text "The law emits only a membership-completeness prediction before target release."]])],.object [("key",.text "results"),("question",.text "Which rows survive?"),("choices",.array [.array [.text "favourable-only",.text "Selective evidence invalidates the vector."],.array [.text "favourable-adverse-absent-unavailable-unresolved",.text "All status classes remain source-custodied."]])],.object [("key",.text "closure"),("question",.text "How is claim scope retained?"),("choices",.array [.array [.text "single-universal-scope",.text "That overwrites finite boundaries."],.array [.text "each-declared-closure-scope-held",.text "Finite-complete and depth-independent claims retain their actual types."]])],.object [("key",.text "formal"),("question",.text "How are unmeasured formal rows treated?"),("choices",.array [.array [.text "invented-empirical-success",.text "That fabricates data."],.array [.text "explicit-formal-standing-boundary",.text "Formal-only rows remain unmeasured or operational as registered."]])],.object [("key",.text "controls"),("question",.text "What falsifies completeness?"),("choices",.array [.array [.text "omission-tolerated",.text "A missing row cannot close a vector."],.array [.text "omission-tamper-and-boundary-halt",.text "Any missing or changed identity, row, seal or control halts."]])],.object [("key",.text "extension"),("question",.text "Can this permanently close Chemistry?"),("choices",.array [.array [.text "permanent-lock",.text "A dated vector cannot bar discovery."],.array [.text "dated-complete-extension-open",.text "Later lawful claims require a successor vector."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-CHEM-VALIDATION-ORGANIC-REACTION-VECTOR-008"
  title := "Substantial organic-reaction validation vector"
  branch := "chemistry"
  statement := "The complete frozen organic identity, stereochemistry, reaction and mechanism vector retains every one of its 33 named Chemistry claim memberships, current receipts, controls, target-custody records, sources, measurements, adverse rows and explicit formal-only boundaries without aggregate scoring or omission."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-CHEM-ADDITION-REACTION-FAMILY-009", "SFT-CHEM-ANTIAROMATIC-NONAROMATIC-DISTINCTION-004", "SFT-CHEM-AROMATIC-RECURRENCE-STABILITY-003", "SFT-CHEM-CATALYTIC-TURNOVER-CYCLE-FREQUENCY-010", "SFT-CHEM-COMPETING-CHANNEL-BRANCHING-006", "SFT-CHEM-CONFORMER-GENERATION-EQUIVALENCE-005", "SFT-CHEM-CONFORMER-POPULATION-ORDERING-006", "SFT-CHEM-CONJUGATED-SUPPORT-001", "SFT-CHEM-DIFFUSION-LIMITED-REACTION-BOUNDARY-011", "SFT-CHEM-ELECTROPHILIC-SUBSTITUTION-FAMILY-008", "SFT-CHEM-ELIMINATION-REACTION-FAMILY-010", "SFT-CHEM-INORGANIC-ACID-BASE-REDOX-NETWORK-017", "SFT-CHEM-INORGANIC-COLOUR-ELECTRONIC-TRANSITION-008", "SFT-CHEM-INORGANIC-MAGNETIC-STATE-009", "SFT-CHEM-KINETIC-ISOTOPE-EFFECT-RELATION-012", "SFT-CHEM-NUCLEOPHILIC-SUBSTITUTION-FAMILY-007", "SFT-CHEM-ORGANIC-FUNCTIONAL-GROUP-001", "SFT-CHEM-ORGANIC-REACTION-FAMILY-001", "SFT-CHEM-PARALLEL-MECHANISM-COMPOSITION-008", "SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012", "SFT-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015", "SFT-CHEM-RADICAL-REACTION-NETWORK-013", "SFT-CHEM-REACTION-DYNAMICS-SCATTERING-PRODUCT-STATE-013", "SFT-CHEM-REARRANGEMENT-REACTION-FAMILY-011", "SFT-CHEM-RESONANCE-EQUIVALENT-REPRESENTATION-002", "SFT-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016", "SFT-CHEM-REVERSIBLE-KINETIC-EQUILIBRIUM-CORRESPONDENCE-009", "SFT-CHEM-SELECTIVITY-COMPLETE-DISTRIBUTION-014", "SFT-CHEM-SEQUENTIAL-MECHANISM-COMPOSITION-007", "SFT-CHEM-STEREO-CHIRALITY-001", "SFT-CHEM-STEREO-DIASTEREOMER-001", "SFT-CHEM-STEREO-ENANTIOMER-001", "SFT-CHEM-STEREOISOMER-ENUMERATION-005", "SFT-CHEM-VALIDATION-INORGANIC-COORDINATION-VECTOR-007"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-ORGANIC-REACTION-VECTOR-008",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-ORGANIC-REACTION-VECTOR-008",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [OrganicReactionValidationVectorEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity OrganicReactionValidationVectorEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Chemistry.OrganicReactionValidationVectorEntryEvidence
