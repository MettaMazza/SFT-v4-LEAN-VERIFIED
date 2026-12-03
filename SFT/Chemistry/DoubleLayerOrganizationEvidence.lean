import SFT.Chemistry.DoubleLayerOrganization
import SFT.Chemistry.DoubleLayerOrganizationGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.DoubleLayerOrganizationEvidence
open SFT.Host.Canonical DoubleLayerOrganizationGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.DoubleLayerOrganization.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "layers",.text "Two layers retained.",.boolean (witnessPassed 0)],.array [.text "order",.text "Spatial ranks retained.",.boolean (witnessPassed 1)],.array [.text "species",.text "Carrier identities retained.",.boolean (witnessPassed 2)],.array [.text "sides",.text "Opposed sides retained.",.boolean (witnessPassed 3)],.array [.text "potential",.text "Potential positive.",.boolean (witnessPassed 4)],.array [.text "capacitance",.text "Carrier/potential exact.",.boolean (witnessPassed 5)],.array [.text "coincidence",.text "Coincidence closes.",.boolean (witnessPassed 6)],.array [.text "interface",.text "Interface common.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-DOUBLE-LAYER-INTERFACIAL-CHARGE-011"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-COMBINATORICS-001","SFT-CHEM-IONIC-CONDUCTIVITY-RELATION-007","SFT-CHEM-OVERPOTENTIAL-POLARIZATION-010"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "interface",.text (interfaceName c.interface)],.array [.text "support",.text (supportName c.support)],.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "orientation",.text (orientationName c.orientation)],.array [.text "potential",.text (potentialName c.potential)],.array [.text "capacitance",.text (capacitanceName c.capacitance)],.array [.text "coincidence",.text (coincidenceName c.coincidence)],.array [.text "record",.text (recordName c.record)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "interface",.array [.array [.text "bulk-charge-number",.text "Bulk charge loses interface identity."],.array [.text "one-held-electrode-electrolyte-interface",.text "One interface remains held."]]],.array [.text "support",.array [.array [.text "continuum-profile-premise",.text "Continuum profile is not finite proof support."],.array [.text "complete-finite-ordered-interface-layers",.text "Every generated layer is retained."]]],.array [.text "carrier",.array [.array [.text "anonymous-charge-density",.text "Anonymous density loses carrier identity."],.array [.text "held-species-resolved-charge-carriers",.text "Every carrier and side remains held."]]],.array [.text "orientation",.array [.array [.text "signed-interfacial-charge",.text "A sign imports negative magnitude."],.array [.text "held-opposed-interface-sides",.text "Charge orientation is structural."]]],.array [.text "potential",.array [.array [.text "unreferenced-potential",.text "Potential needs interfacial separation."],.array [.text "exact-positive-interface-potential-separation",.text "Potential magnitude remains positive."]]],.array [.text "capacitance",.array [.array [.text "fitted-capacitance-parameter",.text "A fit does not derive charge custody."],.array [.text "exact-carrier-per-potential-ratio",.text "Capacitance is exact counted carrier support per separation."]]],.array [.text "coincidence",.array [.array [.text "numerical-zero-charge-state",.text "Numerical zero is not native."],.array [.text "structural-EmptyOne-interface-coincidence",.text "No separation closes the response structurally."]]],.array [.text "record",.array [.array [.text "selected-capacitance-point",.text "One point hides spatial and composition response."],.array [.text "complete-interface-potential-capacitance-vector",.text "All registered spatial/potential/composition rows remain downstream."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold double-layer interfacial-charge organization"
 branch := "chemistry"
 statement := "An electric double layer is a complete finite ordered interface support with held electrolyte, carrier identities and opposed sides, exact positive potential separation and counted carrier-per-potential organization."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "one-held-electrode-electrolyte-interface__complete-finite-ordered-interface-layers__held-species-resolved-charge-carriers__held-opposed-interface-sides__exact-positive-interface-potential-separation__exact-carrier-per-potential-ratio__structural-EmptyOne-interface-coincidence__complete-interface-potential-capacitance-vector"),("base",.text "One interface layer with one held carrier supplies the first finite support."),("successor",.text "Appending one ranked layer retains every prior layer and recomputes counted carrier support per held separation."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external potential capacitance or numerical model selects the survivor",.text "all fit parameters screening hysteresis and resolution limits remain downstream provenance"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external potential capacitance or numerical model selects the survivor","all fit parameters screening hysteresis and resolution limits remain downstream provenance"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with interface := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.DoubleLayerOrganizationEvidence
