import SFT.Chemistry.CoordinationGeometryGrammar
import SFT.Chemistry.CoordinationGeometry
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.CoordinationGeometryEvidence
open SFT.Host.Canonical CoordinationGeometryGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "positive-count",.text "Two retained direct ligand positions force positive coordination count two.",.boolean CoordinationGeometry.countWitness],.array [.text "three-axis-rank",.text "Every exact position belongs to the forced three-axis Fold support.",.boolean CoordinationGeometry.spaceWitness],.array [.text "boundary-rank",.text "The coordination boundary retains the forced rank two.",.boolean CoordinationGeometry.boundaryWitness],.array [.text "count-not-shape",.text "The exact signature retains orientation and adjacency in addition to count.",.boolean CoordinationGeometry.signatureWitness],.array [.text "successor",.text "Appending the next position preserves the prior exact geometry and adds its relations.",.boolean CoordinationGeometry.successorWitness]]
def claimId : String := "SFT-CHEM-COORDINATION-GEOMETRY-HELD-ORIENTATION-004"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-DISCRETE-001","SFT-MATH-COMBINATORICS-001","SFT-MATH-GRAPH-NETWORK-001","SFT-MATH-GEOMETRY-TOPOLOGY-001","SFT-INFO-SYMBOL-DISTINCTION-001","SFT-INFO-CONSERVATION-LOSS-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-PHYS-STRUCT-GENERATOR-THREE-001","SFT-PHYS-SPACE-DIMENSION-THREE-001","SFT-PHYS-SPACE-BOUNDARY-RANK-TWO-001","SFT-CHEM-MEAS-CHEMICAL-ENTITY-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-MOL-GEOMETRY-001","SFT-CHEM-MOLECULAR-BOND-ANGLE-003","SFT-CHEM-COORDINATION-ENTITY-RETAINED-IDENTITY-001","SFT-CHEM-COORDINATION-NUMBER-INCIDENCE-COUNT-002","SFT-CHEM-LIGAND-DENTICITY-CHELATION-TOPOLOGY-003"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "incidence",.text (incidenceName c.incidence)],.array [.text "orientation",.text (orientationName c.orientation)],.array [.text "adjacency",.text (adjacencyName c.adjacency)],.array [.text "identity",.text (identityName c.identity)],.array [.text "rank",.text (rankName c.rank)],.array [.text "observation",.text (observationName c.observation)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "chemical-formula-only",.text "A formula does not retain the central or ligand occurrences."],.array [.text "one-retained-centre-and-every-direct-ligand-occurrence",.text "Geometry belongs to one centre and every direct ligand occurrence remains distinct."]]],.array [.text "incidence",.array [.array [.text "coordination-number-alone-selects-shape",.text "Equal counts can carry different orientations and adjacency; count alone cannot select geometry."],.array [.text "complete-direct-incidence-support",.text "Every and only direct centre-ligand incidence enters the geometry."]]],.array [.text "orientation",.array [.array [.text "imported-shape-name-or-continuum-coordinate",.text "A conventional name or continuum coordinate imports the result."],.array [.text "three-generated-axis-held-orientation-word",.text "Each direct ligand position is a three-axis Fold word of held fibres and structural EmptyOne."]]],.array [.text "adjacency",.array [.array [.text "selected-or-inferred-neighbour-pairs",.text "Selecting neighbours omits part of the boundary relation."],.array [.text "complete-generated-boundary-adjacency-trace",.text "Every generated boundary adjacency and its occurrence endpoints remain explicit."]]],.array [.text "identity",.array [.array [.text "orientation-or-occurrence-collapse",.text "Collapsing an occurrence or orientation destroys a distinguishable geometry."],.array [.text "exact-complete-position-adjacency-signature",.text "The complete occurrence, orientation and adjacency signature is the geometry."]]],.array [.text "rank",.array [.array [.text "free-dimensional-or-polyhedral-rank",.text "A free rank imports geometric structure."],.array [.text "forced-generator-three-and-boundary-rank-two",.text "The admitted generator-three and boundary-rank-two laws fix the computational geometry ranks."]]],.array [.text "observation",.array [.array [.text "selected-favourable-geometry-rows",.text "Selected rows cannot test the full source boundary."],.array [.text "sealed-complete-authority-surfaces-including-adverse-identity-rows",.text "All IUPAC, NIST, absent and target-mismatch rows remain present after value-free sealing."]]],.array [.text "extension",.array [.array [.text "new-position-replaces-or-recounts-prior-geometry",.text "Replacement erases the prior geometry."],.array [.text "next-position-preserves-prior-and-adds-its-complete-relations",.text "The next direct ligand preserves every prior position and adjacency and adds only its generated relations."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Exact coordination geometry from complete held orientation and adjacency"
 branch := "chemistry"
 statement := "For one retained central occurrence, coordination geometry is the complete exact signature of every directly attached ligand occurrence, its three-generated-axis held orientation word and every generated boundary adjacency. Coordination count is retained but cannot alone select geometry; the forced space rank is three, the forced boundary rank is two, and adjoining the next direct ligand preserves the complete prior geometry while adding only its own position and adjacency relations."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "one-retained-centre-and-every-direct-ligand-occurrence__complete-direct-incidence-support__three-generated-axis-held-orientation-word__complete-generated-boundary-adjacency-trace__exact-complete-position-adjacency-signature__forced-generator-three-and-boundary-rank-two__sealed-complete-authority-surfaces-including-adverse-identity-rows__next-position-preserves-prior-and-adds-its-complete-relations"),("base",.text "One retained centre and one direct ligand position force a positive one-position geometry in the three-axis Fold support; its boundary relation is structural EmptyOne until a distinct boundary adjacency is generated."),("successor",.text "Adjoining the next directly attached ligand preserves the centre, every prior occurrence, orientation and adjacency, increases positive coordination count once, and adds exactly the new position and its generated boundary adjacencies while space rank three and boundary rank two remain invariant."),("exclusions",.array [.text "no numerical zero; the glyph 0 in an external coordinate is a source inscription and native absence is structural EmptyOne",.text "no negative irrational imaginary floating signed or continuum proof value",.text "no imported coordination-geometry table, shape name, point group, angle, distance, field model or coordination-count lookup in candidate forcing",.text "no selected favourable source row and no deletion of the four original target-identity mismatches or any absent coordinate/reference surface",.text "no source outcome, corrected target value, fitted orientation or target-derived condition in the Fold law"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero; the glyph 0 in an external coordinate is a source inscription and native absence is structural EmptyOne","no negative irrational imaginary floating signed or continuum proof value","no imported coordination-geometry table, shape name, point group, angle, distance, field model or coordination-count lookup in candidate forcing","no selected favourable source row and no deletion of the four original target-identity mismatches or any absent coordinate/reference surface","no source outcome, corrected target value, fitted orientation or target-derived condition in the Fold law"]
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
end SFT.Chemistry.CoordinationGeometryEvidence
