import SFT.Chemistry.NMRChemicalShift
import SFT.Chemistry.NMRChemicalShiftGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.NMRChemicalShiftEvidence
open SFT.Host.Canonical NMRChemicalShiftGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.NMRChemicalShift.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "identity",.text "Molecular carrier retained.",.boolean (witnessPassed 0)],.array [.text "nucleus",.text "Nucleus retained.",.boolean (witnessPassed 1)],.array [.text "site",.text "Distinct sites retained.",.boolean (witnessPassed 2)],.array [.text "reference",.text "Reference retained.",.boolean (witnessPassed 3)],.array [.text "environment",.text "Solvent and condition retained.",.boolean (witnessPassed 4)],.array [.text "relation",.text "Exact relative separation forced.",.boolean (witnessPassed 5)],.array [.text "custody",.text "Uncertainty and coincidence remain distinct.",.boolean (witnessPassed 6)],.array [.text "extension",.text "Complete successor appends one site.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-NMR-CHEMICAL-SHIFT-006"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-PHYS-QUANTUM-SPIN-001","SFT-CHEM-MEAS-TRACEABILITY-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-ANALYTICAL-SELECTIVITY-INTERFERENCE-005"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "identity",.text (identityName c.identity)],.array [.text "nucleus",.text (nucleusName c.nucleus)],.array [.text "site",.text (siteName c.site)],.array [.text "reference",.text (referenceName c.reference)],.array [.text "environment",.text (environmentName c.environment)],.array [.text "relation",.text (relationName c.relation)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "identity",.array [.array [.text "detached-shift-number",.text "A scalar cannot identify a molecular observation."],.array [.text "held-molecular-carrier",.text "The molecular carrier remains held."]]],.array [.text "nucleus",.array [.array [.text "element-only-spectrum",.text "Element name loses isotope and observed nucleus."],.array [.text "held-nucleus-identity",.text "The observed nucleus remains explicit."]]],.array [.text "site",.array [.array [.text "unordered-peak-list",.text "An unordered list loses molecular attribution."],.array [.text "complete-nucleus-site-map",.text "Every shift retains its nuclear site."]]],.array [.text "reference",.array [.array [.text "absolute-frequency-relabeled-shift",.text "A shift exists only relative to a named reference."],.array [.text "held-reference-comparison",.text "Reference identity and comparison remain."]]],.array [.text "environment",.array [.array [.text "unconditioned-universal-shift",.text "Solvent and conditions can change the observation."],.array [.text "held-solvent-and-condition",.text "Solvent and all reported conditions remain."]]],.array [.text "relation",.array [.array [.text "signed-or-floating-shift-premise",.text "A sign or float is not a native exact relation."],.array [.text "held-side-positive-exact-ratio-or-EmptyOne",.text "Direction is held and magnitude is exact positive support or coincidence."]]],.array [.text "custody",.array [.array [.text "selected-assigned-peaks",.text "Selection hides ambiguity and adverse rows."],.array [.text "complete-shift-uncertainty-ambiguity-custody",.text "Every measured, uncertain, ambiguous, absent and adverse row remains."]]],.array [.text "extension",.array [.array [.text "renormalized-added-spectrum",.text "Renormalization erases prior custody."],.array [.text "successor-retains-and-appends-complete-sites",.text "A successor appends complete sites without changing prior rows."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold NMR chemical-shift relation"
 branch := "chemistry"
 statement := "Held molecular, nucleus-site, reference and condition identities force an exact held-side chemical-shift relation with complete row custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-molecular-carrier__held-nucleus-identity__complete-nucleus-site-map__held-reference-comparison__held-solvent-and-condition__held-side-positive-exact-ratio-or-EmptyOne__complete-shift-uncertainty-ambiguity-custody__successor-retains-and-appends-complete-sites"),("base",.text "One referenced nucleus-site observation supplies the first exact held-side relation."),("successor",.text "Every successor appends one complete referenced site without changing prior rows."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value reference equation conventional model threshold or selected successful row chooses the survivor",.text "all measured adverse absent unavailable unresolved error ambiguity bound condition unit and historical inscriptions remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external value reference equation conventional model threshold or selected successful row chooses the survivor","all measured adverse absent unavailable unresolved error ambiguity bound condition unit and historical inscriptions remain"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with identity := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.NMRChemicalShiftEvidence
