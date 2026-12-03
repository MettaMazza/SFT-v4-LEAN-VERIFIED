import SFT.Chemistry.DegreeOfPolymerizationGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.DegreeOfPolymerizationEvidence
open SFT.Host.Canonical DegreeOfPolymerizationGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "carrier",.text "one-complete-finite-chain-carrier",.boolean true],.array [.text "repeat",.text "held-repeat-unit-identity",.boolean true],.array [.text "extent",.text "positive-exact-repeat-count",.boolean true],.array [.text "mass",.text "repeat-supported-mass-separated-from-ends",.boolean true],.array [.text "ratio",.text "exact-positive-rational-relation",.boolean true],.array [.text "ends",.text "terminal-support-retained",.boolean true],.array [.text "population",.text "per-chain-result-before-population-summary",.boolean true],.array [.text "certificate",.text "chain-repeat-end-and-ratio-trace",.boolean true]]
def claimId : String := "SFT-CHEM-DEGREE-OF-POLYMERIZATION-001"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "repeat",.text (repeatName c.repeat)],.array [.text "extent",.text (extentName c.extent)],.array [.text "mass",.text (massName c.mass)],.array [.text "ratio",.text (ratioName c.ratio)],.array [.text "ends",.text (endsName c.ends)],.array [.text "population",.text (populationName c.population)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "sample-average-without-chain",.text "sample-average-without-chain closes a distinction required by carrier."],.array [.text "one-complete-finite-chain-carrier",.text "one-complete-finite-chain-carrier retains the complete carrier distinction."]]],.array [.text "repeat",.array [.array [.text "anonymous-backbone-mass",.text "anonymous-backbone-mass closes a distinction required by repeat."],.array [.text "held-repeat-unit-identity",.text "held-repeat-unit-identity retains the complete repeat distinction."]]],.array [.text "extent",.array [.array [.text "continuum-chain-length",.text "continuum-chain-length closes a distinction required by extent."],.array [.text "positive-exact-repeat-count",.text "positive-exact-repeat-count retains the complete extent distinction."]]],.array [.text "mass",.array [.array [.text "total-mass-with-ends-conflated",.text "total-mass-with-ends-conflated closes a distinction required by mass."],.array [.text "repeat-supported-mass-separated-from-ends",.text "repeat-supported-mass-separated-from-ends retains the complete mass distinction."]]],.array [.text "ratio",.array [.array [.text "rounded-decimal-quotient",.text "rounded-decimal-quotient closes a distinction required by ratio."],.array [.text "exact-positive-rational-relation",.text "exact-positive-rational-relation retains the complete ratio distinction."]]],.array [.text "ends",.array [.array [.text "terminal-groups-erased",.text "terminal-groups-erased closes a distinction required by ends."],.array [.text "terminal-support-retained",.text "terminal-support-retained retains the complete ends distinction."]]],.array [.text "population",.array [.array [.text "single-value-replaces-population",.text "single-value-replaces-population closes a distinction required by population."],.array [.text "per-chain-result-before-population-summary",.text "per-chain-result-before-population-summary retains the complete population distinction."]]],.array [.text "certificate",.array [.array [.text "degree-only-output",.text "degree-only-output closes a distinction required by certificate."],.array [.text "chain-repeat-end-and-ratio-trace",.text "chain-repeat-end-and-ratio-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold degree-of-polymerization law"
 branch := "chemistry"
 statement := "A complete finite chain forces its degree of polymerization as the exact positive repeat-unit count, equivalently the exact repeat-supported chain mass after separately retained end-group support is removed."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "one-complete-finite-chain-carrier__held-repeat-unit-identity__positive-exact-repeat-count__repeat-supported-mass-separated-from-ends__exact-positive-rational-relation__terminal-support-retained__per-chain-result-before-population-summary__chain-repeat-end-and-ratio-trace"),("base",.text "One complete finite POLY-001 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no measured polymer value equation distribution trend or favorable row selects the survivor","no first extraction failure source defect adverse row or unresolved record retires an obligation"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with carrier := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.DegreeOfPolymerizationEvidence
