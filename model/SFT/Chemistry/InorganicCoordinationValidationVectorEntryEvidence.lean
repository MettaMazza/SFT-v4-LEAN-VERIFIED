import SFT.Foundation.AdmissionControls
import SFT.Chemistry.InorganicCoordinationValidationVectorEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.InorganicCoordinationValidationVectorEntryEvidence
open SFT.Host.Canonical InorganicCoordinationValidationVectorEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "authority",.text (authorityName c.authority)],.array [.text "relation",.text (relationName c.relation)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "results",.text (resultsName c.results)],.array [.text "closure",.text (closureName c.closure)],.array [.text "formal",.text (formalName c.formal)],.array [.text "controls",.text (controlsName c.controls)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "authority"),("question",.text "What is validated?"),("choices",.array [.array [.text "selected-headline",.text "A headline omits the evidence surface."],.array [.text "complete-receipt-bound-membership",.text "Every registered member retains its receipt and evidence files."]])],.object [("key",.text "relation"),("question",.text "What relation survives?"),("choices",.array [.array [.text "aggregate-score-or-fit",.text "A score or fit can hide distinct failures."],.array [.text "complete-valid-007-typed-evidence-vector",.text "The complete typed vector is retained member by member."]])],.object [("key",.text "custody"),("question",.text "When is evidence opened?"),("choices",.array [.array [.text "outcomes-in-forcing",.text "Outcome access may select the law."],.array [.text "sealed-law-then-capability-closed-release",.text "The law emits only a membership-completeness prediction before target release."]])],.object [("key",.text "results"),("question",.text "Which rows survive?"),("choices",.array [.array [.text "favourable-only",.text "Selective evidence invalidates the vector."],.array [.text "favourable-adverse-absent-unavailable-unresolved",.text "All status classes remain source-custodied."]])],.object [("key",.text "closure"),("question",.text "How is claim scope retained?"),("choices",.array [.array [.text "single-universal-scope",.text "That overwrites finite boundaries."],.array [.text "each-declared-closure-scope-held",.text "Finite-complete and depth-independent claims retain their actual types."]])],.object [("key",.text "formal"),("question",.text "How are unmeasured formal rows treated?"),("choices",.array [.array [.text "invented-empirical-success",.text "That fabricates data."],.array [.text "explicit-formal-standing-boundary",.text "Formal-only rows remain unmeasured or operational as registered."]])],.object [("key",.text "controls"),("question",.text "What falsifies completeness?"),("choices",.array [.array [.text "omission-tolerated",.text "A missing row cannot close a vector."],.array [.text "omission-tamper-and-boundary-halt",.text "Any missing or changed identity, row, seal or control halts."]])],.object [("key",.text "extension"),("question",.text "Can this permanently close Chemistry?"),("choices",.array [.array [.text "permanent-lock",.text "A dated vector cannot bar discovery."],.array [.text "dated-complete-extension-open",.text "Later lawful claims require a successor vector."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-CHEM-VALIDATION-INORGANIC-COORDINATION-VECTOR-007"
  title := "Substantial inorganic and coordination validation vector"
  branch := "chemistry"
  statement := "The complete frozen inorganic, coordination, organometallic and Smithium structure vector retains every one of its 39 named Chemistry claim memberships, current receipts, controls, target-custody records, sources, measurements, adverse rows and explicit formal-only boundaries without aggregate scoring or omission."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-CHEM-COMPLEX-SPIN-STATE-ORDER-007", "SFT-CHEM-CONFIGURATION-ORDER-PATH-011", "SFT-CHEM-COORDINATION-ENTITY-RETAINED-IDENTITY-001", "SFT-CHEM-COORDINATION-GEOMETRY-HELD-ORIENTATION-004", "SFT-CHEM-COORDINATION-ISOMERISM-EQUIVALENCE-005", "SFT-CHEM-COORDINATION-NUMBER-INCIDENCE-COUNT-002", "SFT-CHEM-DEFECT-NONSTOICHIOMETRY-016", "SFT-CHEM-ELECTRON-COUNT-SPIN-002", "SFT-CHEM-INORGANIC-ACID-BASE-REDOX-NETWORK-017", "SFT-CHEM-INORGANIC-COLOUR-ELECTRONIC-TRANSITION-008", "SFT-CHEM-INORGANIC-MAGNETIC-STATE-009", "SFT-CHEM-INSERTION-ELIMINATION-PATHWAY-013", "SFT-CHEM-JOINT-CORRELATION-DISSOCIATION-007", "SFT-CHEM-LIGAND-DENTICITY-CHELATION-TOPOLOGY-003", "SFT-CHEM-LIGAND-STATE-SPLITTING-006", "SFT-CHEM-METAL-CLUSTER-BONDING-014", "SFT-CHEM-MOLECULAR-EXCLUSION-EXCHANGE-006", "SFT-CHEM-MOLECULAR-MAGNETIC-RESPONSE-012", "SFT-CHEM-MOLECULAR-QUANTUM-MEASUREMENT-REDUCTION-014", "SFT-CHEM-MOLECULAR-STATE-TRANSITION-009", "SFT-CHEM-MULTICENTRE-DELOCALIZED-SUPPORT-008", "SFT-CHEM-NUCLEAR-ELECTRONIC-COMPOSITION-012", "SFT-CHEM-ORBITAL-SUPPORT-OCCUPANCY-003", "SFT-CHEM-ORGANOMETALLIC-ELECTRON-ACCOUNTING-011", "SFT-CHEM-ORGANOMETALLIC-METAL-CARBON-BOND-010", "SFT-CHEM-OXIDATIVE-ADDITION-REDUCTIVE-ELIMINATION-012", "SFT-CHEM-RESOLVED-ROVIBRONIC-SPIN-COMPOSITION-013", "SFT-CHEM-SELECTION-RULE-STRUCTURE-010", "SFT-CHEM-SMITHIUM-CHEMICAL-SEPARATION-001", "SFT-CHEM-SMITHIUM-DECAY-CHANNEL-LEDGER-001", "SFT-CHEM-SMITHIUM-ION-OXIDATION-LADDER-001", "SFT-CHEM-SMITHIUM-JOINT-DETECTION-001", "SFT-CHEM-SMITHIUM-LIFETIME-BOUNDARY-001", "SFT-CHEM-SMITHIUM-SPECTROSCOPIC-CLASSES-001", "SFT-CHEM-SMITHIUM-SYNTHESIS-CONSERVATION-001", "SFT-CHEM-SOLID-STATE-LOCAL-COORDINATION-015", "SFT-CHEM-STATE-ENERGY-ORDER-004", "SFT-CHEM-STATE-SYMMETRY-DEGENERACY-005", "SFT-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001", "SFT-CHEM-VALIDATION-ELECTROCHEMICAL-VECTOR-006"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-INORGANIC-COORDINATION-VECTOR-007",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-INORGANIC-COORDINATION-VECTOR-007",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [InorganicCoordinationValidationVectorEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity InorganicCoordinationValidationVectorEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Chemistry.InorganicCoordinationValidationVectorEntryEvidence
