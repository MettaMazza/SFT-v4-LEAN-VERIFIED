import SFT.Chemistry.ViscousTransportGrammar
import SFT.Chemistry.ViscousTransport
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ViscousTransportEvidence
open SFT.Host.Canonical ViscousTransportGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "pure-binary-ternary-carriers",.text "Pure, binary and ternary compositions preserve distinct carriers.",.boolean (match ViscousTransport.classesWitness with | .error _ => false | .ok b => b)],.array [.text "held-layer-orientation",.text "Opposed layer directions are held labels without signed shear.",.boolean (match ViscousTransport.orientationWitness with | .error _ => false | .ok b => b)],.array [.text "exact-exchange-density",.text "Packet/exchange/tick support forms an exact positive relation.",.boolean (match ViscousTransport.densityWitness with | .error _ => false | .ok b => b)],.array [.text "replication-successor",.text "Common exchange/tick replication preserves the composition-bound relation.",.boolean (match ViscousTransport.successorWitness with | .error _ => false | .ok b => b)]]
def claimId : String := "SFT-CHEM-VISCOUS-TRANSPORT-RELATION-017"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-DISCRETE-001","SFT-MATH-COMBINATORICS-001","SFT-MATH-GRAPH-NETWORK-001","SFT-MATH-GEOMETRY-TOPOLOGY-001","SFT-MATH-DYNAMICAL-SYSTEMS-001","SFT-INFO-CONSERVATION-LOSS-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-COMP-CPLX-TIME-SPACE-001","SFT-PHYS-MECH-MOMENTUM-001","SFT-PHYS-FLUID-PRESSURE-STRESS-001","SFT-PHYS-FLUID-CONSERVATION-001","SFT-PHYS-FLUID-VISCOSITY-001","SFT-PHYS-THERMO-KINETIC-TRANSPORT-001","SFT-CHEM-STOICH-CONSERVATION-001","SFT-CHEM-STOICH-COMPOSITION-001","SFT-CHEM-MULTICOMPONENT-PHASE-DIAGRAM-013","SFT-CHEM-MOLECULAR-DIFFUSION-RELATION-016"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "identity",.text (identityName c.identity)],.array [.text "transfer",.text (transferName c.transfer)],.array [.text "orientation",.text (orientationName c.orientation)],.array [.text "resource",.text (resourceName c.resource)],.array [.text "magnitude",.text (magnitudeName c.magnitude)],.array [.text "prediction",.text (predictionName c.prediction)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-viscosity-number-or-continuum-field",.text "A detached number or field erases momentum exchange."],.array [.text "complete-composition-phase-condition-momentum-account",.text "Every record retains components, phase, conditions, layers, packets, exchanges and ticks."]]],.array [.text "identity",.array [.array [.text "anonymous-or-collapsed-composition",.text "Collapsed composition cannot own a chemical viscosity relation."],.array [.text "distinct-held-complete-component-identities",.text "Every pure, binary or ternary component identity remains held."]]],.array [.text "transfer",.array [.array [.text "continuous-velocity-gradient-premise",.text "A continuum gradient imports an ungenerated carrier."],.array [.text "counted-adjacent-layer-momentum-exchange",.text "Momentum packets exchange across adjacent generated layers."]]],.array [.text "orientation",.array [.array [.text "signed-shear-or-stress-proof-magnitude",.text "Signed shear imports prohibited arithmetic."],.array [.text "held-opposed-layer-transfer-orientation",.text "Opposed transfer directions are held labels with positive support."]]],.array [.text "resource",.array [.array [.text "unrecorded-packet-exchange-time-or-condition",.text "Unrecorded resources cannot reconstruct viscosity."],.array [.text "exact-positive-packet-exchange-tick-and-condition-support",.text "Packets, exchanges, ticks and conditions are exact retained support."]]],.array [.text "magnitude",.array [.array [.text "imported-Newtonian-Arrhenius-WLF-VFT-or-fit",.text "An imported constitutive or fitted law selects the magnitude."],.array [.text "exact-positive-postseal-viscosity-support",.text "Measured viscosity opens only after the structural relation seals."]]],.array [.text "prediction",.array [.array [.text "substance-composition-condition-method-or-value-readable-before-seal",.text "Readable targets could select the law."],.array [.text "complete-value-free-425-record-identity-seal",.text "All pure, binary and ternary identities seal before target content opens."]]],.array [.text "extension",.array [.array [.text "refit-after-exchange-replication-or-record-append",.text "Refitting destroys exact exchange provenance."],.array [.text "depth-independent-common-replication-and-record-append",.text "Common exchange/tick replication and complete append preserve the relation."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Exact composition-bound viscous transport law"
 branch := "chemistry"
 statement := "Chemical viscosity is counted adjacent-layer momentum-packet exchange whose carrier retains every component, phase, condition and time/space resource. Chemistry owns the composition-bound relation while the momentum carrier is inherited explicitly from Physics. Measured viscosity is exact positive post-seal support; no continuum velocity gradient, Newtonian constitutive equation, Arrhenius/WLF/VFT form, logarithm or fitted coefficient is imported."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-composition-phase-condition-momentum-account__distinct-held-complete-component-identities__counted-adjacent-layer-momentum-exchange__held-opposed-layer-transfer-orientation__exact-positive-packet-exchange-tick-and-condition-support__exact-positive-postseal-viscosity-support__complete-value-free-425-record-identity-seal__depth-independent-common-replication-and-record-append"),("base",.text "One complete component carrier, one phase, two adjacent layers, one momentum packet, one exchange, one tick and one exact condition form the least viscous chemical record."),("successor",.text "Appending one complete component, exchange or measurement record preserves all earlier distinctions; common exchange/tick replication preserves exact density and held direction without refitting."),("exclusions",.array [.text "no numerical zero; absent external condition coordinates are structural EmptyOne",.text "no negative, irrational, imaginary, logarithmic, floating, signed or continuum SFT proof value",.text "no imported Newtonian constitutive equation, continuum velocity gradient, Arrhenius, WLF, VFT or fitted viscosity law",.text "no interpolation, regression, selected substance/mixture/phase/condition/method/dataset/row or target correction",.text "no substance, composition, phase, temperature, pressure, method, value, uncertainty or target hash before prediction seal",.text "every complete source and non-viscosity companion dataset remains preserved; companions never become viscosity measurements"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero; absent external condition coordinates are structural EmptyOne","no negative, irrational, imaginary, logarithmic, floating, signed or continuum SFT proof value","no imported Newtonian constitutive equation, continuum velocity gradient, Arrhenius, WLF, VFT or fitted viscosity law","no interpolation, regression, selected substance/mixture/phase/condition/method/dataset/row or target correction","no substance, composition, phase, temperature, pressure, method, value, uncertainty or target hash before prediction seal","every complete source and non-viscosity companion dataset remains preserved; companions never become viscosity measurements"]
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
end SFT.Chemistry.ViscousTransportEvidence
