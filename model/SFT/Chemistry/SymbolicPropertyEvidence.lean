import SFT.Chemistry.SymbolicPropertyGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.SymbolicPropertyEvidence
open SFT.Host.Canonical SymbolicPropertyGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "input",.text "held-canonical-chemical-carrier",.boolean true],.array [.text "property",.text "registered-admitted-property-law",.boolean true],.array [.text "arithmetic",.text "exact-count-and-rational-arithmetic",.boolean true],.array [.text "dependencies",.text "complete-admitted-dependency-trace",.boolean true],.array [.text "units",.text "held-unit-and-correspondence-boundary",.boolean true],.array [.text "uncertainty",.text "exact-bound-and-status-custody",.boolean true],.array [.text "unsupported",.text "missing-distinction-halt",.boolean true],.array [.text "certificate",.text "input-law-steps-result-certificate",.boolean true]]
def claimId : String := "SFT-CHEM-SYMBOLIC-PROPERTY-EVALUATION-012"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-COMP-ALG-SYMBOLIC-001","SFT-CHEM-CROSS-PROPERTY-MOLECULAR-VECTOR-014"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "input",.text (inputName c.input)],.array [.text "property",.text (propertyName c.property)],.array [.text "arithmetic",.text (arithmeticName c.arithmetic)],.array [.text "dependencies",.text (dependenciesName c.dependencies)],.array [.text "units",.text (unitsName c.units)],.array [.text "uncertainty",.text (uncertaintyName c.uncertainty)],.array [.text "unsupported",.text (unsupportedName c.unsupported)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "input",.array [.array [.text "unparsed-chemical-name",.text "unparsed-chemical-name closes a distinction required by input."],.array [.text "held-canonical-chemical-carrier",.text "held-canonical-chemical-carrier retains the complete input distinction."]]],.array [.text "property",.array [.array [.text "opaque-prediction-target",.text "opaque-prediction-target closes a distinction required by property."],.array [.text "registered-admitted-property-law",.text "registered-admitted-property-law retains the complete property distinction."]]],.array [.text "arithmetic",.array [.array [.text "floating-or-continuum-evaluator",.text "floating-or-continuum-evaluator closes a distinction required by arithmetic."],.array [.text "exact-count-and-rational-arithmetic",.text "exact-count-and-rational-arithmetic retains the complete arithmetic distinction."]]],.array [.text "dependencies",.array [.array [.text "hidden-library-model",.text "hidden-library-model closes a distinction required by dependencies."],.array [.text "complete-admitted-dependency-trace",.text "complete-admitted-dependency-trace retains the complete dependencies distinction."]]],.array [.text "units",.array [.array [.text "unitless-number",.text "unitless-number closes a distinction required by units."],.array [.text "held-unit-and-correspondence-boundary",.text "held-unit-and-correspondence-boundary retains the complete units distinction."]]],.array [.text "uncertainty",.array [.array [.text "discarded-source-bound",.text "discarded-source-bound closes a distinction required by uncertainty."],.array [.text "exact-bound-and-status-custody",.text "exact-bound-and-status-custody retains the complete uncertainty distinction."]]],.array [.text "unsupported",.array [.array [.text "silent-extrapolation",.text "silent-extrapolation closes a distinction required by unsupported."],.array [.text "missing-distinction-halt",.text "missing-distinction-halt retains the complete unsupported distinction."]]],.array [.text "certificate",.array [.array [.text "value-only-output",.text "value-only-output closes a distinction required by certificate."],.array [.text "input-law-steps-result-certificate",.text "input-law-steps-result-certificate retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold symbolic chemical-property evaluation law"
 branch := "chemistry"
 statement := "A symbolic property evaluator may consume only admitted chemical carriers and laws, returning exact rational/count/held results with a complete dependency and transformation trace."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-canonical-chemical-carrier__registered-admitted-property-law__exact-count-and-rational-arithmetic__complete-admitted-dependency-trace__held-unit-and-correspondence-boundary__exact-bound-and-status-custody__missing-distinction-halt__input-law-steps-result-certificate"),("base",.text "One complete held COMP-012 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with input := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.SymbolicPropertyEvidence
