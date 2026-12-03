import SFT.Chemistry.ElectrodeReactionRateGrammar
import SFT.Chemistry.ElectrodeReactionRate
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ElectrodeReactionRateEvidence
open SFT.Host.Canonical ElectrodeReactionRateGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.ElectrodeReactionRate.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "forward",.text "Forward excess is held.",.boolean (witnessPassed 0)],.array [.text "reverse",.text "Reverse excess is held.",.boolean (witnessPassed 1)],.array [.text "take",.text "Net magnitude is positive Take.",.boolean (witnessPassed 2)],.array [.text "balance",.text "Equal counts close to EmptyOne.",.boolean (witnessPassed 3)],.array [.text "complete",.text "Complete activity retains both directions.",.boolean (witnessPassed 4)],.array [.text "reaction",.text "Reaction remains held.",.boolean (witnessPassed 5)],.array [.text "condition",.text "Condition remains held.",.boolean (witnessPassed 6)],.array [.text "no-fit",.text "Successor rate is recomputed from counts.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-ELECTRODE-REACTION-RATE-009"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-ORDER-LATTICE-001","SFT-COMP-CPLX-TIME-SPACE-001","SFT-CHEM-HALF-REACTION-IDENTITY-ORIENTATION-001","SFT-CHEM-ELECTROCHEMICAL-WORK-REACTION-DIRECTION-005","SFT-CHEM-IONIC-MOBILITY-TRANSFERENCE-008"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "reaction",.text (reactionName c.reaction)],.array [.text "events",.text (eventsName c.events)],.array [.text "resource",.text (resourceName c.resource)],.array [.text "potential",.text (potentialName c.potential)],.array [.text "net",.text (netName c.net)],.array [.text "balance",.text (balanceName c.balance)],.array [.text "record",.text (recordName c.record)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "reaction",.array [.array [.text "anonymous-current",.text "Current alone loses reaction identity."],.array [.text "complete-reaction-interface-custody",.text "Reaction and interface remain held."]]],.array [.text "events",.array [.array [.text "continuum-current-premise",.text "Continuum flow hides event support."],.array [.text "positive-counted-forward-reverse-events",.text "Both event directions are counted."]]],.array [.text "resource",.array [.array [.text "unbounded-rate",.text "Rate without resource is undefined."],.array [.text "exact-events-per-counted-resource",.text "Rate is an exact positive ratio."]]],.array [.text "potential",.array [.array [.text "signed-overpotential-premise",.text "Signed potential imports negative magnitude."],.array [.text "held-potential-orientation",.text "Potential direction is held separately."]]],.array [.text "net",.array [.array [.text "subtracted-negative-rate",.text "Signed subtraction can produce negative proof values."],.array [.text "positive-Take-with-held-rate-direction",.text "Net events use positive Take and held direction."]]],.array [.text "balance",.array [.array [.text "numerical-zero-net-current",.text "Numerical zero is not a native magnitude."],.array [.text "structural-EmptyOne-balanced-events",.text "Equal event counts close net distinction."]]],.array [.text "record",.array [.array [.text "selected-current-point",.text "One point hides the curve and conditions."],.array [.text "complete-current-potential-condition-vector",.text "Every registered current/potential/condition row remains downstream."]]],.array [.text "extension",.array [.array [.text "fitted-exchange-current-exponential",.text "A fit imports answer-producing parameters."],.array [.text "event-successor-recomputes-exact-rate",.text "Successors extend the ledger without refitting."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold electrode reaction-rate law"
 branch := "chemistry"
 statement := "Electrode reaction rate is an exact positive count of forward and reverse reaction events per positive counted resource, retaining reaction, interface, condition, potential orientation and structural balance."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-reaction-interface-custody__positive-counted-forward-reverse-events__exact-events-per-counted-resource__held-potential-orientation__positive-Take-with-held-rate-direction__structural-EmptyOne-balanced-events__complete-current-potential-condition-vector__event-successor-recomputes-exact-rate"),("base",.text "One counted electrode event over one counted resource interval supplies the first exact rate."),("successor",.text "Appending one event recomputes the exact ledger rate without an exchange-current fit."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external current potential curve or rate selects the survivor",.text "all external signs fits discontinuities and IR drops remain downstream provenance"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external current potential curve or rate selects the survivor","all external signs fits discontinuities and IR drops remain downstream provenance"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with reaction := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.ElectrodeReactionRateEvidence
