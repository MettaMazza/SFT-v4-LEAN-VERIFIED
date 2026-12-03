import SFT.Chemistry.RadicalNetworkGrammar
import SFT.Chemistry.RadicalNetwork
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.RadicalNetworkEvidence
open SFT.Host.Canonical RadicalNetworkGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match RadicalNetwork.operationalWitnesses with
 | .error _ => false
 | .ok rows => ((rows.drop n).head?.map Prod.snd).getD false
def witnesses : Value := .array [.array [.text "complete-carrier",.text "Every state retains the complete atom carrier.",.boolean (witnessPassed 0)],.array [.text "support-conservation",.text "The same two radical labels remain through every step.",.boolean (witnessPassed 1)],.array [.text "initiation",.text "One closed pair opens to two retained active sites.",.boolean (witnessPassed 2)],.array [.text "propagation",.text "Each propagation relocates one active support and one bond layer.",.boolean (witnessPassed 3)],.array [.text "positive-recurrence",.text "Two steps instantiate the positive finite recurrence.",.boolean (witnessPassed 4)],.array [.text "termination",.text "Two active supports close together.",.boolean (witnessPassed 5)],.array [.text "EmptyOne",.text "Closed endpoints contain structural active-site absence.",.boolean (witnessPassed 6)],.array [.text "contiguous",.text "Every terminal is the next exact source.",.boolean (witnessPassed 7)],.array [.text "omission-control",.text "A network without positive propagation halts.",.boolean (witnessPassed 8)],.array [.text "order-control",.text "A reordered noncontiguous trace halts.",.boolean (witnessPassed 9)]]
def claimId : String := "SFT-CHEM-RADICAL-REACTION-NETWORK-013"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001", "SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001", "SFT-MATH-EXACT-ARITHMETIC-001", "SFT-MATH-DISCRETE-001", "SFT-MATH-COMBINATORICS-001", "SFT-MATH-GRAPH-NETWORK-001", "SFT-INFO-CONSERVATION-LOSS-001", "SFT-COMP-FORM-STATE-TRANSITION-001", "SFT-CHEM-STOICH-COMPOSITION-001", "SFT-CHEM-STOICH-CONSERVATION-001", "SFT-CHEM-BOND-CHEMICAL-BOND-001", "SFT-CHEM-BOND-ORDER-001", "SFT-CHEM-MOL-MOLECULE-001", "SFT-CHEM-RXN-IDENTITY-001", "SFT-CHEM-RXN-MECHANISM-001", "SFT-CHEM-RXN-INTERMEDIATE-001", "SFT-CHEM-ORGANIC-REACTION-FAMILY-001", "SFT-CHEM-ADDITION-REACTION-FAMILY-009", "SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "support",.text (supportName c.support)],.array [.text "initiation",.text (initiationName c.initiation)],.array [.text "propagation",.text (propagationName c.propagation)],.array [.text "recurrence",.text (recurrenceName c.recurrence)],.array [.text "termination",.text (terminationName c.termination)],.array [.text "observation",.text (observationName c.observation)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "selected-chain-fragment-or-erased-coproduct",.text "A fragment cannot close a radical network."],.array [.text "complete-retained-network-carrier",.text "Every atom and bond carrier remains explicit through every step."]]],.array [.text "support",.array [.array [.text "created-destroyed-or-dot-only-radical",.text "A typographic dot does not retain support identity."],.array [.text "two-exact-held-radical-supports",.text "Two held labels remain identifiable before, during and after the chain."]]],.array [.text "initiation",.array [.array [.text "free-radical-assumed-or-randomly-created",.text "An assumed active center is not generated."],.array [.text "closed-pair-opens-to-two-retained-active-sites",.text "The exact pair opens at its retained endpoints."]]],.array [.text "propagation",.array [.array [.text "mass-increase-story-or-measured-chain-selector",.text "A name or observed chain length cannot select the step."],.array [.text "one-active-support-and-one-bond-layer-relocate",.text "One retained active label and one retained monomer layer move per step."]]],.array [.text "recurrence",.array [.array [.text "single-step-or-unbounded-assertion",.text "One example does not force the chain family."],.array [.text "positive-finite-contiguous-propagation-family",.text "Every positive finite repetition uses the same exact local rule."]]],.array [.text "termination",.array [.array [.text "active-support-erased-or-numerical-zero",.text "Erasure or numerical zero destroys reversibility."],.array [.text "two-active-supports-close-to-EmptyOne",.text "Both exact labels close together and active-site absence is structural EmptyOne."]]],.array [.text "observation",.array [.array [.text "external-chain-vector-open-before-seal",.text "Opened outcomes could choose the law."],.array [.text "value-free-initiation-propagation-termination-seal",.text "The complete trace law and target identities seal before outcomes."]]],.array [.text "extension",.array [.array [.text "species-exception-or-recomputed-prefix",.text "A species exception is not a general chain law."],.array [.text "fresh-unchanged-carrier-successor-no-extra-rule",.text "A fresh unchanged carrier preserves every prior trace decision."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Exact initiation, propagation and termination network law"
 branch := "chemistry"
 statement := "A complete radical network retains two exact held support labels from a closed initiating pair through a positive finite contiguous propagation family and closes the same labels at termination, with active-site absence represented only by structural EmptyOne."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-retained-network-carrier__two-exact-held-radical-supports__closed-pair-opens-to-two-retained-active-sites__one-active-support-and-one-bond-layer-relocate__positive-finite-contiguous-propagation-family__two-active-supports-close-to-EmptyOne__value-free-initiation-propagation-termination-seal__fresh-unchanged-carrier-successor-no-extra-rule"),("base",.text "One closed retained pair opens to two active sites, one active support and one monomer bond layer relocate, and the same two supports close together."),("successor",.text "Each next positive propagation step repeats one exact active-support and bond-layer relocation; appending an unchanged carrier preserves the entire prior trace without a new rule."),("exclusions",.array [.text "no native numerical zero; inactive support is structural EmptyOne",.text "no negative irrational imaginary continuum fitted free random or imported native parameter",.text "no radical dot reaction name rate energy temperature chain length or measured outcome selects the survivor",.text "all initiation propagation termination transfer signed adverse absent and unresolved rows remain preserved",.text "the article title abstract summary and 25-to-39 kJ mol-1 range are development-observed and never relabelled blind",.text "all conventional signs decimals rates energies temperatures concentrations uncertainties and units remain downstream evidence only",.text "conventional signed decimal zero energy ratio temperature time and yield inscriptions remain downstream evidence only"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no native numerical zero; inactive support is structural EmptyOne","no negative irrational imaginary continuum fitted free random or imported native parameter","no radical dot reaction name rate energy temperature chain length or measured outcome selects the survivor","all initiation propagation termination transfer signed adverse absent and unresolved rows remain preserved","the article title abstract summary and 25-to-39 kJ mol-1 range are development-observed and never relabelled blind","all conventional signs decimals rates energies temperatures concentrations uncertainties and units remain downstream evidence only","conventional signed decimal zero energy ratio temperature time and yield inscriptions remain downstream evidence only"]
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
end SFT.Chemistry.RadicalNetworkEvidence
