import SFT.Foundation.AdmissionControls
import SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryEvidence
open SFT.Host.Canonical CrossSourceReproducibilityValidationVectorEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "authority",.text (authorityName c.authority)],.array [.text "relation",.text (relationName c.relation)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "results",.text (resultsName c.results)],.array [.text "closure",.text (closureName c.closure)],.array [.text "formal",.text (formalName c.formal)],.array [.text "controls",.text (controlsName c.controls)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "authority"),("question",.text "What is validated?"),("choices",.array [.array [.text "selected-headline",.text "A headline omits the evidence surface."],.array [.text "complete-receipt-bound-membership",.text "Every registered member retains its receipt and evidence files."]])],.object [("key",.text "relation"),("question",.text "What relation survives?"),("choices",.array [.array [.text "aggregate-score-or-fit",.text "A score or fit can hide distinct failures."],.array [.text "complete-valid-010-typed-evidence-vector",.text "The complete typed vector is retained member by member."]])],.object [("key",.text "custody"),("question",.text "When is evidence opened?"),("choices",.array [.array [.text "outcomes-in-forcing",.text "Outcome access may select the law."],.array [.text "sealed-law-then-capability-closed-release",.text "The law emits only a membership-completeness prediction before target release."]])],.object [("key",.text "results"),("question",.text "Which rows survive?"),("choices",.array [.array [.text "favourable-only",.text "Selective evidence invalidates the vector."],.array [.text "favourable-adverse-absent-unavailable-unresolved",.text "All status classes remain source-custodied."]])],.object [("key",.text "closure"),("question",.text "How is claim scope retained?"),("choices",.array [.array [.text "single-universal-scope",.text "That overwrites finite boundaries."],.array [.text "each-declared-closure-scope-held",.text "Finite-complete and depth-independent claims retain their actual types."]])],.object [("key",.text "formal"),("question",.text "How are unmeasured formal rows treated?"),("choices",.array [.array [.text "invented-empirical-success",.text "That fabricates data."],.array [.text "explicit-formal-standing-boundary",.text "Formal-only rows remain unmeasured or operational as registered."]])],.object [("key",.text "controls"),("question",.text "What falsifies completeness?"),("choices",.array [.array [.text "omission-tolerated",.text "A missing row cannot close a vector."],.array [.text "omission-tamper-and-boundary-halt",.text "Any missing or changed identity, row, seal or control halts."]])],.object [("key",.text "extension"),("question",.text "Can this permanently close Chemistry?"),("choices",.array [.array [.text "permanent-lock",.text "A dated vector cannot bar discovery."],.array [.text "dated-complete-extension-open",.text "Later lawful claims require a successor vector."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-CHEM-VALIDATION-CROSS-SOURCE-REPRODUCIBILITY-VECTOR-010"
  title := "Cross-source Chemistry reproducibility vector"
  branch := "chemistry"
  statement := "The complete frozen independently sourced and cross-source chemical correspondence vector retains every one of its 129 named Chemistry claim memberships, current receipts, controls, target-custody records, sources, measurements, adverse rows and explicit formal-only boundaries without aggregate scoring or omission."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-CHEM-ACTIVITY-AMOUNT-TIME-003", "SFT-CHEM-ADDITION-REACTION-FAMILY-009", "SFT-CHEM-ANALYTICAL-ACCURACY-TRUENESS-001", "SFT-CHEM-ANALYTICAL-DETECTION-QUANTIFICATION-004", "SFT-CHEM-ANALYTICAL-PERFORMANCE-BUDGET-022", "SFT-CHEM-ANALYTICAL-PRECISION-REPEATABILITY-002", "SFT-CHEM-ANALYTICAL-SELECTIVITY-INTERFERENCE-005", "SFT-CHEM-ANALYTICAL-SENSITIVITY-003", "SFT-CHEM-ANTIAROMATIC-NONAROMATIC-DISTINCTION-004", "SFT-CHEM-AROMATIC-RECURRENCE-STABILITY-003", "SFT-CHEM-ATOM-MAPPING-REACTION-BALANCE-008", "SFT-CHEM-BOND-DISSOCIATION-ENERGY-002", "SFT-CHEM-CANONICAL-MOLECULAR-GRAPH-ENCODING-001", "SFT-CHEM-CELL-POTENTIAL-COMPOSITION-003", "SFT-CHEM-CHAIN-GROWTH-POLYMERIZATION-NETWORK-005", "SFT-CHEM-CHEMICAL-SUBSTRUCTURE-RELATION-003", "SFT-CHEM-CHROMATOGRAPHIC-RETENTION-RESOLUTION-018", "SFT-CHEM-CLASSICAL-QUANTUM-ALGORITHM-CORRESPONDENCE-014", "SFT-CHEM-COLLIGATIVE-COMPOSITION-RESPONSE-014", "SFT-CHEM-COMPLEX-SPIN-STATE-ORDER-007", "SFT-CHEM-CONCENTRATION-DEPENDENT-POTENTIAL-004", "SFT-CHEM-CONFORMER-ENUMERATION-006", "SFT-CHEM-CONFORMER-GENERATION-EQUIVALENCE-005", "SFT-CHEM-CONFORMER-POPULATION-ORDERING-006", "SFT-CHEM-CONJUGATED-SUPPORT-001", "SFT-CHEM-CONSTITUTIONAL-ISOMER-ENUMERATION-004", "SFT-CHEM-COORDINATION-ENTITY-RETAINED-IDENTITY-001", "SFT-CHEM-COORDINATION-GEOMETRY-HELD-ORIENTATION-004", "SFT-CHEM-COORDINATION-ISOMERISM-EQUIVALENCE-005", "SFT-CHEM-COORDINATION-NUMBER-INCIDENCE-COUNT-002", "SFT-CHEM-COPOLYMER-SEQUENCE-COMPOSITION-007", "SFT-CHEM-CORROSION-REACTION-NETWORK-012", "SFT-CHEM-COUPLED-MASS-HEAT-CHARGE-TRANSPORT-019", "SFT-CHEM-CROSS-PROPERTY-MOLECULAR-VECTOR-014", "SFT-CHEM-CROSSLINK-GELATION-BOUNDARY-009", "SFT-CHEM-DATABASE-IDENTITY-PROVENANCE-011", "SFT-CHEM-DEFECT-NONSTOICHIOMETRY-016", "SFT-CHEM-DEGREE-OF-POLYMERIZATION-001", "SFT-CHEM-DOUBLE-LAYER-INTERFACIAL-CHARGE-011", "SFT-CHEM-ELECTROANALYTICAL-RESPONSE-020", "SFT-CHEM-ELECTROCHEMICAL-STORAGE-HANDOFF-013", "SFT-CHEM-ELECTROCHEMICAL-WORK-REACTION-DIRECTION-005", "SFT-CHEM-ELECTRODE-POTENTIAL-CHEMICAL-RELATION-002", "SFT-CHEM-ELECTRODE-REACTION-RATE-009", "SFT-CHEM-ELECTROLYSIS-PRODUCT-AMOUNT-006", "SFT-CHEM-ELECTRON-NEUTRON-DIFFRACTION-017", "SFT-CHEM-ELECTROPHILIC-SUBSTITUTION-FAMILY-008", "SFT-CHEM-ELECTROPHORETIC-MOBILITY-SEPARATION-019", "SFT-CHEM-ELEMENTARY-TRANSITION-RATE-001", "SFT-CHEM-ELIMINATION-REACTION-FAMILY-010", "SFT-CHEM-EQUILIBRIUM-BOND-LENGTH-001", "SFT-CHEM-EQUILIBRIUM-ISOTOPE-FRACTIONATION-007", "SFT-CHEM-EXACT-MOLECULAR-SIMILARITY-DISTINCTION-010", "SFT-CHEM-FINITE-MICROSTATE-SUPPORT-001", "SFT-CHEM-FISSION-PRODUCT-CHEMICAL-DISTRIBUTION-011", "SFT-CHEM-FLUORESCENCE-YIELD-LIFETIME-010", "SFT-CHEM-FREE-ENERGY-EQUIVALENT-DIRECTION-007", "SFT-CHEM-HALF-REACTION-IDENTITY-ORIENTATION-001", "SFT-CHEM-INFRARED-LINE-INTENSITY-012", "SFT-CHEM-INORGANIC-ACID-BASE-REDOX-NETWORK-017", "SFT-CHEM-INORGANIC-COLOUR-ELECTRONIC-TRANSITION-008", "SFT-CHEM-INORGANIC-MAGNETIC-STATE-009", "SFT-CHEM-INSERTION-ELIMINATION-PATHWAY-013", "SFT-CHEM-INTERMOLECULAR-BINDING-011", "SFT-CHEM-IONIC-CONDUCTIVITY-RELATION-007", "SFT-CHEM-IONIC-MOBILITY-TRANSFERENCE-008", "SFT-CHEM-ISOTOPE-EXCHANGE-006", "SFT-CHEM-JOINT-CORRELATION-DISSOCIATION-007", "SFT-CHEM-KINETIC-ISOTOPE-FRACTIONATION-008", "SFT-CHEM-LIGAND-DENTICITY-CHELATION-TOPOLOGY-003", "SFT-CHEM-LIGAND-STATE-SPLITTING-006", "SFT-CHEM-MASS-ISOTOPE-FRAGMENT-VECTOR-014", "SFT-CHEM-MASS-WEIGHTED-MOLECULAR-SIZE-003", "SFT-CHEM-MECHANISM-SEARCH-PROOF-TRACE-009", "SFT-CHEM-METAL-CLUSTER-BONDING-014", "SFT-CHEM-MOLECULAR-BOND-ANGLE-003", "SFT-CHEM-MOLECULAR-DIFFUSION-RELATION-016", "SFT-CHEM-MOLECULAR-DIPOLE-MAGNITUDE-005", "SFT-CHEM-MOLECULAR-ELECTRON-AFFINITY-008", "SFT-CHEM-MOLECULAR-FORMATION-ENERGY-013", "SFT-CHEM-MOLECULAR-GRAPH-ISOMORPHISM-002", "SFT-CHEM-MOLECULAR-IONIZATION-ENERGY-007", "SFT-CHEM-MOLECULAR-MAGNETIC-RESPONSE-012", "SFT-CHEM-MULTICENTRE-DELOCALIZED-SUPPORT-008", "SFT-CHEM-MULTIMODAL-MOLECULAR-IDENTITY-021", "SFT-CHEM-NMR-CHEMICAL-SHIFT-006", "SFT-CHEM-NMR-RELAXATION-EXCHANGE-008", "SFT-CHEM-NMR-SPIN-COUPLING-007", "SFT-CHEM-NUCLEAR-CHEMICAL-CARRIER-001", "SFT-CHEM-NUCLEOPHILIC-SUBSTITUTION-FAMILY-007", "SFT-CHEM-NUMBER-AVERAGE-MOLECULAR-SIZE-002", "SFT-CHEM-OVERPOTENTIAL-POLARIZATION-010", "SFT-CHEM-OXIDATIVE-ADDITION-REDUCTIVE-ELIMINATION-012", "SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012", "SFT-CHEM-PHASE-RULE-STRUCTURAL-011", "SFT-CHEM-PHOSPHORESCENCE-INTERSYSTEM-011", "SFT-CHEM-POLYMER-ARCHITECTURE-008", "SFT-CHEM-POLYMER-CONFORMATION-SIZE-010", "SFT-CHEM-POLYMER-DEGRADATION-NETWORK-012", "SFT-CHEM-POLYMER-DISPERSITY-004", "SFT-CHEM-POLYMER-MATERIALS-HANDOFF-013", "SFT-CHEM-POLYMER-PHASE-TRANSITION-011", "SFT-CHEM-PREDICTION-UNCERTAINTY-APPLICABILITY-013", "SFT-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015", "SFT-CHEM-RADIATION-CHEMISTRY-REACTION-NETWORK-012", "SFT-CHEM-RADICAL-REACTION-NETWORK-013", "SFT-CHEM-RADIOACTIVE-BRANCHING-CHEMICAL-YIELD-004", "SFT-CHEM-RADIOACTIVE-CHEMICAL-TRANSFORMATION-002", "SFT-CHEM-RADIOCHEMICAL-EQUILIBRIUM-005", "SFT-CHEM-RADIOCHEMICAL-SEPARATION-DECONTAMINATION-010", "SFT-CHEM-RADIOTRACER-CUSTODY-INFERENCE-009", "SFT-CHEM-RAMAN-TRANSITION-INTENSITY-009", "SFT-CHEM-REACTION-GRAPH-GENERATION-007", "SFT-CHEM-REARRANGEMENT-REACTION-FAMILY-011", "SFT-CHEM-RESONANCE-EQUIVALENT-REPRESENTATION-002", "SFT-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016", "SFT-CHEM-ROTATIONAL-SPECTRUM-LINE-015", "SFT-CHEM-SELECTIVITY-COMPLETE-DISTRIBUTION-014", "SFT-CHEM-SEQUENTIAL-MECHANISM-COMPOSITION-007", "SFT-CHEM-SOLID-STATE-LOCAL-COORDINATION-015", "SFT-CHEM-SOLVATION-DISSOLUTION-FREE-ORDER-015", "SFT-CHEM-STEP-GROWTH-POLYMERIZATION-NETWORK-006", "SFT-CHEM-STEREOISOMER-ENUMERATION-005", "SFT-CHEM-SYMBOLIC-PROPERTY-EVALUATION-012", "SFT-CHEM-TEMPERATURE-CORRESPONDENCE-002", "SFT-CHEM-THERMAL-CONDUCTIVITY-RELATION-018", "SFT-CHEM-UVVISIBLE-LINE-INTENSITY-013", "SFT-CHEM-VISCOUS-TRANSPORT-RELATION-017", "SFT-CHEM-XRAY-DIFFRACTION-STRUCTURE-016", "SFT-CHEM-VALIDATION-POLYMER-VECTOR-009"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-CROSS-SOURCE-REPRODUCIBILITY-VECTOR-010",.text generationRule,candidateRecord c])

def censusData : SFT.Engine.CandidateCensus where
  generationRule := generationRule
  grammarBoundary := grammarBoundary
  expectedCardinality := .ofNat candidates.length
  completenessCertificateHash := SFT.Foundation.AdmissionControls.admissionIdentity completenessRecord
  candidates := candidates.map generatedCandidateData

def census : Value := SFT.Engine.censusValue censusData

def decisionData (c : Candidate) : SFT.Engine.CandidateDecision where
  candidateId := candidateId c
  survives := survives c
  reason := decisionReason c
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-CROSS-SOURCE-REPRODUCIBILITY-VECTOR-010",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

def decision (c : Candidate) : Value := SFT.Engine.decisionValue (decisionData c)

def decideCandidate (candidate : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision :=
  match candidates.find? (fun c => SFT.Host.Text.equal (candidateId c) candidate.candidateId) with
  | some c => .ok (decisionData c)
  | none => .error "StopIteration"

def closureData (decisions : List SFT.Engine.CandidateDecision) : SFT.Engine.ClosureEvidence where
  scope := .depthIndependent
  exactBoundary := grammarBoundary
  minimalityPassed := true
  namedShapeUniquenessPassed := true
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [CrossSourceReproducibilityValidationVectorEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity CrossSourceReproducibilityValidationVectorEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryEvidence
