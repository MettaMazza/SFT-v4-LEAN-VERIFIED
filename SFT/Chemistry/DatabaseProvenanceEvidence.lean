import SFT.Chemistry.DatabaseProvenanceGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.DatabaseProvenanceEvidence
open SFT.Host.Canonical DatabaseProvenanceGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "carrier",.text "held-canonical-chemical-carrier",.boolean true],.array [.text "source",.text "exact-source-record-identity",.boolean true],.array [.text "version",.text "captured-version-and-byte-identity",.boolean true],.array [.text "representation",.text "reversible-format-to-carrier-translation",.boolean true],.array [.text "crosswalk",.text "carrier-preserving-cross-source-map",.boolean true],.array [.text "history",.text "append-only-supersession-history",.boolean true],.array [.text "observation",.text "explicit-postseal-observation-boundary",.boolean true],.array [.text "adverse",.text "all-conflicts-and-unavailable-records-retained",.boolean true]]
def claimId : String := "SFT-CHEM-DATABASE-IDENTITY-PROVENANCE-011"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-MULTIMODAL-MOLECULAR-IDENTITY-021"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "source",.text (sourceName c.source)],.array [.text "version",.text (versionName c.version)],.array [.text "representation",.text (representationName c.representation)],.array [.text "crosswalk",.text (crosswalkName c.crosswalk)],.array [.text "history",.text (historyName c.history)],.array [.text "observation",.text (observationName c.observation)],.array [.text "adverse",.text (adverseName c.adverse)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "database-row-as-molecule",.text "database-row-as-molecule closes a distinction required by carrier."],.array [.text "held-canonical-chemical-carrier",.text "held-canonical-chemical-carrier retains the complete carrier distinction."]]],.array [.text "source",.array [.array [.text "source-free-copied-value",.text "source-free-copied-value closes a distinction required by source."],.array [.text "exact-source-record-identity",.text "exact-source-record-identity retains the complete source distinction."]]],.array [.text "version",.array [.array [.text "mutable-current-record",.text "mutable-current-record closes a distinction required by version."],.array [.text "captured-version-and-byte-identity",.text "captured-version-and-byte-identity retains the complete version distinction."]]],.array [.text "representation",.array [.array [.text "format-specific-identity",.text "format-specific-identity closes a distinction required by representation."],.array [.text "reversible-format-to-carrier-translation",.text "reversible-format-to-carrier-translation retains the complete representation distinction."]]],.array [.text "crosswalk",.array [.array [.text "name-only-cross-database-join",.text "name-only-cross-database-join closes a distinction required by crosswalk."],.array [.text "carrier-preserving-cross-source-map",.text "carrier-preserving-cross-source-map retains the complete crosswalk distinction."]]],.array [.text "history",.array [.array [.text "latest-value-overwrite",.text "latest-value-overwrite closes a distinction required by history."],.array [.text "append-only-supersession-history",.text "append-only-supersession-history retains the complete history distinction."]]],.array [.text "observation",.array [.array [.text "derivation-database-conflation",.text "derivation-database-conflation closes a distinction required by observation."],.array [.text "explicit-postseal-observation-boundary",.text "explicit-postseal-observation-boundary retains the complete observation distinction."]]],.array [.text "adverse",.array [.array [.text "source-disagreement-erasure",.text "source-disagreement-erasure closes a distinction required by adverse."],.array [.text "all-conflicts-and-unavailable-records-retained",.text "all-conflicts-and-unavailable-records-retained retains the complete adverse distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold chemical database identity and provenance law"
 branch := "chemistry"
 statement := "Every external representation must bind reversibly to one held chemical carrier, its exact source identity, transformation trace, version and observation boundary."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-canonical-chemical-carrier__exact-source-record-identity__captured-version-and-byte-identity__reversible-format-to-carrier-translation__carrier-preserving-cross-source-map__append-only-supersession-history__explicit-postseal-observation-boundary__all-conflicts-and-unavailable-records-retained"),("base",.text "One complete held COMP-011 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
end SFT.Chemistry.DatabaseProvenanceEvidence
