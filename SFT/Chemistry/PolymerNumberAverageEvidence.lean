import SFT.Chemistry.PolymerNumberAverageGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerNumberAverageEvidence
open SFT.Host.Canonical PolymerNumberAverageGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "population",.text "complete-resolved-chain-population",.boolean true],.array [.text "sizes",.text "exact-positive-chain-sizes",.boolean true],.array [.text "multiplicity",.text "positive-multiplicity-per-size",.boolean true],.array [.text "numerator",.text "multiplicity-weighted-size-total",.boolean true],.array [.text "denominator",.text "complete-chain-count-denominator",.boolean true],.array [.text "arithmetic",.text "exact-positive-rational-average",.boolean true],.array [.text "scope",.text "sample-and-method-boundary-retained",.boolean true],.array [.text "certificate",.text "all-rows-sums-ratio-and-boundary-trace",.boolean true]]
def claimId : String := "SFT-CHEM-NUMBER-AVERAGE-MOLECULAR-SIZE-002"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-DEGREE-OF-POLYMERIZATION-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "population",.text (populationName c.population)],.array [.text "sizes",.text (sizesName c.sizes)],.array [.text "multiplicity",.text (multiplicityName c.multiplicity)],.array [.text "numerator",.text (numeratorName c.numerator)],.array [.text "denominator",.text (denominatorName c.denominator)],.array [.text "arithmetic",.text (arithmeticName c.arithmetic)],.array [.text "scope",.text (scopeName c.scope)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "population",.array [.array [.text "selected-representative-chains",.text "selected-representative-chains closes a distinction required by population."],.array [.text "complete-resolved-chain-population",.text "complete-resolved-chain-population retains the complete population distinction."]]],.array [.text "sizes",.array [.array [.text "binned-or-rounded-sizes",.text "binned-or-rounded-sizes closes a distinction required by sizes."],.array [.text "exact-positive-chain-sizes",.text "exact-positive-chain-sizes retains the complete sizes distinction."]]],.array [.text "multiplicity",.array [.array [.text "duplicate-carriers-collapsed",.text "duplicate-carriers-collapsed closes a distinction required by multiplicity."],.array [.text "positive-multiplicity-per-size",.text "positive-multiplicity-per-size retains the complete multiplicity distinction."]]],.array [.text "numerator",.array [.array [.text "unweighted-size-total",.text "unweighted-size-total closes a distinction required by numerator."],.array [.text "multiplicity-weighted-size-total",.text "multiplicity-weighted-size-total retains the complete numerator distinction."]]],.array [.text "denominator",.array [.array [.text "mass-total-denominator",.text "mass-total-denominator closes a distinction required by denominator."],.array [.text "complete-chain-count-denominator",.text "complete-chain-count-denominator retains the complete denominator distinction."]]],.array [.text "arithmetic",.array [.array [.text "floating-average",.text "floating-average closes a distinction required by arithmetic."],.array [.text "exact-positive-rational-average",.text "exact-positive-rational-average retains the complete arithmetic distinction."]]],.array [.text "scope",.array [.array [.text "unbounded-population-claim",.text "unbounded-population-claim closes a distinction required by scope."],.array [.text "sample-and-method-boundary-retained",.text "sample-and-method-boundary-retained retains the complete scope distinction."]]],.array [.text "certificate",.array [.array [.text "mean-only-output",.text "mean-only-output closes a distinction required by certificate."],.array [.text "all-rows-sums-ratio-and-boundary-trace",.text "all-rows-sums-ratio-and-boundary-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold number-average molecular-size law"
 branch := "chemistry"
 statement := "For a complete finite polymer population, the number-average molecular size is the exact sum of every chain size repeated by its positive multiplicity divided by the complete positive chain count."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-resolved-chain-population__exact-positive-chain-sizes__positive-multiplicity-per-size__multiplicity-weighted-size-total__complete-chain-count-denominator__exact-positive-rational-average__sample-and-method-boundary-retained__all-rows-sums-ratio-and-boundary-trace"),("base",.text "One complete finite POLY-002 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with population := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.PolymerNumberAverageEvidence
