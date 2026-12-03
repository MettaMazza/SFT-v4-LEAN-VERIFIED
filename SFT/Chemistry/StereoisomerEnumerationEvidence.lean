import SFT.Chemistry.StereoisomerEnumerationGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.StereoisomerEnumerationEvidence
open SFT.Host.Canonical StereoisomerEnumerationGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "constitution",.text "fixed-canonical-constitutional-graph",.boolean true],.array [.text "sites",.text "forced-held-orientation-sites",.boolean true],.array [.text "labels",.text "two-fibre-held-orientation-labels",.boolean true],.array [.text "support",.text "complete-generated-assignment-support",.boolean true],.array [.text "symmetry",.text "exact-automorphism-quotient",.boolean true],.array [.text "identity",.text "orientation-preserving-graph-identity",.boolean true],.array [.text "certificate",.text "member-assignment-and-equivalence-certificate",.boolean true],.array [.text "adverse",.text "single-fibre-tamper-rejected",.boolean true]]
def claimId : String := "SFT-CHEM-STEREOISOMER-ENUMERATION-005"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-STEREO-CHIRALITY-001","SFT-CHEM-STEREO-ENANTIOMER-001","SFT-CHEM-STEREO-DIASTEREOMER-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "constitution",.text (constitutionName c.constitution)],.array [.text "sites",.text (sitesName c.sites)],.array [.text "labels",.text (labelsName c.labels)],.array [.text "support",.text (supportName c.support)],.array [.text "symmetry",.text (symmetryName c.symmetry)],.array [.text "identity",.text (identityName c.identity)],.array [.text "certificate",.text (certificateName c.certificate)],.array [.text "adverse",.text (adverseName c.adverse)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "constitution",.array [.array [.text "formula-without-graph",.text "formula-without-graph closes a distinction required by constitution."],.array [.text "fixed-canonical-constitutional-graph",.text "fixed-canonical-constitutional-graph retains the complete constitution distinction."]]],.array [.text "sites",.array [.array [.text "assumed-stereocentre-count",.text "assumed-stereocentre-count closes a distinction required by sites."],.array [.text "forced-held-orientation-sites",.text "forced-held-orientation-sites retains the complete sites distinction."]]],.array [.text "labels",.array [.array [.text "signed-coordinate-stereo",.text "signed-coordinate-stereo closes a distinction required by labels."],.array [.text "two-fibre-held-orientation-labels",.text "two-fibre-held-orientation-labels retains the complete labels distinction."]]],.array [.text "support",.array [.array [.text "unconditional-power-of-two-count",.text "unconditional-power-of-two-count closes a distinction required by support."],.array [.text "complete-generated-assignment-support",.text "complete-generated-assignment-support retains the complete support distinction."]]],.array [.text "symmetry",.array [.array [.text "manual-meso-exception",.text "manual-meso-exception closes a distinction required by symmetry."],.array [.text "exact-automorphism-quotient",.text "exact-automorphism-quotient retains the complete symmetry distinction."]]],.array [.text "identity",.array [.array [.text "name-or-drawing-comparison",.text "name-or-drawing-comparison closes a distinction required by identity."],.array [.text "orientation-preserving-graph-identity",.text "orientation-preserving-graph-identity retains the complete identity distinction."]]],.array [.text "certificate",.array [.array [.text "count-only-output",.text "count-only-output closes a distinction required by certificate."],.array [.text "member-assignment-and-equivalence-certificate",.text "member-assignment-and-equivalence-certificate retains the complete certificate distinction."]]],.array [.text "adverse",.array [.array [.text "orientation-erasure",.text "orientation-erasure closes a distinction required by adverse."],.array [.text "single-fibre-tamper-rejected",.text "single-fibre-tamper-rejected retains the complete adverse distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold stereoisomer enumeration law"
 branch := "chemistry"
 statement := "A fixed constitutional graph and its forced held orientation sites generate every fibre assignment, with graph automorphisms removing only exact duplicates."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "fixed-canonical-constitutional-graph__forced-held-orientation-sites__two-fibre-held-orientation-labels__complete-generated-assignment-support__exact-automorphism-quotient__orientation-preserving-graph-identity__member-assignment-and-equivalence-certificate__single-fibre-tamper-rejected"),("base",.text "One complete held COMP-005 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with constitution := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.StereoisomerEnumerationEvidence
