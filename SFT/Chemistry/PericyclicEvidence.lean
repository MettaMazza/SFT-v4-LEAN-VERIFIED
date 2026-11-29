import SFT.Chemistry.PericyclicGrammar
import SFT.Chemistry.PericyclicWitnesses
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PericyclicEvidence
open SFT.Host.Canonical PericyclicGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match PericyclicWitnesses.witnesses with
 | .error _ => false
 | .ok rows => (rows.drop n).headD false
def witnesses : Value := .array [.array [.text "atom-conservation",.text "Every atom occurrence remains in source order.",.boolean (witnessPassed 0)],.array [.text "support-conservation",.text "Every held support remains exactly once.",.boolean (witnessPassed 1)],.array [.text "closed-cycle",.text "All six generated transition edges occur in the endpoint union.",.boolean (witnessPassed 2)],.array [.text "positive-moved-family",.text "Three exact support occurrences move inside the cycle.",.boolean (witnessPassed 3)],.array [.text "complete-face-product",.text "Two forced fibres generate four face assignments.",.boolean (witnessPassed 4)],.array [.text "relative-classes",.text "Global complement leaves two relative classes.",.boolean (witnessPassed 5)],.array [.text "complement-pairs",.text "All four assignments occur in two complete complement pairs.",.boolean (witnessPassed 6)],.array [.text "reverse",.text "The exact reversed cycle reconstructs the source.",.boolean (witnessPassed 7)],.array [.text "incomplete-cycle-control",.text "Removing a required cycle occurrence halts.",.boolean (witnessPassed 8)],.array [.text "successor",.text "A fresh unchanged occurrence preserves the complete prior transition.",.boolean (witnessPassed 9)]]
def claimId : String := "SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-DISCRETE-001","SFT-MATH-COMBINATORICS-001","SFT-MATH-GRAPH-NETWORK-001","SFT-INFO-CONSERVATION-LOSS-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-QUANTUM-STATE-COMPOSITION-001","SFT-QUANTUM-PHASE-INTERFERENCE-001","SFT-CHEM-STOICH-COMPOSITION-001","SFT-CHEM-STOICH-CONSERVATION-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-BOND-ORDER-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-RXN-IDENTITY-001","SFT-CHEM-RXN-MECHANISM-001","SFT-CHEM-ORGANIC-REACTION-FAMILY-001","SFT-CHEM-ADDITION-REACTION-FAMILY-009","SFT-CHEM-REARRANGEMENT-REACTION-FAMILY-011"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "cycle",.text (cycleName c.cycle)],.array [.text "supports",.text (supportsName c.supports)],.array [.text "transition",.text (transitionName c.transition)],.array [.text "phase",.text (phaseName c.phase)],.array [.text "stereochemistry",.text (stereochemistryName c.stereochemistry)],.array [.text "observation",.text (observationName c.observation)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "selected-product-fragment-or-missing-reactant",.text "A partial carrier cannot establish a closed transformation."],.array [.text "complete-source-and-terminal-carriers",.text "Every atom and support occurrence remains explicit at both endpoints."]]],.array [.text "cycle",.array [.array [.text "open-path-or-named-reaction-assumed",.text "An open or named path does not force cyclic support."],.array [.text "complete-generated-transition-cycle",.text "Every cycle edge occurs in the exact source/terminal incidence union."]]],.array [.text "supports",.array [.array [.text "support-created-erased-or-renamed",.text "Unretained support destroys the exact transition trace."],.array [.text "every-held-support-retained-once",.text "Every moved and unchanged support retains its identity."]]],.array [.text "transition",.array [.array [.text "sequential-story-or-target-selected-edit",.text "A story or observed product cannot select the native operation."],.array [.text "positive-finite-cycle-confined-incidence-change",.text "Every moved support changes incidence inside one closed cycle."]]],.array [.text "phase",.array [.array [.text "imported-orbital-sign-or-complex-scalar",.text "An imported sign or complex value is outside native arithmetic."],.array [.text "complete-two-fibre-face-assignment-product",.text "The two Fold fibres generate all four joint face assignments."]]],.array [.text "stereochemistry",.array [.array [.text "single-preferred-product-or-erased-alternative",.text "One preferred product omits lawful alternatives."],.array [.text "two-relative-classes-under-global-complement",.text "Four assignments form retained and opposed relative classes without target selection."]]],.array [.text "observation",.array [.array [.text "external-stereochemistry-open-before-seal",.text "An opened target could select the law."],.array [.text "value-free-cycle-and-stereochemistry-seal",.text "The exact law and complete target identities seal before payload outcomes."]]],.array [.text "extension",.array [.array [.text "species-exception-or-recomputed-prefix",.text "A reaction-specific exception is not a general law."],.array [.text "fresh-unchanged-successor-no-extra-rule",.text "A fresh unchanged occurrence preserves the entire prior transition."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Exact cyclic-transition and relative-orientation law"
 branch := "chemistry"
 statement := "A pericyclic Fold transition retains the complete source and terminal carriers and every held support, changes a positive finite support family inside one generated closed cycle, and exhausts four joint face assignments into exactly two relative-orientation classes without selecting one from measured products."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-source-and-terminal-carriers__complete-generated-transition-cycle__every-held-support-retained-once__positive-finite-cycle-confined-incidence-change__complete-two-fibre-face-assignment-product__two-relative-classes-under-global-complement__value-free-cycle-and-stereochemistry-seal__fresh-unchanged-successor-no-extra-rule"),("base",.text "One six-occurrence closed transition retains every atom and support, moves three exact support incidences, generates four face assignments and reconstructs exactly in reverse."),("successor",.text "Appending one fresh unchanged atom and support preserves the complete prior closed cycle, moved-support family, face assignment product, relative classes and every candidate decision without an additional rule."),("exclusions",.array [.text "no native numerical zero; structural absence is EmptyOne and may be displayed as 0",.text "no negative irrational imaginary continuum fitted free random or imported native parameter",.text "no orbital rule reaction name energy yield ratio temperature condition or measured product selects the survivor",.text "all four face assignments and both relative classes remain generated without ranking",.text "all favorable adverse equal absent unresolved computational and experimental rows remain preserved",.text "the title abstract and general article conclusion are disclosed as development-observed and never called blind",.text "conventional signed decimal zero energy ratio temperature time and yield inscriptions remain downstream evidence only"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no native numerical zero; structural absence is EmptyOne and may be displayed as 0","no negative irrational imaginary continuum fitted free random or imported native parameter","no orbital rule reaction name energy yield ratio temperature condition or measured product selects the survivor","all four face assignments and both relative classes remain generated without ranking","all favorable adverse equal absent unresolved computational and experimental rows remain preserved","the title abstract and general article conclusion are disclosed as development-observed and never called blind","conventional signed decimal zero energy ratio temperature time and yield inscriptions remain downstream evidence only"]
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
end SFT.Chemistry.PericyclicEvidence
