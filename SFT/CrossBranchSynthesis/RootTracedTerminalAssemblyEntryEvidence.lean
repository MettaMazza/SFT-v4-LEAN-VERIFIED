import SFT.Foundation.AdmissionControls
import SFT.CrossBranchSynthesis.RootTracedTerminalAssemblyEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.CrossBranchSynthesis.RootTracedTerminalAssemblyEntryEvidence
open SFT.Host.Canonical RootTracedTerminalAssemblyEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "authority",.text (authorityName c.authority)],.array [.text "relation",.text (relationName c.relation)],.array [.text "types",.text (typesName c.types)],.array [.text "enumeration",.text (enumerationName c.enumeration)],.array [.text "trace",.text (traceName c.trace)],.array [.text "evidence",.text (evidenceName c.evidence)],.array [.text "closure",.text (closureName c.closure)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "authority"),("question",.text "What supplies the relation?"),("choices",.array [.array [.text "synthesis-invented-law",.text "Synthesis owns no primitive law."],.array [.text "named-admitted-branch-receipts",.text "Every primitive relation is already admitted by its categorical owner."]])],.object [("key",.text "relation"),("question",.text "What relation is asserted?"),("choices",.array [.array [.text "verbal-analogy",.text "Analogy does not establish exact identity."],.array [.text "single-root-complete-typed-dependency-assembly",.text "The frozen dependency graph has one root and no failures; each Synthesis identity depends only on already root-traced receipts and declares the same root theorem."]])],.object [("key",.text "types"),("question",.text "Are domain types retained?"),("choices",.array [.array [.text "collapsed-domain-substances",.text "A common relation does not make substances identical."],.array [.text "typed-carriers-preserved",.text "Each branch carrier and scope remains named."]])],.object [("key",.text "enumeration"),("question",.text "How are alternatives closed?"),("choices",.array [.array [.text "selected-example",.text "One example cannot prove uniqueness."],.array [.text "complete-declared-product",.text "Every form in the frozen grammar is generated once."]])],.object [("key",.text "trace"),("question",.text "What provenance is retained?"),("choices",.array [.array [.text "headline-without-dependencies",.text "A detached headline cannot return to the theorem."],.array [.text "receipt-and-root-trace",.text "Every component has a named receipt and dependency path."]])],.object [("key",.text "evidence"),("question",.text "How are outcomes retained?"),("choices",.array [.array [.text "favourable-only",.text "Selective evidence is not empirical."],.array [.text "favourable-adverse-absent-unresolved",.text "All result classes and scope boundaries remain visible."]])],.object [("key",.text "closure"),("question",.text "What is the closure boundary?"),("choices",.array [.array [.text "permanent-totality",.text "A dated census cannot prohibit discovery."],.array [.text "dated-complete-extension-open",.text "The frozen surface is complete and lawful additions remain possible."]])],.object [("key",.text "extension"),("question",.text "May Synthesis repair a missing branch law?"),("choices",.array [.array [.text "cross-branch-rescue",.text "That would evade categorical derivation."],.array [.text "return-to-owning-branch",.text "Any missing primitive halts and returns to its owner."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-SYNTH-ROOT-TRACED-TERMINAL-ASSEMBLY-001"
  title := "Terminal root-traced Cross-Branch Synthesis assembly"
  branch := "cross_branch_synthesis"
  statement := "Every frozen pre-Synthesis claim and every mandatory synthesis identity has a named receipt path to the sole theorem root, with exact ownership, controls, evidence boundaries and lawful extension preserved."
  evidenceMode := .formal
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-SYNTH-ONE-OWNER-NO-OMISSION-LEDGER-001", "SFT-SYNTH-PRIME-VACUUM-ORBIT-IDENTITY-001", "SFT-SYNTH-COMMON-LOCK-IDENTITY-001", "SFT-SYNTH-COMMON-DESCENT-IDENTITY-001", "SFT-SYNTH-WAVE-MODE-RECURRENCE-IDENTITY-001", "SFT-SYNTH-FOLD-SECOND-HARMONIC-IDENTITY-001", "SFT-SYNTH-VACUUM-PERIOD-DIVISOR-PREDICTION-001", "SFT-SYNTH-POSITIVE-OBSERVABLE-ABSENCE-BOUNDARY-001", "SFT-SYNTH-TESLA-CORRESPONDENCE-ASSEMBLY-001", "SFT-SYNTH-UNIFIED-CONSTANTS-ASSEMBLY-001", "SFT-SYNTH-PREDICTION-FALSIFICATION-LEDGER-001"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-SYNTH-ROOT-TRACED-TERMINAL-ASSEMBLY-001",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-SYNTH-ROOT-TRACED-TERMINAL-ASSEMBLY-001",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [RootTracedTerminalAssemblyEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity RootTracedTerminalAssemblyEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.CrossBranchSynthesis.RootTracedTerminalAssemblyEntryEvidence
