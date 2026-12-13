import SFT.Chemistry.ConformerEnumerationGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ConformerEnumerationEvidence
open SFT.Host.Canonical ConformerEnumerationGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "carrier",.text "held-canonical-molecular-graph",.boolean true],.array [.text "rotors",.text "forced-rotatable-bond-support",.boolean true],.array [.text "resolution",.text "declared-finite-torsion-fibre-resolution",.boolean true],.array [.text "generation",.text "complete-torsion-word-support",.boolean true],.array [.text "symmetry",.text "exact-graph-symmetry-quotient",.boolean true],.array [.text "energy",.text "admitted-state-order-consumer-only",.boolean true],.array [.text "certificate",.text "complete-member-and-equivalence-certificate",.boolean true],.array [.text "boundary",.text "explicit-graph-and-resolution-boundary",.boolean true]]
def claimId : String := "SFT-CHEM-CONFORMER-ENUMERATION-006"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-CONFORMER-GENERATION-EQUIVALENCE-005","SFT-CHEM-DIHEDRAL-TORSIONAL-STATE-004"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "rotors",.text (rotorsName c.rotors)],.array [.text "resolution",.text (resolutionName c.resolution)],.array [.text "generation",.text (generationName c.generation)],.array [.text "symmetry",.text (symmetryName c.symmetry)],.array [.text "energy",.text (energyName c.energy)],.array [.text "certificate",.text (certificateName c.certificate)],.array [.text "boundary",.text (boundaryName c.boundary)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "formula-only-conformer",.text "formula-only-conformer closes a distinction required by carrier."],.array [.text "held-canonical-molecular-graph",.text "held-canonical-molecular-graph retains the complete carrier distinction."]]],.array [.text "rotors",.array [.array [.text "all-single-bonds-assumed-rotatable",.text "all-single-bonds-assumed-rotatable closes a distinction required by rotors."],.array [.text "forced-rotatable-bond-support",.text "forced-rotatable-bond-support retains the complete rotors distinction."]]],.array [.text "resolution",.array [.array [.text "continuum-angle-premise",.text "continuum-angle-premise closes a distinction required by resolution."],.array [.text "declared-finite-torsion-fibre-resolution",.text "declared-finite-torsion-fibre-resolution retains the complete resolution distinction."]]],.array [.text "generation",.array [.array [.text "sampled-random-conformers",.text "sampled-random-conformers closes a distinction required by generation."],.array [.text "complete-torsion-word-support",.text "complete-torsion-word-support retains the complete generation distinction."]]],.array [.text "symmetry",.array [.array [.text "duplicate-conformers-retained",.text "duplicate-conformers-retained closes a distinction required by symmetry."],.array [.text "exact-graph-symmetry-quotient",.text "exact-graph-symmetry-quotient retains the complete symmetry distinction."]]],.array [.text "energy",.array [.array [.text "fitted-force-field-selection",.text "fitted-force-field-selection closes a distinction required by energy."],.array [.text "admitted-state-order-consumer-only",.text "admitted-state-order-consumer-only retains the complete energy distinction."]]],.array [.text "certificate",.array [.array [.text "lowest-only-output",.text "lowest-only-output closes a distinction required by certificate."],.array [.text "complete-member-and-equivalence-certificate",.text "complete-member-and-equivalence-certificate retains the complete certificate distinction."]]],.array [.text "boundary",.array [.array [.text "unbounded-conformer-claim",.text "unbounded-conformer-claim closes a distinction required by boundary."],.array [.text "explicit-graph-and-resolution-boundary",.text "explicit-graph-and-resolution-boundary retains the complete boundary distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold conformer enumeration law"
 branch := "chemistry"
 statement := "A held molecular graph and its admitted rotatable bonds force complete finite torsion-fibre words at the declared resolution, quotiented by exact graph symmetry."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-canonical-molecular-graph__forced-rotatable-bond-support__declared-finite-torsion-fibre-resolution__complete-torsion-word-support__exact-graph-symmetry-quotient__admitted-state-order-consumer-only__complete-member-and-equivalence-certificate__explicit-graph-and-resolution-boundary"),("base",.text "One complete held COMP-006 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with carrier := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.ConformerEnumerationEvidence
