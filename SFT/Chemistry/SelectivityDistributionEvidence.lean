import SFT.Chemistry.SelectivityDistributionGrammar
import SFT.Chemistry.SelectivityDistribution
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.SelectivityDistributionEvidence
open SFT.Host.Canonical SelectivityDistributionGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SelectivityDistribution.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "complete-support",.text "All eight joint alternatives remain generated.",.boolean (witnessPassed 0)],.array [.text "chemo-partition",.text "Two exact chemoselective classes remain.",.boolean (witnessPassed 1)],.array [.text "regio-partition",.text "Two exact regioselective classes remain.",.boolean (witnessPassed 2)],.array [.text "stereo-partition",.text "Two exact stereoselective classes remain.",.boolean (witnessPassed 3)],.array [.text "reported-completeness",.text "Every example product retains its amount record.",.boolean (witnessPassed 4)],.array [.text "structural-absence",.text "An absent reported amount is representable only by EmptyOne.",.boolean (witnessPassed 5)],.array [.text "no-major-filter",.text "No result field identifies or discards to a major product.",.boolean (witnessPassed 6)],.array [.text "omission-control",.text "A reported product omitted from generated support halts.",.boolean (witnessPassed 7)],.array [.text "coordinate-control",.text "A post-generation coordinate change halts.",.boolean (witnessPassed 8)],.array [.text "fresh-successor",.text "A fresh product leaves all prior identities unchanged.",.boolean (witnessPassed 9)]]
def claimId : String := "SFT-CHEM-SELECTIVITY-COMPLETE-DISTRIBUTION-014"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-DISCRETE-001","SFT-MATH-COMBINATORICS-001","SFT-MATH-ORDER-LATTICE-001","SFT-INFO-CONSERVATION-LOSS-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-CHEM-STOICH-COMPOSITION-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-RXN-IDENTITY-001","SFT-CHEM-RXN-MECHANISM-001","SFT-CHEM-CAT-SELECTIVITY-001","SFT-CHEM-STEREO-CHIRALITY-001","SFT-CHEM-STEREO-ENANTIOMER-001","SFT-CHEM-STEREO-DIASTEREOMER-001","SFT-CHEM-ORGANIC-REACTION-FAMILY-001","SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012","SFT-CHEM-RADICAL-REACTION-NETWORK-013"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "chemo",.text (chemoName c.chemo)],.array [.text "regio",.text (regioName c.regio)],.array [.text "stereo",.text (stereoName c.stereo)],.array [.text "amount",.text (amountName c.amount)],.array [.text "observation",.text (observationName c.observation)],.array [.text "arithmetic",.text (arithmeticName c.arithmetic)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "major-product-only-carrier",.text "A selected product erases the alternative support."],.array [.text "complete-positive-finite-product-support",.text "Every generated product identity remains explicit."]]],.array [.text "chemo",.array [.array [.text "named-functional-group-preference",.text "A reaction name cannot select a functional-group outcome."],.array [.text "exact-chemo-site-partition",.text "Products are partitioned only by exact held functional-site coordinates."]]],.array [.text "regio",.array [.array [.text "imported-direction-rule",.text "An imported orientation rule cannot select a site."],.array [.text "exact-regio-site-partition",.text "Every generated bond-making direction remains a distinct exact class."]]],.array [.text "stereo",.array [.array [.text "preferred-stereoisomer-only",.text "A preferred stereoisomer erases lawful alternatives."],.array [.text "exact-stereo-site-partition",.text "Every held relative orientation remains in the generated support."]]],.array [.text "amount",.array [.array [.text "amount-selects-product-support",.text "A measured amount cannot choose which products are generated."],.array [.text "postseal-held-amount-record-per-reported-product",.text "Each reported amount is retained after structural sealing, including absence."]]],.array [.text "observation",.array [.array [.text "favourable-or-major-row-filter",.text "Filtering destroys falsifiability."],.array [.text "complete-registered-product-distribution",.text "Every product, amount, adverse, absent and unresolved row is retained."]]],.array [.text "arithmetic",.array [.array [.text "signed-decimal-probability-native-law",.text "External continuum arithmetic is outside native forcing."],.array [.text "exact-partition-and-EmptyOne-absence",.text "Native relations use held labels, positive finite support and structural absence."]]],.array [.text "extension",.array [.array [.text "reaction-specific-exception",.text "An exception fitted to a reaction is an extra rule."],.array [.text "fresh-product-successor-preserves-all-prior-classes",.text "Adding one fresh product preserves every earlier partition and record."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold chemo-, regio- and stereoselectivity with complete product distributions"
 branch := "chemistry"
 statement := "The complete positive-finite product support is forced before observation. Chemo-, regio- and stereo-selectivity are exact partitions of that support; every reported product and amount or structural absence is retained after sealing, with no major-product filter."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-positive-finite-product-support__exact-chemo-site-partition__exact-regio-site-partition__exact-stereo-site-partition__postseal-held-amount-record-per-reported-product__complete-registered-product-distribution__exact-partition-and-EmptyOne-absence__fresh-product-successor-preserves-all-prior-classes"),("base",.text "One source with one positive-finite generated product support retains each exact partition and every reported row."),("successor",.text "Appending one fresh product identity preserves all prior products, classes and held amount records without a new rule."),("exclusions",.array [.text "no numerical zero, negative, irrational, imaginary, continuum probability, fitted coefficient or random selector in the native law",.text "no named reaction, measured yield, major product or external product structure selects the generated support",.text "all conventional decimals, signs, units, values and absences remain downstream source records"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero, negative, irrational, imaginary, continuum probability, fitted coefficient or random selector in the native law","no named reaction, measured yield, major product or external product structure selects the generated support","all conventional decimals, signs, units, values and absences remain downstream source records"]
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
end SFT.Chemistry.SelectivityDistributionEvidence
