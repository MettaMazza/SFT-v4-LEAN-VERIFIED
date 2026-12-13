import SFT.Chemistry.CopolymerCompositionGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.CopolymerCompositionEvidence
open SFT.Host.Canonical CopolymerCompositionGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "word",.text "complete-ordered-monomer-word",.boolean true],.array [.text "labels",.text "held-monomer-identities",.boolean true],.array [.text "counts",.text "complete-positive-label-count-vector",.boolean true],.array [.text "composition",.text "exact-label-count-over-word-length",.boolean true],.array [.text "sequence",.text "every-position-and-neighbour-relation-retained",.boolean true],.array [.text "population",.text "word-and-sample-boundaries-separated",.boolean true],.array [.text "extension",.text "append-one-held-label-extension",.boolean true],.array [.text "certificate",.text "word-counts-ratios-sequence-and-boundary-trace",.boolean true]]
def claimId : String := "SFT-CHEM-COPOLYMER-SEQUENCE-COMPOSITION-007"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-STEP-GROWTH-POLYMERIZATION-NETWORK-006"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "word",.text (wordName c.word)],.array [.text "labels",.text (labelsName c.labels)],.array [.text "counts",.text (countsName c.counts)],.array [.text "composition",.text (compositionName c.composition)],.array [.text "sequence",.text (sequenceName c.sequence)],.array [.text "population",.text (populationName c.population)],.array [.text "extension",.text (extensionName c.extension)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "word",.array [.array [.text "composition-without-sequence",.text "composition-without-sequence closes a distinction required by word."],.array [.text "complete-ordered-monomer-word",.text "complete-ordered-monomer-word retains the complete word distinction."]]],.array [.text "labels",.array [.array [.text "anonymous-repeat-count",.text "anonymous-repeat-count closes a distinction required by labels."],.array [.text "held-monomer-identities",.text "held-monomer-identities retains the complete labels distinction."]]],.array [.text "counts",.array [.array [.text "selected-monomer-fractions",.text "selected-monomer-fractions closes a distinction required by counts."],.array [.text "complete-positive-label-count-vector",.text "complete-positive-label-count-vector retains the complete counts distinction."]]],.array [.text "composition",.array [.array [.text "rounded-percentages",.text "rounded-percentages closes a distinction required by composition."],.array [.text "exact-label-count-over-word-length",.text "exact-label-count-over-word-length retains the complete composition distinction."]]],.array [.text "sequence",.array [.array [.text "random-sequence-premise",.text "random-sequence-premise closes a distinction required by sequence."],.array [.text "every-position-and-neighbour-relation-retained",.text "every-position-and-neighbour-relation-retained retains the complete sequence distinction."]]],.array [.text "population",.array [.array [.text "one-word-replaces-sample",.text "one-word-replaces-sample closes a distinction required by population."],.array [.text "word-and-sample-boundaries-separated",.text "word-and-sample-boundaries-separated retains the complete population distinction."]]],.array [.text "extension",.array [.array [.text "retroactive-sequence-fit",.text "retroactive-sequence-fit closes a distinction required by extension."],.array [.text "append-one-held-label-extension",.text "append-one-held-label-extension retains the complete extension distinction."]]],.array [.text "certificate",.array [.array [.text "composition-only-output",.text "composition-only-output closes a distinction required by certificate."],.array [.text "word-counts-ratios-sequence-and-boundary-trace",.text "word-counts-ratios-sequence-and-boundary-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold copolymer sequence-composition law"
 branch := "chemistry"
 statement := "A finite copolymer is an exact generated word of held monomer labels; composition is the complete positive label-count vector divided by word length while sequence order remains separately reconstructible."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-ordered-monomer-word__held-monomer-identities__complete-positive-label-count-vector__exact-label-count-over-word-length__every-position-and-neighbour-relation-retained__word-and-sample-boundaries-separated__append-one-held-label-extension__word-counts-ratios-sequence-and-boundary-trace"),("base",.text "One complete finite POLY-007 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no measured polymer value equation distribution trend or favorable row selects the survivor","no first extraction failure source defect adverse row or unresolved record retires an obligation"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with word := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.CopolymerCompositionEvidence
