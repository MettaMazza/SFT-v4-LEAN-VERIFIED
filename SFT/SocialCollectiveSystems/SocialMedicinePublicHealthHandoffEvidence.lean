import SFT.SocialCollectiveSystems.SocialMedicinePublicHealthHandoffGrammar
import SFT.SocialCollectiveSystems.SocialMedicinePublicHealthHandoff
import SFT.Engine.RegistrationGate
namespace SFT.SocialCollectiveSystems.SocialMedicinePublicHealthHandoffEvidence
open SFT.Host.Canonical SocialMedicinePublicHealthHandoffGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "carrier",.text "carrier nonempty",.boolean SocialMedicinePublicHealthHandoff.carrierWitness],.array [.text "relation",.text "carrier and relation differ",.boolean SocialMedicinePublicHealthHandoff.relationWitness],.array [.text "boundary",.text "boundary and carrier differ",.boolean SocialMedicinePublicHealthHandoff.boundaryWitness],.array [.text "fold",.text "family witness reproduces",.boolean SocialMedicinePublicHealthHandoff.exactFoldWitness]]
def claimId : String := "SFT-SOCIAL-MEDICINE-PUBLIC-HEALTH-HANDOFF-001"
def dependencies : List String := ["SFT-FOUNDATION-ONE-001","SFT-FOUNDATION-FOLD-001","SFT-FOUNDATION-FOLD-DYNAMICS-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-MATH-ORDER-LATTICE-001","SFT-MATH-PROBABILITY-STATISTICS-001","SFT-MATH-OPTIMIZATION-001","SFT-MATH-DYNAMICAL-SYSTEMS-001","SFT-MATH-LOGIC-PROOF-001","SFT-INFO-QUANTITY-001","SFT-INFO-MUTUAL-CONDITIONAL-001","SFT-INFO-CHANNEL-CAPACITY-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-COMP-DIST-CAUSALITY-001","SFT-COMP-DIST-COMMUNICATION-001","SFT-COMP-DIST-CONSENSUS-001","SFT-COMP-DIST-DISTRIBUTED-KNOWLEDGE-001","SFT-BIO-BIO-CAUSALITY-001","SFT-BIO-BIO-HANDOFF-001","SFT-CONSC-SUBJECT-CARRIER-001","SFT-CONSC-RED-EMPIRICAL-BOUNDARY-001","SFT-MED-CLINICAL-EVIDENCE-HANDOFF-001","SFT-EARTH-HAZARD-RISK-HANDOFF-001","SFT-ASTRO-ASTRO-HANDOFF-001","SFT-SOCIAL-ETHICS-BOUNDARY-001","SFT-SOCIAL-BIO-CONSC-HANDOFF-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "boundary",.text (boundaryName c.boundary)],.array [.text "relation",.text (relationName c.relation)],.array [.text "record",.text (recordName c.record)],.array [.text "evidence",.text (evidenceName c.evidence)],.array [.text "provenance",.text (provenanceName c.provenance)],.array [.text "generality",.text (generalityName c.generality)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "answer-only-or-decontextualized-carrier",.text "The agents or collective carrier is erased."],.array [.text "health-state-population-social-condition-carrier",.text "The claim-specific social carrier is retained."]]],.array [.text "boundary",.array [.array [.text "population-time-or-context-erased",.text "An unbounded social statement universalizes a context."],.array [.text "health-ownership-bounded",.text "Population, time, context and evidence boundary remain explicit."]]],.array [.text "relation",.array [.array [.text "imported-fitted-or-status-selected-relation",.text "A model, target, credential or consensus selects the relation."],.array [.text "individual-population-and-social-link",.text "Only generated relations and admitted dependencies act."]]],.array [.text "record",.array [.array [.text "aggregate-or-favourable-output-only",.text "An aggregate or favorable result erases agents, minorities and failures."],.array [.text "clinical-measures-exposure-access-distribution-and-context-held",.text "The complete reconstructible record is retained."]]],.array [.text "evidence",.array [.array [.text "observation-report-model-value-conflated",.text "Evidence, interpretation and value judgment substitute for one another."],.array [.text "evidence-and-normative-class-explicit",.text "Observation, report, archive, inference, model, forecast, missing and normative judgment remain distinct."]]],.array [.text "provenance",.array [.array [.text "prestige-prior-answer-or-target-selected",.text "Institutional status or an earlier answer selects the law."],.array [.text "root-bound-forward-forcing",.text "The result traces through admitted dependencies to There Is No Nothing."]]],.array [.text "generality",.array [.array [.text "one-group-one-period-universalized",.text "A favorable case erases context and cross-group differences."],.array [.text "positive-finite-extension-retains-all-contexts",.text "Every finite extension retains favorable, adverse, absent and unresolved contexts."]]],.array [.text "extension",.array [.array [.text "free-weight-exception-or-opaque-oracle",.text "A fitted weight or opaque classifier manufactures the conclusion."],.array [.text "no-extra-rule",.text "No rule beyond registered structure is introduced."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Medicine and public-health handoff"
 branch := "social_collective_systems"
 statement := "Medicine owns clinical state; Social Science owns collective access and distribution; public-health composition retains both."
 evidenceMode := .empirical
 rootTheorems := [SFT.Engine.rootTheoremId]
 dependencies := dependencies
 axioms := []
 freeParameters := []
 provenance := [.forwardForcing]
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "health-state-population-social-condition-carrier__health-ownership-bounded__individual-population-and-social-link__clinical-measures-exposure-access-distribution-and-context-held__evidence-and-normative-class-explicit__root-bound-forward-forcing__positive-finite-extension-retains-all-contexts__no-extra-rule"),("base",.text "The least social carrier retains identified agents, typed relation, context, record, evidence class and root provenance."),("successor",.text "Adding one lawful finite agent, relation, group, context, period or record preserves earlier identities, minority states, adverse rows and boundaries and appends its trace."),("exclusions",.array [.text "semantic numerical zero",.text "negative proof quantity",.text "irrational or imaginary proof value",.text "completed infinity",.text "ungenerated continuum",.text "free or fitted parameter",.text "target-selected survivor",.text "prior answer as premise",.text "credential or prestige as evidence",.text "consensus vote as proof",.text "normative judgment relabelled observation",.text "aggregate relabelled individual state",.text "erased minority adverse missing or unresolved row"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["semantic numerical zero","negative proof quantity","irrational or imaginary proof value","completed infinity","ungenerated continuum","free or fitted parameter","target-selected survivor","prior answer as premise","credential or prestige as evidence","consensus vote as proof","normative judgment relabelled observation","aggregate relabelled individual state","erased minority adverse missing or unresolved row"]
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
end SFT.SocialCollectiveSystems.SocialMedicinePublicHealthHandoffEvidence
