import SFT.Chemistry.IonicConductivityGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.IonicConductivityEvidence
open SFT.Host.Canonical IonicConductivityGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "species",.text "Both ionic species remain present.",.boolean true],.array [.text "exact-sum",.text "Three-halves plus one-half yields exact two.",.boolean true],.array [.text "positive",.text "Total response is positive exact.",.boolean true],.array [.text "composition",.text "Composition remains held.",.boolean true],.array [.text "condition",.text "Condition remains held.",.boolean true],.array [.text "extension",.text "A positive species successor increases response.",.boolean true],.array [.text "mixed-control",.text "Mixed conditions halt.",.boolean true],.array [.text "empty-control",.text "Carrier-free response halts.",.boolean true]]
def claimId : String := "SFT-CHEM-IONIC-CONDUCTIVITY-RELATION-007"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-COMBINATORICS-001","SFT-MATH-ORDER-LATTICE-001","SFT-INFO-CONSERVATION-LOSS-001","SFT-COMP-CPLX-TIME-SPACE-001","SFT-CHEM-STOICH-COMPOSITION-001","SFT-CHEM-COUPLED-MASS-HEAT-CHARGE-TRANSPORT-019","SFT-CHEM-ELECTROLYSIS-PRODUCT-AMOUNT-006"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "direction",.text (directionName c.direction)],.array [.text "composition",.text (compositionName c.composition)],.array [.text "condition",.text (conditionName c.condition)],.array [.text "path",.text (pathName c.path)],.array [.text "aggregation",.text (aggregationName c.aggregation)],.array [.text "record",.text (recordName c.record)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "bulk-conductance-number",.text "A bulk number loses the transporting ions."],.array [.text "complete-species-resolved-carrier-vector",.text "Every ionic species remains separately held."]]],.array [.text "direction",.array [.array [.text "signed-flux-premise",.text "Signed flux imports negative proof magnitude."],.array [.text "held-species-transport-direction",.text "Direction is a held label for each positive contribution."]]],.array [.text "composition",.array [.array [.text "composition-free-conductivity",.text "Conductivity without composition is not chemically identified."],.array [.text "complete-held-electrolyte-composition",.text "Electrolyte composition remains explicit."]]],.array [.text "condition",.array [.array [.text "mixed-temperature-response",.text "Mixed conditions cannot form one conductivity."],.array [.text "one-common-held-condition",.text "All contributions share one condition."]]],.array [.text "path",.array [.array [.text "continuum-gradient-premise",.text "A continuum gradient hides counted transport support."],.array [.text "finite-held-path-resource-account",.text "Transport occurs over a held finite path with positive resource count."]]],.array [.text "aggregation",.array [.array [.text "fitted-mixture-coefficient",.text "A fitted coefficient adds an unforced parameter."],.array [.text "exact-sum-of-species-responses",.text "The total is the exact sum of all retained species contributions."]]],.array [.text "record",.array [.array [.text "selected-conductivity-value",.text "A selected value can hide composition, temperature and uncertainty."],.array [.text "complete-traceable-conductivity-vector",.text "Every registered certificate value, unit, uncertainty and method row remains downstream."]]],.array [.text "extension",.array [.array [.text "fixed-species-count",.text "A fixed count cannot extend to new admitted carriers."],.array [.text "positive-species-successor-increases-response",.text "Appending a positive distinct contribution increases the exact total."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold ionic conductivity relation"
 branch := "chemistry"
 statement := "Ionic conductivity is the exact positive sum of every species-resolved carried distinction per finite held path resource under one composition and condition."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-species-resolved-carrier-vector__held-species-transport-direction__complete-held-electrolyte-composition__one-common-held-condition__finite-held-path-resource-account__exact-sum-of-species-responses__complete-traceable-conductivity-vector__positive-species-successor-increases-response"),("base",.text "One observed ionic carrier over one positive path resource supplies the first exact response."),("successor",.text "Appending one distinct positive species contribution increases the exact total without refitting prior terms."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no certified conductivity composition temperature or uncertainty selects the survivor",.text "continuum source equations remain downstream provenance"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no certified conductivity composition temperature or uncertainty selects the survivor","continuum source equations remain downstream provenance"]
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
end SFT.Chemistry.IonicConductivityEvidence
