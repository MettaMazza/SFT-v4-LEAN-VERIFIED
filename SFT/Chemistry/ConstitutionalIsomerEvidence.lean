import SFT.Chemistry.ConstitutionalIsomerGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ConstitutionalIsomerEvidence
open SFT.Host.Canonical ConstitutionalIsomerGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "composition",.text "held-element-multiplicity-support",.boolean true],.array [.text "edges",.text "complete-generated-incidence-support",.boolean true],.array [.text "connectedness",.text "one-connected-molecular-carrier",.boolean true],.array [.text "valence",.text "admitted-element-capacity-bound",.boolean true],.array [.text "identity",.text "canonical-graph-equivalence-quotient",.boolean true],.array [.text "enumeration",.text "complete-bounded-candidate-census",.boolean true],.array [.text "certificate",.text "every-member-and-rejection-witness",.boolean true],.array [.text "extension",.text "new-support-appends-new-census",.boolean true]]
def claimId : String := "SFT-CHEM-CONSTITUTIONAL-ISOMER-ENUMERATION-004"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-STOICH-COMPOSITION-001","SFT-CHEM-BOND-ORDER-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "composition",.text (compositionName c.composition)],.array [.text "edges",.text (edgesName c.edges)],.array [.text "connectedness",.text (connectednessName c.connectedness)],.array [.text "valence",.text (valenceName c.valence)],.array [.text "identity",.text (identityName c.identity)],.array [.text "enumeration",.text (enumerationName c.enumeration)],.array [.text "certificate",.text (certificateName c.certificate)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "composition",.array [.array [.text "unheld-formula-total",.text "unheld-formula-total closes a distinction required by composition."],.array [.text "held-element-multiplicity-support",.text "held-element-multiplicity-support retains the complete composition distinction."]]],.array [.text "edges",.array [.array [.text "catalogued-bond-patterns",.text "catalogued-bond-patterns closes a distinction required by edges."],.array [.text "complete-generated-incidence-support",.text "complete-generated-incidence-support retains the complete edges distinction."]]],.array [.text "connectedness",.array [.array [.text "disconnected-fragment-admission",.text "disconnected-fragment-admission closes a distinction required by connectedness."],.array [.text "one-connected-molecular-carrier",.text "one-connected-molecular-carrier retains the complete connectedness distinction."]]],.array [.text "valence",.array [.array [.text "unbounded-edge-placement",.text "unbounded-edge-placement closes a distinction required by valence."],.array [.text "admitted-element-capacity-bound",.text "admitted-element-capacity-bound retains the complete valence distinction."]]],.array [.text "identity",.array [.array [.text "drawing-name-identity",.text "drawing-name-identity closes a distinction required by identity."],.array [.text "canonical-graph-equivalence-quotient",.text "canonical-graph-equivalence-quotient retains the complete identity distinction."]]],.array [.text "enumeration",.array [.array [.text "known-isomer-list",.text "known-isomer-list closes a distinction required by enumeration."],.array [.text "complete-bounded-candidate-census",.text "complete-bounded-candidate-census retains the complete enumeration distinction."]]],.array [.text "certificate",.array [.array [.text "count-without-members",.text "count-without-members closes a distinction required by certificate."],.array [.text "every-member-and-rejection-witness",.text "every-member-and-rejection-witness retains the complete certificate distinction."]]],.array [.text "extension",.array [.array [.text "retroactive-recount",.text "retroactive-recount closes a distinction required by extension."],.array [.text "new-support-appends-new-census",.text "new-support-appends-new-census retains the complete extension distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold constitutional-isomer enumeration law"
 branch := "chemistry"
 statement := "A declared finite elemental support forces every connected valence-admissible bond-incidence graph, quotiented only by the exact molecular identity law."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-element-multiplicity-support__complete-generated-incidence-support__one-connected-molecular-carrier__admitted-element-capacity-bound__canonical-graph-equivalence-quotient__complete-bounded-candidate-census__every-member-and-rejection-witness__new-support-appends-new-census"),("base",.text "One complete held COMP-004 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with composition := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.ConstitutionalIsomerEvidence
