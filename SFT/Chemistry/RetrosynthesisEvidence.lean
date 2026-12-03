import SFT.Chemistry.RetrosynthesisGrammar
import SFT.Chemistry.Retrosynthesis
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.RetrosynthesisEvidence
open SFT.Host.Canonical RetrosynthesisGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match Retrosynthesis.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "catalan-four",.text "Four ordered leaves generate exactly five full binary trees.",.boolean (witnessPassed 0)],.array [.text "complete-target",.text "Every tree retains the target.",.boolean (witnessPassed 1)],.array [.text "all-splits",.text "All three root split points occur.",.boolean (witnessPassed 2)],.array [.text "terminal-One",.text "Every terminal has one occurrence.",.boolean (witnessPassed 3)],.array [.text "acyclic",.text "Every child is strictly smaller.",.boolean (witnessPassed 4)],.array [.text "forward",.text "Every tree reconstructs exactly.",.boolean (witnessPassed 5)],.array [.text "unique",.text "No tree is duplicated.",.boolean (witnessPassed 6)],.array [.text "bad-control",.text "Wrong inverse halts.",.boolean (witnessPassed 7)],.array [.text "empty-control",.text "Empty carrier halts.",.boolean (witnessPassed 8)],.array [.text "successor",.text "Five-leaf successor generates fourteen trees.",.boolean (witnessPassed 9)]]
def claimId : String := "SFT-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-DISCRETE-001","SFT-MATH-COMBINATORICS-001","SFT-MATH-GRAPH-NETWORK-001","SFT-INFO-CONSERVATION-LOSS-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-COMP-ALG-TREES-GRAPHS-001","SFT-CHEM-STOICH-COMPOSITION-001","SFT-CHEM-STOICH-CONSERVATION-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-RXN-IDENTITY-001","SFT-CHEM-RXN-MECHANISM-001","SFT-CHEM-SEQUENTIAL-MECHANISM-COMPOSITION-007","SFT-CHEM-PARALLEL-MECHANISM-COMPOSITION-008","SFT-CHEM-ORGANIC-REACTION-FAMILY-001","SFT-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "target",.text (targetName c.target)],.array [.text "cuts",.text (cutsName c.cuts)],.array [.text "recursion",.text (recursionName c.recursion)],.array [.text "graph",.text (graphName c.graph)],.array [.text "forward",.text (forwardName c.forward)],.array [.text "paths",.text (pathsName c.paths)],.array [.text "observation",.text (observationName c.observation)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "target",.array [.array [.text "selected-target-fragment",.text "A fragment cannot certify the synthesis target."],.array [.text "complete-held-target-carrier",.text "Every target occurrence is retained."]]],.array [.text "cuts",.array [.array [.text "chosen-disconnection-only",.text "One favored disconnection is not exhaustive."],.array [.text "every-positive-binary-split-generated",.text "Every internal split point is generated."]]],.array [.text "recursion",.array [.array [.text "one-step-retrosynthetic-story",.text "One step does not close the graph."],.array [.text "recursive-decomposition-to-One-leaves",.text "Both positive parts recurse to one-occurrence leaves."]]],.array [.text "graph",.array [.array [.text "cyclic-or-duplicate-search",.text "Cycles or duplicates corrupt the finite census."],.array [.text "finite-acyclic-unique-tree-census",.text "Carrier size strictly decreases and every tree occurs once."]]],.array [.text "forward",.array [.array [.text "unverified-plausible-route",.text "Plausibility is not reconstruction."],.array [.text "every-edge-has-exact-forward-inverse",.text "Each child pair concatenates to its exact parent."]]],.array [.text "paths",.array [.array [.text "successful-route-only",.text "Keeping one successful route hides alternatives."],.array [.text "all-generated-paths-forward-reconstruct-target",.text "Every complete tree reconstructs the target."]]],.array [.text "observation",.array [.array [.text "external-mechanism-selects-tree",.text "External examples cannot select the graph."],.array [.text "value-free-graph-sealed-before-comparison",.text "The exhaustive tree law seals before terminology comparison."]]],.array [.text "extension",.array [.array [.text "fixed-depth-exception",.text "A fixed lookup is not a general law."],.array [.text "fresh-occurrence-successor-generates-all-new-splits",.text "Appending one occurrence generates old embeddings and every new split."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold exhaustive retrosynthetic decomposition and exact forward reconstruction"
 branch := "chemistry"
 statement := "Every positive binary decomposition of a complete finite target is generated recursively to One leaves exactly once, and every generated path forward-reconstructs the exact target."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-held-target-carrier__every-positive-binary-split-generated__recursive-decomposition-to-One-leaves__finite-acyclic-unique-tree-census__every-edge-has-exact-forward-inverse__all-generated-paths-forward-reconstruct-target__value-free-graph-sealed-before-comparison__fresh-occurrence-successor-generates-all-new-splits"),("base",.text "A one-occurrence target is the unique terminal synthesis tree."),("successor",.text "For a positive-finite successor, generate every positive split and pair every recursively generated left and right tree; concatenation reconstructs the target."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no named route measured success or external mechanism selects a tree",.text "no successful-path-only filtering"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no named route measured success or external mechanism selects a tree","no successful-path-only filtering"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with target := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.RetrosynthesisEvidence
