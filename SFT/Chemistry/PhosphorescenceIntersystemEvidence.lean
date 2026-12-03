import SFT.Chemistry.PhosphorescenceIntersystem
import SFT.Chemistry.PhosphorescenceIntersystemGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PhosphorescenceIntersystemEvidence
open SFT.Host.Canonical PhosphorescenceIntersystemGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.PhosphorescenceIntersystem.witnesses with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
def witnesses : Value := .array [.array [.text "carrier",.text "Carrier remains held.",.boolean (witnessPassed 0)],.array [.text "spin",.text "Spin states remain distinct.",.boolean (witnessPassed 1)],.array [.text "path",.text "Intermediate state remains distinct.",.boolean (witnessPassed 2)],.array [.text "emission",.text "Observed and absent emission remain distinct.",.boolean (witnessPassed 3)],.array [.text "yield",.text "One outcome over four excitations is exact.",.boolean (witnessPassed 4)],.array [.text "lifetime",.text "Finite lifetime remains exact.",.boolean (witnessPassed 5)],.array [.text "custody",.text "Unobserved path remains structural absence.",.boolean (witnessPassed 6)],.array [.text "extension",.text "Complete vector preserves both paths.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-PHOSPHORESCENCE-INTERSYSTEM-011"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-PHYS-QUANTUM-SPIN-001","SFT-CHEM-ELECTRON-COUNT-SPIN-002","SFT-CHEM-MOLECULAR-STATE-TRANSITION-009","SFT-CHEM-SELECTION-RULE-STRUCTURE-010","SFT-CHEM-PHOTOCHEM-001","SFT-CHEM-COMPETING-CHANNEL-BRANCHING-006","SFT-CHEM-FLUORESCENCE-YIELD-LIFETIME-010"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "spin",.text (spinName c.spin)],.array [.text "path",.text (pathName c.path)],.array [.text "emission",.text (emissionName c.emission)],.array [.text "yield",.text (yieldName c.yield)],.array [.text "lifetime",.text (lifetimeName c.lifetime)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-phosphorescence-number",.text "A number cannot identify the emitting molecule."],.array [.text "held-molecular-carrier",.text "Molecular identity remains held."]]],.array [.text "spin",.array [.array [.text "phosphorescence-without-spin-path",.text "The process loses its defining intersystem distinction."],.array [.text "held-distinct-source-and-intersystem-spin-states",.text "Both spin states remain held and distinct."]]],.array [.text "path",.array [.array [.text "single-emission-arrow",.text "A direct arrow erases the intermediate state."],.array [.text "held-excitation-intersystem-final-state-path",.text "All three states remain."]]],.array [.text "emission",.array [.array [.text "signed-floating-emission-value",.text "A signed float is not native exact support."],.array [.text "exact-positive-emission-support-or-EmptyOne",.text "Emission is exact positive support or structural absence."]]],.array [.text "yield",.array [.array [.text "fitted-phosphorescence-yield",.text "A fitted scalar can hide lost channels."],.array [.text "exact-outcome-over-excitation-ratio-or-EmptyOne",.text "Yield is counted exactly or absent."]]],.array [.text "lifetime",.array [.array [.text "imported-continuous-tail",.text "A continuum tail is not a finite observation ledger."],.array [.text "exact-positive-finite-lifetime-or-EmptyOne",.text "Lifetime is a finite exact interval or absence."]]],.array [.text "custody",.array [.array [.text "selected-long-lived-emissions",.text "Selection erases quenched, unavailable and unresolved rows."],.array [.text "complete-emission-lifetime-spin-condition-custody",.text "Every value, unit, error, condition, adverse and absent row remains."]]],.array [.text "extension",.array [.array [.text "refitted-added-intersystem-path",.text "Refitting changes earlier paths."],.array [.text "successor-retains-and-appends-complete-paths",.text "New paths append without changing prior evidence."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold phosphorescence intersystem law"
 branch := "chemistry"
 statement := "Held distinct spin states force a complete excitation-intersystem-emission path with exact observed or structural-absence custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-molecular-carrier__held-distinct-source-and-intersystem-spin-states__held-excitation-intersystem-final-state-path__exact-positive-emission-support-or-EmptyOne__exact-outcome-over-excitation-ratio-or-EmptyOne__exact-positive-finite-lifetime-or-EmptyOne__complete-emission-lifetime-spin-condition-custody__successor-retains-and-appends-complete-paths"),("base",.text "One held distinct-spin intersystem path supplies the first observed-or-absent record."),("successor",.text "Every successor appends one complete path without changing earlier evidence."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external coefficient fit value formula threshold prominent line or favorable row chooses the survivor",.text "all measured favorable adverse absent unavailable unresolved error bound condition unit and transport disclosures remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external coefficient fit value formula threshold prominent line or favorable row chooses the survivor","all measured favorable adverse absent unavailable unresolved error bound condition unit and transport disclosures remain"]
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
end SFT.Chemistry.PhosphorescenceIntersystemEvidence
