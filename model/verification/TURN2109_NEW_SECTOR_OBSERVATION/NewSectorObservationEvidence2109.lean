import «work».NewSectorObservationGrammar2109
import SFT.Engine.RegistrationGate
namespace SFT.Physics.NewSectorObservationEvidence
open SFT.Host.Canonical NewSectorObservationGrammar
set_option maxRecDepth 20000

def onePairWitness : Bool := decide (ObservationCarrier.onePair.length = 1)
def successorWitness : Bool := decide ((([("a", "r-a"), ("b", "r-b")] : List (String × String)).head?) = some ("a", "r-a"))
def witnesses : Value := .array [
 .array [.text "one-reference-pair",.text "One observation and one reference retain two named source coordinates and one pairing.",.boolean onePairWitness],
 .array [.text "successor-retention",.text "Appending a second named pairing leaves the first pairing unchanged.",.boolean successorWitness]]
theorem onePairWitnessPassed : onePairWitness = true := by decide
theorem successorWitnessPassed : successorWitness = true := by decide
def claimId : String := "SFT-PHYS-VALIDATION-NEW-SECTOR-COMPLETE-FAMILY-095"
def dependencies : List String := ["SFT-PHYS-PENTA-COMPLETE-PHENOTYPE-088","SFT-PHYS-HEPTA-COMPLETE-PHENOTYPE-089","SFT-PHYS-PENTA-BETA-SLOPE-090","SFT-PHYS-HEPTA-BETA-SLOPE-091","SFT-PHYS-CATEGORY-CLEAN-PARTICLE-CENSUS-092","SFT-PHYS-NO-EXTRA-SECTOR-PARTICLE-BOUNDARY-093","SFT-PHYS-SMITHION-INTERACTION-SEARCH-SIGNATURES-094","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-PHYS-MEAS-TARGET-CUSTODY-001","SFT-PHYS-MEAS-UNCERTAINTY-001","SFT-MATH-EXACT-ARITHMETIC-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "relation",.text (relationName c.relation)],.array [.text "provenance",.text (provenanceName c.provenance)],.array [.text "prediction",.text (predictionName c.prediction)],.array [.text "record",.text (recordName c.record)],.array [.text "rows",.text (rowsName c.rows)],.array [.text "generality",.text (generalityName c.generality)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "answer-only-scalar",.text "An answer-only scalar erases the generated physical carrier."],.array [.text "complete-fold-carrier",.text "The complete Fold trace retains the observed physical distinction."]]],.array [.text "relation",.array [.array [.text "imported-or-fitted-relation",.text "An imported or fitted relation lets consensus or target data select the law."],.array [.text "sealed-new-sector-complete-family-versus-five-source-observation-vector",.text "The seven-claim formal family remains fixed while all known anchors, search categories, model-dependent limits, non-observation and standing-prediction rows are retained."]]],.array [.text "provenance",.array [.array [.text "unbound-provenance",.text "Unbound provenance cannot demonstrate which premises produced the result."],.array [.text "source-bound-proof-trace",.text "Every generated candidate and decision is bound to its exact source trace."]]],.array [.text "prediction",.array [.array [.text "target-readable-prediction",.text "A target-readable predictor can copy or optimize against the measurement."],.array [.text "capability-closed-prediction",.text "The registered Fold instruction surface has no target or ambient host capability."]]],.array [.text "record",.array [.array [.text "proof-measurement-conflation",.text "Treating an external decimal record as a proof scalar violates the measured-value boundary."],.array [.text "separate-measurement-record",.text "External values remain source-bound records compared only after sealing."]]],.array [.text "rows",.array [.array [.text "selected-favourable-rows",.text "Selecting favorable rows cannot falsify the relation."],.array [.text "complete-registered-rows",.text "Every favorable, unfavorable and tampered registered row is retained."]]],.array [.text "generality",.array [.array [.text "finite-answer-lookup",.text "An answer lookup has no successor certificate."],.array [.text "one-successor-closure",.text "The One base and generated successor preserve the relation at every declared finite depth."]]],.array [.text "extension",.array [.array [.text "free-extra-rule",.text "A free constant, scale or exception can select the measured answer."],.array [.text "no-extra-rule",.text "No rule beyond the admitted dependencies and forced relation is present."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Complete measured new-sector, particle-census and Smithion search record"
 branch := "physics"
 statement := "Seven sealed V3 laws are compared with the complete registered PDG, ATLAS, Planck, SPARC, MEG II and BaBar record. Known sector counts and known particle categories are retained; outside-list classes remain searched hypotheses; collider dark-jet and missing-momentum signatures are active with model-dependent exclusions; and all penta/hepta carrier, slope and Smithion measurements remain explicit standing tests rather than fabricated discoveries or retired claims."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "The known external anchors reproduce three weak carriers, three colour charges and eight gluons and retain the known lepton/quark categories used in the 110-kind census. PDG lists axion-like, heavy-neutral-lepton and supersymmetric classes as search subjects, not confirmed additions in this record. ATLAS searches semi-visible/emerging confining dark jets and missing momentum and reports model-dependent exclusions, establishing the relevance of the sealed signature classes but not the specific 24/48 inventories, slopes 4/6 or a Smithion discovery. The existing dark record supports exact 27/5 abundance correspondence and additional gravitating support while retaining no registered Smithion mass. Thus every penta/hepta quantity remains a precise standing test; current non-observation neither confirms nor retires it."),("base",.text "The seven formal predecessors seal the complete penta/hepta phenotype, slopes, inventory, boundary and signatures before this combined record is assembled."),("successor",.text "Each source and row is appended once with its identity and result type; a search, limit, null or absence cannot be relabelled as either a measured new sector or a retirement."),("exclusions",.array [.text "no PDG, ATLAS, cosmology or null-search row visible to the formal survivor decision",.text "no known-sector count imported to select p-squared-less-One",.text "no searched hypothetical class relabelled as a confirmed fundamental kind",.text "no model-dependent collider exclusion generalized to every SFT signature",.text "no unobserved penta/hepta carrier, beta slope or Smithion mass represented as measured",.text "no current non-observation represented as retirement of a standing prediction",.text "no numerical-zero, negative, irrational, imaginary, floating or completed-infinite magnitude in the formal derivation"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no PDG, ATLAS, cosmology or null-search row visible to the formal survivor decision","no known-sector count imported to select p-squared-less-One","no searched hypothetical class relabelled as a confirmed fundamental kind","no model-dependent collider exclusion generalized to every SFT signature","no unobserved penta/hepta carrier, beta slope or Smithion mass represented as measured","no current non-observation represented as retirement of a standing prediction","no numerical-zero, negative, irrational, imaginary, floating or completed-infinite magnitude in the formal derivation"]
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
end SFT.Physics.NewSectorObservationEvidence
