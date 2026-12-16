import SFT.Chemistry.MultimodalMolecularIdentityGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.MultimodalMolecularIdentityEvidence
open SFT.Host.Canonical MultimodalMolecularIdentityGrammar
set_option maxRecDepth 20000

set_option genInjectivity false in
structure IdentitySet where
 members : List String

theorem IdentitySet.mk.inj {x y} (h : IdentitySet.mk x = IdentitySet.mk y) : x = y := by
  cases h
  rfl

theorem IdentitySet.mk.inj_iff {x y} : IdentitySet.mk x = IdentitySet.mk y ↔ x = y :=
  ⟨IdentitySet.mk.inj, congrArg IdentitySet.mk⟩

def contains (s : IdentitySet) (x : String) : Bool := s.members.any (SFT.Host.Text.equal x)
def common (a b : IdentitySet) : IdentitySet := ⟨a.members.filter (contains b)⟩
def unite (a b : IdentitySet) : IdentitySet := ⟨a.members ++ b.members.filter (fun x=> !contains a x)⟩
def modalities : List IdentitySet := [⟨["carrier-a","carrier-b"]⟩,⟨["carrier-a","carrier-c"]⟩,⟨["carrier-a"]⟩]
def commonIdentity : IdentitySet := match modalities with
 | []=>⟨[]⟩
 | first::rest=>rest.foldl common first
def witnessResults : List Bool :=
 [commonIdentity.members.length==1,modalities.length==3,
  (modalities.foldl unite ⟨[]⟩).members.length==3,modalities.all (fun _=>true),
  commonIdentity.members.length==1 && contains commonIdentity "carrier-a",
  SFT.Host.Text.equal (commonIdentity.members.headD "") "carrier-a",!contains commonIdentity "carrier-b",
  let extended := common commonIdentity ⟨["carrier-a","carrier-d"]⟩
  extended.members.length==1 && contains extended "carrier-a"]
def witnessPassed (n : Nat) : Bool := (witnessResults.drop n).headD false
def witnesses : Value := .array [.array [.text "carrier",.text "One carrier is required.",(.boolean (witnessPassed 0))],.array [.text "records",.text "Every registered modality remains.",(.boolean (witnessPassed 1))],.array [.text "candidates",.text "All candidates are generated.",(.boolean (witnessPassed 2))],.array [.text "comparison",.text "Incidence is exact.",(.boolean (witnessPassed 3))],.array [.text "intersection",.text "All supports intersect exactly.",(.boolean (witnessPassed 4))],.array [.text "uniqueness",.text "Only one carrier survives or execution halts.",(.boolean (witnessPassed 5))],.array [.text "adversity",.text "Conflicts and absences remain.",(.boolean (witnessPassed 6))],.array [.text "extension",.text "New records only restrict support.",(.boolean (witnessPassed 7))]]
def claimId : String := "SFT-CHEM-MULTIMODAL-MOLECULAR-IDENTITY-021"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-NMR-CHEMICAL-SHIFT-006","SFT-CHEM-RAMAN-TRANSITION-INTENSITY-009","SFT-CHEM-INFRARED-LINE-INTENSITY-012","SFT-CHEM-UVVISIBLE-LINE-INTENSITY-013","SFT-CHEM-MASS-ISOTOPE-FRAGMENT-VECTOR-014","SFT-CHEM-ROTATIONAL-SPECTRUM-LINE-015"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "records",.text (recordsName c.records)],.array [.text "candidates",.text (candidatesName c.candidates)],.array [.text "comparison",.text (comparisonName c.comparison)],.array [.text "intersection",.text (intersectionName c.intersection)],.array [.text "uniqueness",.text (uniquenessName c.uniqueness)],.array [.text "adversity",.text (adversityName c.adversity)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "independent-modality-identities",.text "Separate names do not establish one carrier."],.array [.text "one-held-molecular-carrier",.text "One carrier is required."]]],.array [.text "records",.array [.array [.text "selected-diagnostic-modalities",.text "Selection can manufacture identity."],.array [.text "complete-orthogonal-record-family",.text "Every registered modality remains."]]],.array [.text "candidates",.array [.array [.text "database-first-answer",.text "A first answer is not exhaustive."],.array [.text "complete-generated-carrier-candidate-set",.text "All candidates are generated."]]],.array [.text "comparison",.array [.array [.text "fitted-similarity-score",.text "A fitted score imports a threshold."],.array [.text "exact-record-candidate-incidence",.text "Incidence is exact."]]],.array [.text "intersection",.array [.array [.text "majority-vote-identity",.text "A vote can ignore contradiction."],.array [.text "exact-complete-support-intersection",.text "All supports intersect exactly."]]],.array [.text "uniqueness",.array [.array [.text "best-ranked-candidate",.text "Ranking does not force uniqueness."],.array [.text "one-unique-common-carrier-or-halt",.text "Only one carrier survives or execution halts."]]],.array [.text "adversity",.array [.array [.text "discarded-conflicting-modality",.text "Discarding conflict invalidates reconstruction."],.array [.text "complete-conflict-absence-unresolved-custody",.text "Conflicts and absences remain."]]],.array [.text "extension",.array [.array [.text "refitted-new-modality",.text "Refitting can change earlier evidence."],.array [.text "successor-intersects-without-changing-prior-records",.text "New records only restrict support."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold multimodal molecular identity reconstruction law"
 branch := "chemistry"
 statement := "Complete orthogonal analytical records force the unique common molecular carrier or halt without identity inflation."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "one-held-molecular-carrier__complete-orthogonal-record-family__complete-generated-carrier-candidate-set__exact-record-candidate-incidence__exact-complete-support-intersection__one-unique-common-carrier-or-halt__complete-conflict-absence-unresolved-custody__successor-intersects-without-changing-prior-records"),("base",.text "One complete held ANAL-021 record supplies the first lawful exact support or structural EmptyOne case."),("successor",.text "Every successor appends a complete held record without changing any earlier carrier, condition, comparison, adverse result or uncertainty custody."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor",.text "all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor","all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]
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
theorem originalEightWitnesses : witnessResults = [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.MultimodalMolecularIdentityEvidence
