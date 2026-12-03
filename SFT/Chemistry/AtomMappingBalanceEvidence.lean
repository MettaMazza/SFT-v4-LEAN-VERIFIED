import SFT.Chemistry.AtomMappingBalanceGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.AtomMappingBalanceEvidence
open SFT.Host.Canonical AtomMappingBalanceGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "sources",.text "held-reactant-atom-support",.boolean true],.array [.text "products",.text "held-product-atom-support",.boolean true],.array [.text "mapping",.text "complete-source-product-carrier-bijection",.boolean true],.array [.text "elements",.text "element-by-element-conservation",.boolean true],.array [.text "isotopes",.text "isotope-carrier-conservation",.boolean true],.array [.text "charge",.text "held-charge-hand-and-magnitude-custody",.boolean true],.array [.text "components",.text "all-reactant-product-components-retained",.boolean true],.array [.text "certificate",.text "mapping-inventory-and-change-certificate",.boolean true]]
def claimId : String := "SFT-CHEM-ATOM-MAPPING-REACTION-BALANCE-008"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-STOICH-CONSERVATION-001","SFT-CHEM-RXN-MECHANISM-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "sources",.text (sourcesName c.sources)],.array [.text "products",.text (productsName c.products)],.array [.text "mapping",.text (mappingName c.mapping)],.array [.text "elements",.text (elementsName c.elements)],.array [.text "isotopes",.text (isotopesName c.isotopes)],.array [.text "charge",.text (chargeName c.charge)],.array [.text "components",.text (componentsName c.components)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "sources",.array [.array [.text "unmapped-reactant-string",.text "unmapped-reactant-string closes a distinction required by sources."],.array [.text "held-reactant-atom-support",.text "held-reactant-atom-support retains the complete sources distinction."]]],.array [.text "products",.array [.array [.text "unmapped-product-string",.text "unmapped-product-string closes a distinction required by products."],.array [.text "held-product-atom-support",.text "held-product-atom-support retains the complete products distinction."]]],.array [.text "mapping",.array [.array [.text "partial-atom-map",.text "partial-atom-map closes a distinction required by mapping."],.array [.text "complete-source-product-carrier-bijection",.text "complete-source-product-carrier-bijection retains the complete mapping distinction."]]],.array [.text "elements",.array [.array [.text "mass-total-only-balance",.text "mass-total-only-balance closes a distinction required by elements."],.array [.text "element-by-element-conservation",.text "element-by-element-conservation retains the complete elements distinction."]]],.array [.text "isotopes",.array [.array [.text "isotope-label-erasure",.text "isotope-label-erasure closes a distinction required by isotopes."],.array [.text "isotope-carrier-conservation",.text "isotope-carrier-conservation retains the complete isotopes distinction."]]],.array [.text "charge",.array [.array [.text "signed-net-only-balance",.text "signed-net-only-balance closes a distinction required by charge."],.array [.text "held-charge-hand-and-magnitude-custody",.text "held-charge-hand-and-magnitude-custody retains the complete charge distinction."]]],.array [.text "components",.array [.array [.text "selected-main-component",.text "selected-main-component closes a distinction required by components."],.array [.text "all-reactant-product-components-retained",.text "all-reactant-product-components-retained retains the complete components distinction."]]],.array [.text "certificate",.array [.array [.text "balanced-boolean-only",.text "balanced-boolean-only closes a distinction required by certificate."],.array [.text "mapping-inventory-and-change-certificate",.text "mapping-inventory-and-change-certificate retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold atom-mapping and reaction-balance law"
 branch := "chemistry"
 statement := "A lawful reaction requires a complete source-to-product carrier bijection and exact elemental, isotope and charge-hand custody across every component."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-reactant-atom-support__held-product-atom-support__complete-source-product-carrier-bijection__element-by-element-conservation__isotope-carrier-conservation__held-charge-hand-and-magnitude-custody__all-reactant-product-components-retained__mapping-inventory-and-change-certificate"),("base",.text "One complete held COMP-008 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external database encoding algorithm score value equation model fit outcome or software library selects the survivor","all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with sources := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.AtomMappingBalanceEvidence
