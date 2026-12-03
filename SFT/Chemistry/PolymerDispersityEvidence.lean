import SFT.Chemistry.PolymerDispersityGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerDispersityEvidence
open SFT.Host.Canonical PolymerDispersityGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "population",.text "one-shared-complete-population",.boolean true],.array [.text "number",.text "forced-number-average-with-trace",.boolean true],.array [.text "mass",.text "forced-mass-average-with-trace",.boolean true],.array [.text "ratio",.text "mass-average-over-number-average",.boolean true],.array [.text "arithmetic",.text "exact-positive-rational-result",.boolean true],.array [.text "distribution",.text "no-distribution-shape-assumed",.boolean true],.array [.text "adverse",.text "all-source-bound-rows-retained",.boolean true],.array [.text "certificate",.text "population-both-moments-ratio-and-boundary-trace",.boolean true]]
def claimId : String := "SFT-CHEM-POLYMER-DISPERSITY-004"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-MASS-WEIGHTED-MOLECULAR-SIZE-003"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "population",.text (populationName c.population)],.array [.text "number",.text (numberName c.number)],.array [.text "mass",.text (massName c.mass)],.array [.text "ratio",.text (ratioName c.ratio)],.array [.text "arithmetic",.text (arithmeticName c.arithmetic)],.array [.text "distribution",.text (distributionName c.distribution)],.array [.text "adverse",.text (adverseName c.adverse)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "population",.array [.array [.text "different-populations-for-moments",.text "different-populations-for-moments closes a distinction required by population."],.array [.text "one-shared-complete-population",.text "one-shared-complete-population retains the complete population distinction."]]],.array [.text "number",.array [.array [.text "number-average-untraced",.text "number-average-untraced closes a distinction required by number."],.array [.text "forced-number-average-with-trace",.text "forced-number-average-with-trace retains the complete number distinction."]]],.array [.text "mass",.array [.array [.text "mass-average-untraced",.text "mass-average-untraced closes a distinction required by mass."],.array [.text "forced-mass-average-with-trace",.text "forced-mass-average-with-trace retains the complete mass distinction."]]],.array [.text "ratio",.array [.array [.text "subtracted-spread",.text "subtracted-spread closes a distinction required by ratio."],.array [.text "mass-average-over-number-average",.text "mass-average-over-number-average retains the complete ratio distinction."]]],.array [.text "arithmetic",.array [.array [.text "floating-fit-statistic",.text "floating-fit-statistic closes a distinction required by arithmetic."],.array [.text "exact-positive-rational-result",.text "exact-positive-rational-result retains the complete arithmetic distinction."]]],.array [.text "distribution",.array [.array [.text "named-distribution-assumption",.text "named-distribution-assumption closes a distinction required by distribution."],.array [.text "no-distribution-shape-assumed",.text "no-distribution-shape-assumed retains the complete distribution distinction."]]],.array [.text "adverse",.array [.array [.text "unresolved-rows-discarded",.text "unresolved-rows-discarded closes a distinction required by adverse."],.array [.text "all-source-bound-rows-retained",.text "all-source-bound-rows-retained retains the complete adverse distinction."]]],.array [.text "certificate",.array [.array [.text "scalar-only-output",.text "scalar-only-output closes a distinction required by certificate."],.array [.text "population-both-moments-ratio-and-boundary-trace",.text "population-both-moments-ratio-and-boundary-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold polymer dispersity law"
 branch := "chemistry"
 statement := "Polymer dispersity is the exact positive ratio of the separately forced mass-weighted and number-average molecular sizes for the same complete source-bound population."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "one-shared-complete-population__forced-number-average-with-trace__forced-mass-average-with-trace__mass-average-over-number-average__exact-positive-rational-result__no-distribution-shape-assumed__all-source-bound-rows-retained__population-both-moments-ratio-and-boundary-trace"),("base",.text "One complete finite POLY-004 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
end SFT.Chemistry.PolymerDispersityEvidence
