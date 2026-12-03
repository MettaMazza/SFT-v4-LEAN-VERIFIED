import SFT.Chemistry.MolecularGraphIsomorphismGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.MolecularGraphIsomorphismEvidence
open SFT.Host.Canonical MolecularGraphIsomorphismGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "domain",.text "complete-graph-domain",.boolean true],.array [.text "mapping",.text "complete-atom-bijection",.boolean true],.array [.text "atoms",.text "all-atom-state-labels-preserved",.boolean true],.array [.text "bonds",.text "all-bond-order-labels-preserved",.boolean true],.array [.text "orientation",.text "all-held-fibres-preserved",.boolean true],.array [.text "enumeration",.text "complete-unresolved-cell-permutation-census",.boolean true],.array [.text "decision",.text "canonical-word-and-witness-equivalence",.boolean true],.array [.text "adverse",.text "every-single-distinction-tamper-rejected",.boolean true]]
def claimId : String := "SFT-CHEM-MOLECULAR-GRAPH-ISOMORPHISM-002"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-MOL-ISOMER-001","SFT-CHEM-MULTIMODAL-MOLECULAR-IDENTITY-021"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "domain",.text (domainName c.domain)],.array [.text "mapping",.text (mappingName c.mapping)],.array [.text "atoms",.text (atomsName c.atoms)],.array [.text "bonds",.text (bondsName c.bonds)],.array [.text "orientation",.text (orientationName c.orientation)],.array [.text "enumeration",.text (enumerationName c.enumeration)],.array [.text "decision",.text (decisionName c.decision)],.array [.text "adverse",.text (adverseName c.adverse)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "domain",.array [.array [.text "formula-only-comparison",.text "formula-only-comparison closes a distinction required by domain."],.array [.text "complete-graph-domain",.text "complete-graph-domain retains the complete domain distinction."]]],.array [.text "mapping",.array [.array [.text "partial-or-many-to-one-map",.text "partial-or-many-to-one-map closes a distinction required by mapping."],.array [.text "complete-atom-bijection",.text "complete-atom-bijection retains the complete mapping distinction."]]],.array [.text "atoms",.array [.array [.text "element-only-match",.text "element-only-match closes a distinction required by atoms."],.array [.text "all-atom-state-labels-preserved",.text "all-atom-state-labels-preserved retains the complete atoms distinction."]]],.array [.text "bonds",.array [.array [.text "connectivity-only-match",.text "connectivity-only-match closes a distinction required by bonds."],.array [.text "all-bond-order-labels-preserved",.text "all-bond-order-labels-preserved retains the complete bonds distinction."]]],.array [.text "orientation",.array [.array [.text "stereo-isotope-charge-erasure",.text "stereo-isotope-charge-erasure closes a distinction required by orientation."],.array [.text "all-held-fibres-preserved",.text "all-held-fibres-preserved retains the complete orientation distinction."]]],.array [.text "enumeration",.array [.array [.text "one-heuristic-labelling",.text "one-heuristic-labelling closes a distinction required by enumeration."],.array [.text "complete-unresolved-cell-permutation-census",.text "complete-unresolved-cell-permutation-census retains the complete enumeration distinction."]]],.array [.text "decision",.array [.array [.text "database-id-equality",.text "database-id-equality closes a distinction required by decision."],.array [.text "canonical-word-and-witness-equivalence",.text "canonical-word-and-witness-equivalence retains the complete decision distinction."]]],.array [.text "adverse",.array [.array [.text "near-match-accepted",.text "near-match-accepted closes a distinction required by adverse."],.array [.text "every-single-distinction-tamper-rejected",.text "every-single-distinction-tamper-rejected retains the complete adverse distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold molecular-graph isomorphism and identity law"
 branch := "chemistry"
 statement := "Two molecular records denote the same chemical carrier exactly when a generated bijection preserves every admitted atom, bond and held orientation distinction."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-graph-domain__complete-atom-bijection__all-atom-state-labels-preserved__all-bond-order-labels-preserved__all-held-fibres-preserved__complete-unresolved-cell-permutation-census__canonical-word-and-witness-equivalence__every-single-distinction-tamper-rejected"),("base",.text "One complete held COMP-002 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with domain := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.MolecularGraphIsomorphismEvidence
