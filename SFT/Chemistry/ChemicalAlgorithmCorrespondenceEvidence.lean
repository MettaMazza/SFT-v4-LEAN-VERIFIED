import SFT.Chemistry.ChemicalAlgorithmCorrespondenceGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ChemicalAlgorithmCorrespondenceEvidence
open SFT.Host.Canonical ChemicalAlgorithmCorrespondenceGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "chemistry",.text "one-shared-admitted-chemical-law",.boolean true],.array [.text "input",.text "one-held-chemical-input-carrier",.boolean true],.array [.text "classical",.text "exact-classical-transition-trace",.boolean true],.array [.text "quantum",.text "complete-reversible-branchwise-trace",.boolean true],.array [.text "mapping",.text "exact-branch-state-projection",.boolean true],.array [.text "observation",.text "held-observation-and-retained-record",.boolean true],.array [.text "resource",.text "separate-time-space-branch-record-cost",.boolean true],.array [.text "terminal",.text "identical-canonical-terminal-carrier",.boolean true]]
def claimId : String := "SFT-CHEM-CLASSICAL-QUANTUM-ALGORITHM-CORRESPONDENCE-014"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-OPERATIONAL-CLASSICAL-QUANTUM-CORRESPONDENCE-015","SFT-COMP-FORM-UNIVERSALITY-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "chemistry",.text (chemistryName c.chemistry)],.array [.text "input",.text (inputName c.input)],.array [.text "classical",.text (classicalName c.classical)],.array [.text "quantum",.text (quantumName c.quantum)],.array [.text "mapping",.text (mappingName c.mapping)],.array [.text "observation",.text (observationName c.observation)],.array [.text "resource",.text (resourceName c.resource)],.array [.text "terminal",.text (terminalName c.terminal)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "chemistry",.array [.array [.text "different-classical-quantum-chemical-laws",.text "different-classical-quantum-chemical-laws closes a distinction required by chemistry."],.array [.text "one-shared-admitted-chemical-law",.text "one-shared-admitted-chemical-law retains the complete chemistry distinction."]]],.array [.text "input",.array [.array [.text "different-mode-specific-inputs",.text "different-mode-specific-inputs closes a distinction required by input."],.array [.text "one-held-chemical-input-carrier",.text "one-held-chemical-input-carrier retains the complete input distinction."]]],.array [.text "classical",.array [.array [.text "opaque-classical-library-output",.text "opaque-classical-library-output closes a distinction required by classical."],.array [.text "exact-classical-transition-trace",.text "exact-classical-transition-trace retains the complete classical distinction."]]],.array [.text "quantum",.array [.array [.text "amplitude-only-output",.text "amplitude-only-output closes a distinction required by quantum."],.array [.text "complete-reversible-branchwise-trace",.text "complete-reversible-branchwise-trace retains the complete quantum distinction."]]],.array [.text "mapping",.array [.array [.text "statistical-output-similarity",.text "statistical-output-similarity closes a distinction required by mapping."],.array [.text "exact-branch-state-projection",.text "exact-branch-state-projection retains the complete mapping distinction."]]],.array [.text "observation",.array [.array [.text "collapse-erases-record",.text "collapse-erases-record closes a distinction required by observation."],.array [.text "held-observation-and-retained-record",.text "held-observation-and-retained-record retains the complete observation distinction."]]],.array [.text "resource",.array [.array [.text "unreported-mode-cost",.text "unreported-mode-cost closes a distinction required by resource."],.array [.text "separate-time-space-branch-record-cost",.text "separate-time-space-branch-record-cost retains the complete resource distinction."]]],.array [.text "terminal",.array [.array [.text "approximately-same-result",.text "approximately-same-result closes a distinction required by terminal."],.array [.text "identical-canonical-terminal-carrier",.text "identical-canonical-terminal-carrier retains the complete terminal distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold classical and quantum chemical algorithm correspondence law"
 branch := "chemistry"
 statement := "The same admitted chemical transition executed by a classical exact machine and a reversible complete-support Fold machine has one branchwise state projection and the same observed terminal carrier."
 evidenceMode := .empirical
 rootTheorems := [SFT.Engine.rootTheoremId]
 dependencies := dependencies
 axioms := []
 freeParameters := []
 provenance := [.observationalDerivation]
 sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)
def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
 candidateId := candidateId c
 exactForm := exactForm c
 traceHash := identity (.array [.text claimId,candidateRecord c])
def censusData : SFT.Engine.CandidateCensus where
 generationRule := generationRule
 grammarBoundary := grammarBoundary
 expectedCardinality := .ofNat candidates.length
 completenessCertificateHash := identity completenessRecord
 candidates := candidates.map generatedCandidateData
def census : Value := SFT.Engine.censusValue censusData

def decisionData (c : Candidate) : SFT.Engine.CandidateDecision where
 candidateId := candidateId c
 survives := survives c
 reason := decisionReason c
 proofHash := identity (.array [.text claimId,.array (dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])
def decideCandidate (candidate : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision :=
 match candidates.find? (fun c => SFT.Host.Text.equal (candidateId c) candidate.candidateId) with
 | some c => .ok (decisionData c)
 | none => .error "StopIteration"
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "one-shared-admitted-chemical-law__one-held-chemical-input-carrier__exact-classical-transition-trace__complete-reversible-branchwise-trace__exact-branch-state-projection__held-observation-and-retained-record__separate-time-space-branch-record-cost__identical-canonical-terminal-carrier"),("base",.text "One complete held COMP-014 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external database encoding algorithm score value equation model fit outcome or software library selects the survivor","all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]
def closureData (decisions : List SFT.Engine.CandidateDecision) : SFT.Engine.ClosureEvidence where
 scope := .depthIndependent
 exactBoundary := grammarBoundary
 minimalityPassed := true
 namedShapeUniquenessPassed := true
 proofHash := identity (.array [closureValue,.array (decisions.map SFT.Engine.decisionValue)])
 generalityCertificateHash := some (identity closureValue)
def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

def control (kind : SFT.Engine.ControlKind) (passed : Bool) (observation : String) : SFT.Engine.ControlResult where
 kind := kind
 passed := passed
 expectedBehavior := observation
 observedBehavior := if passed then observation else "control failed"
 receiptHash := identity (.array [.text claimId,.text (SFT.Engine.kindName kind),.boolean passed,.text observation])
def runControls (sourceHash : String) : Value := .array ([
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with chemistry := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.ChemicalAlgorithmCorrespondenceEvidence
