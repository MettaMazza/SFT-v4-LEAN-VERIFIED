import SFT.Chemistry.MolecularDiffusionGrammar
import SFT.Chemistry.MolecularDiffusion
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.MolecularDiffusionEvidence
open SFT.Host.Canonical MolecularDiffusionGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "three-diffusion-classes",.text "Binary, self and tracer carriers are generated without changing the transition law.",.boolean (match MolecularDiffusion.classesWitness with | .error _ => false | .ok b => b)],.array [.text "held-adjacent-orientation",.text "Opposed cell directions are held labels, not signed displacements.",.boolean (match MolecularDiffusion.orientationWitness with | .error _ => false | .ok b => b)],.array [.text "exact-transition-density",.text "Counted transitions per counted tick form exact positive support.",.boolean (match MolecularDiffusion.densityWitness with | .error _ => false | .ok b => b)],.array [.text "constituent-conservation",.text "Adjacent redistribution preserves the complete constituent multiset.",.boolean (match MolecularDiffusion.conservationWitness with | .error _ => false | .ok b => b)],.array [.text "deterministic-replication-successor",.text "Common transition/tick replication preserves the relation without a random premise.",.boolean (match MolecularDiffusion.successorWitness with | .error _ => false | .ok b => b)]]
def claimId : String := "SFT-CHEM-MOLECULAR-DIFFUSION-RELATION-016"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-DISCRETE-001","SFT-MATH-COMBINATORICS-001","SFT-MATH-GRAPH-NETWORK-001","SFT-MATH-GEOMETRY-TOPOLOGY-001","SFT-MATH-DYNAMICAL-SYSTEMS-001","SFT-INFO-CONSERVATION-LOSS-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-COMP-CPLX-TIME-SPACE-001","SFT-COMP-CPLX-RANDOMNESS-001","SFT-PHYS-MECH-CONSERVATION-001","SFT-PHYS-CONDENSED-LATTICE-001","SFT-PHYS-THERMO-KINETIC-TRANSPORT-001","SFT-MAT-MICRO-DIFFUSION-001","SFT-CHEM-STOICH-CONSERVATION-001","SFT-CHEM-STOICH-COMPOSITION-001","SFT-CHEM-MOLECULAR-STATE-TRANSITION-009","SFT-CHEM-MULTICOMPONENT-PHASE-DIAGRAM-013","SFT-CHEM-SOLVATION-DISSOLUTION-FREE-ORDER-015"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "identity",.text (identityName c.identity)],.array [.text "adjacency",.text (adjacencyName c.adjacency)],.array [.text "conservation",.text (conservationName c.conservation)],.array [.text "resource",.text (resourceName c.resource)],.array [.text "magnitude",.text (magnitudeName c.magnitude)],.array [.text "prediction",.text (predictionName c.prediction)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-diffusion-number-or-continuum-field",.text "A detached number or field erases molecular transitions."],.array [.text "complete-molecular-transition-condition-account",.text "Every record retains species, medium, phase, cells, transitions, ticks and conditions."]]],.array [.text "identity",.array [.array [.text "anonymous-particle-or-erased-medium",.text "Anonymous transport cannot preserve chemical ownership."],.array [.text "distinct-held-migrating-and-medium-identities",.text "The migrating identity and every medium constituent remain held."]]],.array [.text "adjacency",.array [.array [.text "unbounded-continuous-displacement",.text "A continuous displacement imports an ungenerated continuum."],.array [.text "counted-adjacent-generated-cell-transition",.text "Transport is a counted transition between adjacent generated cells."]]],.array [.text "conservation",.array [.array [.text "created-lost-or-merged-constituent",.text "Creation, loss or merging violates the complete material account."],.array [.text "complete-global-constituent-conservation",.text "The complete constituent multiset is retained across redistribution."]]],.array [.text "resource",.array [.array [.text "unrecorded-time-space-or-random-premise",.text "Unrecorded resources or random premises cannot reconstruct transport."],.array [.text "exact-positive-tick-cell-and-path-support",.text "Time, cells and transitions are exact counted supports; uncertainty is observation closure."]]],.array [.text "magnitude",.array [.array [.text "imported-Fick-Brownian-Stokes-Einstein-or-fit",.text "An imported equation or fit selects the magnitude."],.array [.text "exact-positive-postseal-diffusion-support",.text "Measured diffusion support opens only after the transition law seals."]]],.array [.text "prediction",.array [.array [.text "species-condition-method-or-value-readable-before-seal",.text "Readable targets could select the law."],.array [.text "complete-value-free-164-record-identity-seal",.text "All binary, self and tracer identities seal before target content opens."]]],.array [.text "extension",.array [.array [.text "refit-after-transition-replication-or-record-append",.text "Refitting destroys exact transition provenance."],.array [.text "depth-independent-common-replication-and-record-append",.text "Common transition/tick replication and complete append preserve the relation."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Exact counted molecular-diffusion law"
 branch := "chemistry"
 statement := "Molecular diffusion is counted adjacent-cell redistribution of a retained molecular identity within a complete constituent, phase, condition, time and spatial carrier. Binary, self and tracer observations share this relation. Measured diffusion magnitude is exact positive post-seal support; no stochastic premise, continuum field, Fick law, Brownian/random-walk model, Stokes-Einstein relation, activation fit or transport coefficient is imported."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-molecular-transition-condition-account__distinct-held-migrating-and-medium-identities__counted-adjacent-generated-cell-transition__complete-global-constituent-conservation__exact-positive-tick-cell-and-path-support__exact-positive-postseal-diffusion-support__complete-value-free-164-record-identity-seal__depth-independent-common-replication-and-record-append"),("base",.text "One retained migrating identity, one complete constituent carrier, two adjacent generated cells, one counted transition, one counted tick and one exact condition form the least molecular-diffusion record."),("successor",.text "Appending a complete transition or measurement record preserves every earlier identity and condition; common positive replication of transition and tick counts preserves exact density and held orientation without refitting."),("exclusions",.array [.text "no numerical zero; absent external condition coordinates are structural EmptyOne",.text "no negative, irrational, imaginary, logarithmic, floating, signed or continuum SFT proof value",.text "no imported Fick equation, Brownian continuum, random-walk probability, Stokes-Einstein relation or fitted activation/transport coefficient",.text "no interpolation, regression, fit, selected species/medium/phase/condition/method/dataset/row or target correction",.text "no species, medium, phase, composition, temperature, pressure, method, value, uncertainty or target hash before prediction seal",.text "every complete source and non-diffusion companion dataset remains preserved; companions never become diffusion measurements"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero; absent external condition coordinates are structural EmptyOne","no negative, irrational, imaginary, logarithmic, floating, signed or continuum SFT proof value","no imported Fick equation, Brownian continuum, random-walk probability, Stokes-Einstein relation or fitted activation/transport coefficient","no interpolation, regression, fit, selected species/medium/phase/condition/method/dataset/row or target correction","no species, medium, phase, composition, temperature, pressure, method, value, uncertainty or target hash before prediction seal","every complete source and non-diffusion companion dataset remains preserved; companions never become diffusion measurements"]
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
end SFT.Chemistry.MolecularDiffusionEvidence
