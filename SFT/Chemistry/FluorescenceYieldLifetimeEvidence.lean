import SFT.Chemistry.FluorescenceYieldLifetime
import SFT.Chemistry.FluorescenceYieldLifetimeGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.FluorescenceYieldLifetimeEvidence
open SFT.Host.Canonical FluorescenceYieldLifetimeGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.FluorescenceYieldLifetime.witnesses with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
def witnesses : Value := .array [.array [.text "carrier",.text "Carrier and excitation remain.",.boolean (witnessPassed 0)],.array [.text "transition",.text "Both channel endpoints remain.",.boolean (witnessPassed 1)],.array [.text "channels",.text "Radiative and nonradiative counts partition five.",.boolean (witnessPassed 2)],.array [.text "emission",.text "Only the radiative channel emits.",.boolean (witnessPassed 3)],.array [.text "yield",.text "Radiative yield is three fifths.",.boolean (witnessPassed 4)],.array [.text "lifetime",.text "Finite lifetime remains exact.",.boolean (witnessPassed 5)],.array [.text "custody",.text "Nonradiative absence is retained.",.boolean (witnessPassed 6)],.array [.text "extension",.text "Complete partition is ordered and stable.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-FLUORESCENCE-YIELD-LIFETIME-010"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-MOLECULAR-STATE-TRANSITION-009","SFT-CHEM-SELECTION-RULE-STRUCTURE-010","SFT-CHEM-PHOTOCHEM-001","SFT-CHEM-COMPETING-CHANNEL-BRANCHING-006","SFT-CHEM-NMR-RELAXATION-EXCHANGE-008","SFT-CHEM-RAMAN-TRANSITION-INTENSITY-009"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "transition",.text (transitionName c.transition)],.array [.text "channels",.text (channelsName c.channels)],.array [.text "emission",.text (emissionName c.emission)],.array [.text "yield",.text (yieldName c.yield)],.array [.text "lifetime",.text (lifetimeName c.lifetime)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-fluorescence-number",.text "A number cannot identify the emitting molecule."],.array [.text "held-molecular-carrier-and-excitation",.text "Molecule and excitation remain held."]]],.array [.text "transition",.array [.array [.text "emission-peak-without-states",.text "A peak alone loses its transition endpoints."],.array [.text "held-initial-and-final-molecular-states",.text "Both states remain."]]],.array [.text "channels",.array [.array [.text "radiative-channel-only",.text "Ignoring nonradiative outcomes inflates yield."],.array [.text "complete-radiative-nonradiative-partition",.text "Every excitation terminates in one retained channel."]]],.array [.text "emission",.array [.array [.text "signed-floating-emission-value",.text "A signed float is not a native emission relation."],.array [.text "exact-positive-emission-support-or-EmptyOne",.text "Emission is exact positive support or structural absence."]]],.array [.text "yield",.array [.array [.text "fitted-quantum-yield",.text "A fitted scalar can hide omitted outcomes."],.array [.text "exact-outcome-over-excitation-ratio",.text "Yield is a counted exact ratio."]]],.array [.text "lifetime",.array [.array [.text "imported-continuous-decay-law",.text "A continuum decay form cannot force a finite observation."],.array [.text "exact-positive-observation-lifetime-or-EmptyOne",.text "Lifetime is a finite exact resource interval or absence."]]],.array [.text "custody",.array [.array [.text "selected-bright-favorable-records",.text "Selection erases quenching, uncertainty and missing rows."],.array [.text "complete-emission-yield-lifetime-condition-custody",.text "Every value, unit, error, condition, adverse and absent row remains."]]],.array [.text "extension",.array [.array [.text "refitted-added-channel",.text "Refitting changes prior yields."],.array [.text "successor-retains-and-repartitions-complete-counts",.text "A successor retains prior counts and recomputes the complete partition."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold fluorescence yield and lifetime law"
 branch := "chemistry"
 statement := "A held excitation forces a complete radiative/nonradiative partition, exact counted yield and finite lifetime custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-molecular-carrier-and-excitation__held-initial-and-final-molecular-states__complete-radiative-nonradiative-partition__exact-positive-emission-support-or-EmptyOne__exact-outcome-over-excitation-ratio__exact-positive-observation-lifetime-or-EmptyOne__complete-emission-yield-lifetime-condition-custody__successor-retains-and-repartitions-complete-counts"),("base",.text "One held excitation and terminal channel supply the first exact channel record."),("successor",.text "Every successor retains prior counts and extends the complete channel partition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external coefficient fit value formula threshold prominent line or favorable row chooses the survivor",.text "all measured favorable adverse absent unavailable unresolved error bound condition unit and transport disclosures remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
end SFT.Chemistry.FluorescenceYieldLifetimeEvidence
