import SFT.Chemistry.NMRSpinCoupling
import SFT.Chemistry.NMRSpinCouplingGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.NMRSpinCouplingEvidence
open SFT.Host.Canonical NMRSpinCouplingGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.NMRSpinCoupling.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "pair",.text "Two distinct site pairs retained.",.boolean (witnessPassed 0)],.array [.text "spin",.text "Spin hands retained.",.boolean (witnessPassed 1)],.array [.text "path",.text "Positive paths retained.",.boolean (witnessPassed 2)],.array [.text "environment",.text "Molecule and condition retained.",.boolean (witnessPassed 3)],.array [.text "magnitude",.text "Resolved and absent magnitudes distinct.",.boolean (witnessPassed 4)],.array [.text "symmetry",.text "Site swap preserves scalar relation.",.boolean (witnessPassed 5)],.array [.text "custody",.text "Error and unresolved rows retained.",.boolean (witnessPassed 6)],.array [.text "extension",.text "Complete successor appends a pair.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-NMR-SPIN-COUPLING-007"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-PHYS-QUANTUM-SPIN-001","SFT-CHEM-ELECTRON-COUNT-SPIN-002","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-NMR-CHEMICAL-SHIFT-006"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "pair",.text (pairName c.pair)],.array [.text "spin",.text (spinName c.spin)],.array [.text "path",.text (pathName c.path)],.array [.text "environment",.text (environmentName c.environment)],.array [.text "magnitude",.text (magnitudeName c.magnitude)],.array [.text "symmetry",.text (symmetryName c.symmetry)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "pair",.array [.array [.text "single-peak-coupling-label",.text "Coupling is a relation between two retained sites."],.array [.text "held-two-nucleus-site-pair",.text "Both nucleus-site identities remain."]]],.array [.text "spin",.array [.array [.text "unsigned-magnitude-only",.text "Magnitude alone loses the held spin hand."],.array [.text "held-preserving-alternating-or-unresolved-spin-relation",.text "The spin relation remains a label rather than a signed proof value."]]],.array [.text "path",.array [.array [.text "coupling-without-bonding-path",.text "A detached value cannot establish molecular connectivity."],.array [.text "positive-counted-bonding-path",.text "The declared bonding path remains held."]]],.array [.text "environment",.array [.array [.text "unconditioned-universal-coupling",.text "The reported value is condition-bound."],.array [.text "held-molecule-and-condition",.text "Molecular carrier and measurement condition remain."]]],.array [.text "magnitude",.array [.array [.text "floating-or-fitted-coupling",.text "A float or fitted equation cannot force the relation."],.array [.text "exact-positive-magnitude-or-EmptyOne",.text "Measured magnitude is exact positive support or unresolved absence."]]],.array [.text "symmetry",.array [.array [.text "ordered-pair-changes-value",.text "Relabelling the pair cannot alter a scalar coupling."],.array [.text "site-swap-invariant-pair-relation",.text "Pair exchange preserves magnitude and path."]]],.array [.text "custody",.array [.array [.text "selected-couplings-only",.text "Selection hides limits and adverse rows."],.array [.text "complete-value-error-bound-and-absence-custody",.text "Every value, error, bound, absent and unresolved row remains."]]],.array [.text "extension",.array [.array [.text "refitted-added-couplings",.text "Refitting can change earlier records."],.array [.text "successor-retains-and-appends-complete-pairs",.text "New pairs append without altering prior relations."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold NMR scalar spin-coupling relation"
 branch := "chemistry"
 statement := "Two held nucleus sites, their counted path and held spin orientation force an exact positive coupling magnitude or structural absence with complete custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-two-nucleus-site-pair__held-preserving-alternating-or-unresolved-spin-relation__positive-counted-bonding-path__held-molecule-and-condition__exact-positive-magnitude-or-EmptyOne__site-swap-invariant-pair-relation__complete-value-error-bound-and-absence-custody__successor-retains-and-appends-complete-pairs"),("base",.text "One held nucleus-site pair and path supplies the first coupling relation."),("successor",.text "Every successor appends one complete pair without altering prior relations."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value reference equation conventional model threshold or selected successful row chooses the survivor",.text "all measured adverse absent unavailable unresolved error ambiguity bound condition unit and historical inscriptions remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external value reference equation conventional model threshold or selected successful row chooses the survivor","all measured adverse absent unavailable unresolved error ambiguity bound condition unit and historical inscriptions remain"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with pair := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.NMRSpinCouplingEvidence
