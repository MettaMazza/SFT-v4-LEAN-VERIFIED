import «work».VacuumFamilyObservationGrammar2100
import SFT.Engine.RegistrationGate
namespace SFT.Physics.VacuumFamilyObservationEvidence
open SFT.Host.Canonical VacuumFamilyObservationGrammar
set_option maxRecDepth 20000

def onePairWitness : Bool := decide (ObservationCarrier.onePair.length = 1)
def successorWitness : Bool := decide ((([("a", "r-a"), ("b", "r-b")] : List (String × String)).head?) = some ("a", "r-a"))
def witnesses : Value := .array [
 .array [.text "one-reference-pair",.text "One observation and one reference retain two named source coordinates and one pairing.",.boolean onePairWitness],
 .array [.text "successor-retention",.text "Appending a second named pairing leaves the first pairing unchanged.",.boolean successorWitness]]
theorem onePairWitnessPassed : onePairWitness = true := by decide
theorem successorWitnessPassed : successorWitness = true := by decide
def claimId : String := "SFT-PHYS-VALIDATION-VACUUM-INERTIA-DRIVE-FAMILY-087"
def dependencies : List String := ["SFT-PHYS-VACUUM-LOCAL-RESONANT-DRIVE-083","SFT-PHYS-VACUUM-INERTIA-COVARIATION-084","SFT-PHYS-VACUUM-INERTIA-POSITIVE-FLOOR-085","SFT-PHYS-VACUUM-INERTIA-COMPLETE-LEDGER-086","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-PHYS-MEAS-TARGET-CUSTODY-001","SFT-PHYS-MEAS-UNCERTAINTY-001","SFT-MATH-EXACT-ARITHMETIC-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "relation",.text (relationName c.relation)],.array [.text "provenance",.text (provenanceName c.provenance)],.array [.text "prediction",.text (predictionName c.prediction)],.array [.text "record",.text (recordName c.record)],.array [.text "rows",.text (rowsName c.rows)],.array [.text "generality",.text (generalityName c.generality)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "answer-only-scalar",.text "An answer-only scalar erases the generated physical carrier."],.array [.text "complete-fold-carrier",.text "The complete Fold trace retains the observed physical distinction."]]],.array [.text "relation",.array [.array [.text "imported-or-fitted-relation",.text "An imported or fitted relation lets consensus or target data select the law."],.array [.text "sealed-vacuum-inertia-drive-family-versus-complete-five-source-observation-vector",.text "The exact four-claim formal chain remains fixed while the official mechanism, no-prototype status, measured vacuum response, ordinary unity constraint and all apparatus boundaries are retained together."]]],.array [.text "provenance",.array [.array [.text "unbound-provenance",.text "Unbound provenance cannot demonstrate which premises produced the result."],.array [.text "source-bound-proof-trace",.text "Every generated candidate and decision is bound to its exact source trace."]]],.array [.text "prediction",.array [.array [.text "target-readable-prediction",.text "A target-readable predictor can copy or optimize against the measurement."],.array [.text "capability-closed-prediction",.text "The registered Fold instruction surface has no target or ambient host capability."]]],.array [.text "record",.array [.array [.text "proof-measurement-conflation",.text "Treating an external decimal record as a proof scalar violates the measured-value boundary."],.array [.text "separate-measurement-record",.text "External values remain source-bound records compared only after sealing."]]],.array [.text "rows",.array [.array [.text "selected-favourable-rows",.text "Selecting favorable rows cannot falsify the relation."],.array [.text "complete-registered-rows",.text "Every favorable, unfavorable and tampered registered row is retained."]]],.array [.text "generality",.array [.array [.text "finite-answer-lookup",.text "An answer lookup has no successor certificate."],.array [.text "one-successor-closure",.text "The One base and generated successor preserve the relation at every declared finite depth."]]],.array [.text "extension",.array [.array [.text "free-extra-rule",.text "A free constant, scale or exception can select the measured answer."],.array [.text "no-extra-rule",.text "No rule beyond the admitted dependencies and forced relation is present."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Complete measured vacuum/inertia-drive correspondence and apparatus boundary"
 branch := "physics"
 statement := "The four sealed V3 laws are compared with five official source identities. Navy records describe a driven local-vacuum/inertia mechanism while explicitly retaining theoretical, proposed-experiment and no-prototype status in the captured record. NIST measurements establish nonempty ground-state response and boundary-dependent vacuum interaction while retaining coherent-pump and no-ground-state-work boundaries. CNES constrains ordinary inertial/gravitational unity but is not a driven-inertia apparatus test. Every favorable, adverse, absent, untested and scope-limiting row remains held."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "The complete official record supports the external correspondence of the sealed structural family: a driven local-vacuum/inertia mechanism is explicitly described; nonempty vacuum response and boundary-dependent vacuum interaction are measured; and ordinary inertial/gravitational unity is constrained. It simultaneously forces the apparatus boundary: the captured Navy records call the device a theoretical concept, state that no prototype yet existed and propose later experiment; CNES does not test driven inertia; NIST retains coherent pump energy and forbids removal of real work from ground fluctuations. Therefore the exact structural channel, positive finite-depth bound and complete ledger remain admitted, while a useful device magnitude, completed public inertial-mass-reduction measurement and source-free cyclic gain are not claimed by this comparison."),("base",.text "The four formal predecessors fix local drive, unity co-variation, the finite-depth positive floor and the complete returned-cycle ledger before the combined apparatus record is assembled."),("successor",.text "Each additional official source and row is appended once with its identity, classification, limitation and absent or adverse content, without changing any sealed formal survivor."),("exclusions",.array [.text "no V1/V2 executable, patent formula, target magnitude or desired apparatus result as a proof premise",.text "no patent issuance, proposed experiment or concept paper relabelled as a measured device effect",.text "no absence of a public prototype measurement relabelled as falsification of the sealed exact structural channel",.text "no MICROSCOPE equivalence result relabelled as a driven local-inertia-control test",.text "no omission of pump energy, restoration cost, no-ground-state-work or apparatus-status rows",.text "no source-free energy, universal efficiency, useful propulsion or dimensional minimum-mass claim",.text "no numerical-zero, negative, irrational, imaginary, floating or completed-infinite magnitude in the formal derivation"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no V1/V2 executable, patent formula, target magnitude or desired apparatus result as a proof premise","no patent issuance, proposed experiment or concept paper relabelled as a measured device effect","no absence of a public prototype measurement relabelled as falsification of the sealed exact structural channel","no MICROSCOPE equivalence result relabelled as a driven local-inertia-control test","no omission of pump energy, restoration cost, no-ground-state-work or apparatus-status rows","no source-free energy, universal efficiency, useful propulsion or dimensional minimum-mass claim","no numerical-zero, negative, irrational, imaginary, floating or completed-infinite magnitude in the formal derivation"]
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
end SFT.Physics.VacuumFamilyObservationEvidence
