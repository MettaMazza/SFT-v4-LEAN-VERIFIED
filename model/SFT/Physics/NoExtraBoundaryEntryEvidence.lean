import SFT.Foundation.AdmissionControls
import SFT.Physics.NoExtraBoundaryEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Physics.NoExtraBoundaryEntryEvidence
open SFT.Host.Canonical NoExtraBoundaryEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "predecessor",.text (predecessorName c.predecessor)],.array [.text "sector",.text (sectorName c.sector)],.array [.text "relation",.text (relationName c.relation)],.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "confinement",.text (confinementName c.confinement)],.array [.text "inventory",.text (inventoryName c.inventory)],.array [.text "measurement",.text (measurementName c.measurement)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "predecessor"),("question",.text "Are admitted predecessors retained?"),("choices",.array [.array [.text "rewrite-or-bypass-predecessors",.text "Bypassing predecessors severs the root-directed derivation."],.array [.text "retain-admitted-prime-sector-predecessors",.text "The existing prime-sector laws constrain the successor."]])],.object [("key",.text "sector"),("question",.text "Which sector boundary is used?"),("choices",.array [.array [.text "open-or-target-selected-sector",.text "An open or target-selected sector is a free choice."],.array [.text "generated-penta-hepta-boundary",.text "The admitted ladder terminates at sectors five and seven."]])],.object [("key",.text "relation"),("question",.text "Which exact relation survives?"),("choices",.array [.array [.text "free-phenotype-or-slope",.text "A free phenotype or slope is a parameter."],.array [.text "first-excluded-prime-eleven-and-explicit-outside-list-falsifiers",.text "The counted ladder stops at seven, so eleven is the first excluded prime; every confirmed fundamental kind outside the complete category-clean list is a direct boundary falsifier."]])],.object [("key",.text "carrier"),("question",.text "How is the carrier represented?"),("choices",.array [.array [.text "massive-or-speed-fitted-carrier",.text "A fitted mass or speed imports an unforced magnitude."],.array [.text "empty-mass-One-speed-carrier",.text "No generated mass record and one transition per tick force the carrier class."]])],.object [("key",.text "confinement"),("question",.text "How does confinement close?"),("choices",.array [.array [.text "unbounded-width-or-unpaired-charge",.text "Unbounded width or an unpaired charge does not close the fibre."],.array [.text "half-One-tube-and-complete-antipodes",.text "The half-One tube and every antipodal pair close exactly."]])],.object [("key",.text "inventory"),("question",.text "Which inventory is retained?"),("choices",.array [.array [.text "mixed-category-or-open-inventory",.text "Mixed counting or an open list cannot certify completeness."],.array [.text "category-clean-finite-inventory",.text "Every carrier and named kind is assigned once to one category."]])],.object [("key",.text "measurement"),("question",.text "Can observation select the law?"),("choices",.array [.array [.text "target-selected-survivor",.text "Target selection is fitting."],.array [.text "formal-seal-before-observation",.text "Formal structure seals before external comparison."]])],.object [("key",.text "extension"),("question",.text "Is an extra rule required?"),("choices",.array [.array [.text "free-extra-rule",.text "An exception is an unforced parameter."],.array [.text "no-extra-rule",.text "The admitted dependencies exhaust the declared boundary."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-PHYS-NO-EXTRA-SECTOR-PARTICLE-BOUNDARY-093"
  title := "No-extra-sector and outside-particle falsification boundary"
  branch := "physics"
  statement := "The counted prime-sector ceiling and category-clean census force the first excluded prime and an explicit two-sided outside-list falsification boundary."
  evidenceMode := .formal
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-PHYS-CATEGORY-CLEAN-PARTICLE-CENSUS-092", "SFT-PHYS-FORCE-PRIME-SECTOR-LADDER-002", "SFT-PHYS-PARTICLE-MODE-GENERATION-TERMINAL-051", "SFT-PHYS-STRONG-CP-BARYON-STABILITY-TERMINAL-063"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-NO-EXTRA-SECTOR-PARTICLE-BOUNDARY-093",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-NO-EXTRA-SECTOR-PARTICLE-BOUNDARY-093",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [NoExtraBoundaryEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity NoExtraBoundaryEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 20000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Physics.NoExtraBoundaryEntryEvidence
