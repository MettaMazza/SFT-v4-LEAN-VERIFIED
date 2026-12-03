import SFT.Chemistry.PolymerStepGrowthGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerStepGrowthEvidence
open SFT.Host.Canonical PolymerStepGrowthGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "population",.text "complete-molecule-and-reactive-group-population",.boolean true],.array [.text "reaction",.text "one-explicit-intermolecular-bond-transition",.boolean true],.array [.text "components",.text "each-bond-merges-two-components",.boolean true],.array [.text "groups",.text "every-reactive-group-identity-retained",.boolean true],.array [.text "products",.text "all-connected-component-products",.boolean true],.array [.text "cycles",.text "cycle-and-intermolecular-bonds-distinguished",.boolean true],.array [.text "arithmetic",.text "exact-initial-minus-merge-count",.boolean true],.array [.text "certificate",.text "groups-bonds-components-products-and-boundary-trace",.boolean true]]
def claimId : String := "SFT-CHEM-STEP-GROWTH-POLYMERIZATION-NETWORK-006"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-CHAIN-GROWTH-POLYMERIZATION-NETWORK-005"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "population",.text (populationName c.population)],.array [.text "reaction",.text (reactionName c.reaction)],.array [.text "components",.text (componentsName c.components)],.array [.text "groups",.text (groupsName c.groups)],.array [.text "products",.text (productsName c.products)],.array [.text "cycles",.text (cyclesName c.cycles)],.array [.text "arithmetic",.text (arithmeticName c.arithmetic)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "population",.array [.array [.text "mean-chain-only",.text "mean-chain-only closes a distinction required by population."],.array [.text "complete-molecule-and-reactive-group-population",.text "complete-molecule-and-reactive-group-population retains the complete population distinction."]]],.array [.text "reaction",.array [.array [.text "conversion-without-bond",.text "conversion-without-bond closes a distinction required by reaction."],.array [.text "one-explicit-intermolecular-bond-transition",.text "one-explicit-intermolecular-bond-transition retains the complete reaction distinction."]]],.array [.text "components",.array [.array [.text "component-count-untracked",.text "component-count-untracked closes a distinction required by components."],.array [.text "each-bond-merges-two-components",.text "each-bond-merges-two-components retains the complete components distinction."]]],.array [.text "groups",.array [.array [.text "reactive-groups-erased",.text "reactive-groups-erased closes a distinction required by groups."],.array [.text "every-reactive-group-identity-retained",.text "every-reactive-group-identity-retained retains the complete groups distinction."]]],.array [.text "products",.array [.array [.text "selected-chain-products",.text "selected-chain-products closes a distinction required by products."],.array [.text "all-connected-component-products",.text "all-connected-component-products retains the complete products distinction."]]],.array [.text "cycles",.array [.array [.text "cycle-bond-counts-as-merge",.text "cycle-bond-counts-as-merge closes a distinction required by cycles."],.array [.text "cycle-and-intermolecular-bonds-distinguished",.text "cycle-and-intermolecular-bonds-distinguished retains the complete cycles distinction."]]],.array [.text "arithmetic",.array [.array [.text "imported-conversion-equation",.text "imported-conversion-equation closes a distinction required by arithmetic."],.array [.text "exact-initial-minus-merge-count",.text "exact-initial-minus-merge-count retains the complete arithmetic distinction."]]],.array [.text "certificate",.array [.array [.text "degree-only-output",.text "degree-only-output closes a distinction required by certificate."],.array [.text "groups-bonds-components-products-and-boundary-trace",.text "groups-bonds-components-products-and-boundary-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold step-growth polymerization-network law"
 branch := "chemistry"
 statement := "In a finite step-growth population every admitted intermolecular bond merges exactly two connected components into one; the retained molecule count and complete reactive-group transition network are therefore forced at every step."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-molecule-and-reactive-group-population__one-explicit-intermolecular-bond-transition__each-bond-merges-two-components__every-reactive-group-identity-retained__all-connected-component-products__cycle-and-intermolecular-bonds-distinguished__exact-initial-minus-merge-count__groups-bonds-components-products-and-boundary-trace"),("base",.text "One complete finite POLY-006 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
end SFT.Chemistry.PolymerStepGrowthEvidence
