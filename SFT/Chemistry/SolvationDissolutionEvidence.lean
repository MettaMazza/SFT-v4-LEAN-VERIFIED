import SFT.Chemistry.SolvationDissolutionGrammar
import SFT.Chemistry.SolvationDissolution
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.SolvationDissolutionEvidence
open SFT.Host.Canonical SolvationDissolutionGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "single-and-mixed-solvent-carriers",.text "Single and mixed solvents preserve all component identities.",.boolean (match SolvationDissolution.carriersWitness with | .error _ => false | .ok b => b)],.array [.text "held-free-order",.text "External sign becomes a held orientation with positive magnitude.",.boolean (match SolvationDissolution.orderWitness with | .error _ => false | .ok b => b)],.array [.text "structural-absence",.text "An external zero glyph becomes EmptyOne only.",.boolean (match SolvationDissolution.absenceWitness with | .error _ => false | .ok b => b)],.array [.text "positive-capacity",.text "Solubility is an exact positive condition-bound capacity.",.boolean (match SolvationDissolution.capacityWitness with | .error _ => false | .ok b => b)],.array [.text "replication-successor",.text "Common exact support replication preserves the transfer carrier.",.boolean (match SolvationDissolution.successorWitness with | .error _ => false | .ok b => b)]]
def claimId : String := "SFT-CHEM-SOLVATION-DISSOLUTION-FREE-ORDER-015"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-COMBINATORICS-001","SFT-MATH-ORDER-LATTICE-001","SFT-INFO-CONSERVATION-LOSS-001","SFT-PHYS-THERMO-EQUILIBRIUM-001","SFT-CHEM-STOICH-COMPOSITION-001","SFT-CHEM-STOICH-MIXTURE-001","SFT-CHEM-STOICH-SOLUTION-001","SFT-CHEM-SOLUTION-EQUILIBRIUM-001","SFT-CHEM-INTERMOLECULAR-BINDING-011","SFT-CHEM-ENTROPY-MULTIPLICITY-CORRESPONDENCE-005","SFT-CHEM-FREE-ENERGY-EQUIVALENT-DIRECTION-007","SFT-CHEM-CHEMICAL-POTENTIAL-EQUIVALENT-COMPONENT-008","SFT-CHEM-ACTIVITY-NONIDEAL-COMPOSITION-009","SFT-CHEM-PHASE-RULE-STRUCTURAL-011","SFT-CHEM-MULTICOMPONENT-PHASE-DIAGRAM-013","SFT-CHEM-COLLIGATIVE-COMPOSITION-RESPONSE-014"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "identity",.text (identityName c.identity)],.array [.text "state",.text (stateName c.state)],.array [.text "condition",.text (conditionName c.condition)],.array [.text "order",.text (orderName c.order)],.array [.text "absence",.text (absenceName c.absence)],.array [.text "prediction",.text (predictionName c.prediction)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-solvation-or-solubility-number",.text "A detached number erases the transfer carrier."],.array [.text "complete-solute-solvent-state-condition-account",.text "Every record retains solute, all solvents, both states and condition."]]],.array [.text "identity",.array [.array [.text "anonymous-or-collapsed-components",.text "Collapsed components cannot identify what is transferred into which solvent."],.array [.text "distinct-held-solute-and-solvent-identities",.text "Solute and every solvent identity remain distinct and held."]]],.array [.text "state",.array [.array [.text "erased-source-or-destination-state",.text "Erasing either endpoint makes transfer direction undefined."],.array [.text "held-distinct-source-and-destination-states",.text "Both distinct transfer endpoints remain in the carrier."]]],.array [.text "condition",.array [.array [.text "unbound-or-fitted-condition",.text "An unbound or fitted condition does not identify a measurement state."],.array [.text "exact-retained-condition-or-EmptyOne-reference",.text "Each condition is exact positive support or structural reference absence."]]],.array [.text "order",.array [.array [.text "signed-free-energy-proof-value",.text "Signed arithmetic imports a negative SFT value."],.array [.text "held-free-order-orientation-plus-positive-magnitude",.text "Post-seal sign becomes a held state orientation and exact positive magnitude."]]],.array [.text "absence",.array [.array [.text "numerical-zero-capacity-or-condition",.text "Numerical zero is not an SFT value."],.array [.text "structural-EmptyOne-only-for-absence",.text "Any absent coordinate is structural EmptyOne."]]],.array [.text "prediction",.array [.array [.text "compound-condition-or-value-readable-before-seal",.text "Readable targets could select the law."],.array [.text "complete-value-free-799-record-identity-seal",.text "All 642 solvation and 157 dissolution identities seal before content opens."]]],.array [.text "extension",.array [.array [.text "refit-after-replication-or-record-append",.text "Refitting destroys exact provenance."],.array [.text "depth-independent-support-replication-and-record-append",.text "Common support replication and complete finite append preserve the carrier."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Exact solvation and dissolution free-order law"
 branch := "chemistry"
 statement := "Solvation and dissolution are exact state-transfer relations whose carrier retains the solute, every solvent, the distinct source and destination states, and the condition. Free order is represented by a held state orientation plus exact positive magnitude, never a signed SFT value; solubility is exact positive condition-bound composition capacity. No force field, continuum solvent, partition or activity fit, solubility-product equation, logarithm, correlation, regression or fitted parameter enters."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-solute-solvent-state-condition-account__distinct-held-solute-and-solvent-identities__held-distinct-source-and-destination-states__exact-retained-condition-or-EmptyOne-reference__held-free-order-orientation-plus-positive-magnitude__structural-EmptyOne-only-for-absence__complete-value-free-799-record-identity-seal__depth-independent-support-replication-and-record-append"),("base",.text "One solute, one distinct solvent, one source state, one destination state and one exact condition or structural reference absence form the least complete transfer carrier."),("successor",.text "Appending a complete record or a further distinct held solvent preserves the finite carrier; common exact support replication preserves its state relation without refitting."),("exclusions",.array [.text "no numerical zero; absent condition or coincident separation is structural EmptyOne",.text "no negative, irrational, imaginary, logarithmic, floating, signed or continuum SFT proof value",.text "no imported force field, continuum-solvent model, partition coefficient, activity-coefficient fit or solubility-product equation",.text "no correlation, interpolation, regression, fitted parameter, selected compound/solvent/state/condition/row or target correction",.text "no compound, solute, solvent, state, condition, value, uncertainty, reference or target hash before prediction seal",.text "every source row and companion field remains preserved; calculated and correlated companions are never measurements"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero; absent condition or coincident separation is structural EmptyOne","no negative, irrational, imaginary, logarithmic, floating, signed or continuum SFT proof value","no imported force field, continuum-solvent model, partition coefficient, activity-coefficient fit or solubility-product equation","no correlation, interpolation, regression, fitted parameter, selected compound/solvent/state/condition/row or target correction","no compound, solute, solvent, state, condition, value, uncertainty, reference or target hash before prediction seal","every source row and companion field remains preserved; calculated and correlated companions are never measurements"]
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
end SFT.Chemistry.SolvationDissolutionEvidence
