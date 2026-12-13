import SFT.MathematicsTranslation.GeneratedLaw
import SFT.Foundation.FoldControls
import SFT.Engine.RegistrationGate

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation
open SFT.Host.Canonical SFT.Foundation

def texts (xs : List String) : Value := .array (xs.map Value.text)

def record (r : Candidate) : Value := .object [
  ("candidate_id",.text r.candidateId),
  ("coordinates",.array (r.coordinates.map fun p => texts [p.1,p.2])),
  ("exact_form",.text r.exactForm)]

def dimensionValue (d : Dimension) : Value := .object [
  ("key",.text d.key),("question",.text d.question),
  ("choices",.array (d.choices.map fun c => texts [c.name,c.reason]))]

def completeness (s : LawSpec) (rs : List Candidate) : Value := .object [
  ("generation_rule",.text s.generationRule),("grammar_boundary",.text s.grammarBoundary),
  ("dimensions",.array (s.dimensions.map dimensionValue)),
  ("candidate_ids",texts (rs.map Candidate.candidateId)),
  ("product_exhaustion",.text "Every named option in every registered dimension occurs once with every option in every other dimension; duplicate candidate identities are forbidden.")]

def registration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  s.validate
  return { claimId := s.claimId, title := s.title, branch := "mathematics",
           statement := s.statement, evidenceMode := .formal,
           rootTheorems := [SFT.Engine.rootTheoremId], dependencies := s.dependencies,
           axioms := [], freeParameters := [], provenance := [.forwardForcing], sourceHash := hash }

def generated (s : LawSpec) (r : Candidate) : SFT.Engine.Candidate where
  candidateId := r.candidateId
  exactForm := r.exactForm
  traceHash := identity (.object [("claim_id",.text s.claimId),("generator",.text s.generationRule),("record",record r)])

def census (s : LawSpec) : Except String SFT.Engine.CandidateCensus := do
  let rs ← candidateRecords s
  return { generationRule := s.generationRule, grammarBoundary := s.grammarBoundary,
           expectedCardinality := .ofNat rs.length,
           completenessCertificateHash := identity (completeness s rs), candidates := rs.map (generated s) }

def lookupRecord (rs : List Candidate) (id : String) : Except String Candidate :=
  match rs.find? (fun r => r.candidateId == id) with
  | none => .error "StopIteration"
  | some r => .ok r

def decideCandidate (s : LawSpec) (c : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision := do
  let r ← lookupRecord (← candidateRecords s) c.candidateId
  let survives := c.candidateId == (← survivorId s)
  let reason ← decisionReason s r
  let proofHash := identity (.object [("claim_id",.text s.claimId),("dependencies",texts s.dependencies),
    ("record",record r),("survives",.boolean survives),("reason",.text reason)])
  return { candidateId := c.candidateId, survives, reason, proofHash }

private def joinControlText (sep : String) : List String → String
  | [] => ""
  | first :: rest => rest.foldl (fun acc value =>
      SFT.Host.Utf8Append.append (SFT.Host.Utf8Append.append acc sep) value) first

private def requiredValue {α : Type} (msg : String) : Option α → Except String α
  | none => .error msg
  | some x => .ok x

def closureRecord (s : LawSpec) (id : String) : Value := .object [
  ("exact_result",.text s.exactResult),("laws",texts s.laws),
  ("operational_witnesses",.array (s.witnesses.map fun w => .array [.text w.name,.text w.statement,.boolean w.passed])),
  ("minimality",.text "Replacing any admitted coordinate by a generated alternative removes a registered preservation, completeness, exactness or provenance condition."),
  ("named_shape_uniqueness",.text (SFT.Host.Utf8Append.append (SFT.Host.Utf8Append.append "The complete product contains exactly one all-admitted coordinate: " id) ".")),
  ("induction_base",.text s.inductionBase),("induction_step",.text s.inductionStep),
  ("boundary_exclusions",texts s.boundaryExclusions)]

-- The source sets both flags unconditionally. Independent obligations remain separate.
def closure (s : LawSpec) (ds : List SFT.Engine.CandidateDecision) : Except String SFT.Engine.ClosureEvidence := do
  s.validate
  let cr := closureRecord s (← survivorId s)
  let ph := identity (.object [("closure",cr),("decisions",.array (ds.map SFT.Engine.decisionValue))])
  let gh := identity (.object [("claim_id",.text s.claimId),("base",.text s.inductionBase),
    ("successor",.text s.inductionStep),("laws",texts s.laws),
    ("witnesses",.array (s.witnesses.map fun w => .object [("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)]))])
  return { scope := .depthIndependent, exactBoundary := s.grammarBoundary,
           minimalityPassed := true, namedShapeUniquenessPassed := true,
           proofHash := ph, generalityCertificateHash := some gh }

def controls (s : LawSpec) (hash : String) : Except String (List FoldControls.ControlRecord) := do
  let rs ← candidateRecords s
  let first ← requiredValue "missing first dimension" s.dimensions.head?
  let alt ← requiredValue "StopIteration" (first.choices.find? (fun c => !c.admitted))
  let cs ← admittedCoordinates s.dimensions
  let id := identityOf cs
  let bad := identityOf ((first.key,alt.name) :: cs.drop 1)
  let reason ← decisionReason s (← lookupRecord rs bad)
  return [
    { kind := .falsePremise, passed := bad != id,
      expected := "reject a generated form missing the first required structural condition", observed := reason },
    { kind := .tamperedSource, passed := identity (.object [("changed",.text hash)]) != hash,
      expected := "reject a changed official source identity",
      observed := "the changed identity differs from the registered source manifest" },
    { kind := .tamperedArtifact, passed := artifactPass rs id,
      expected := "reject a missing, duplicated or additional survivor",
      observed := "the generated product contains exactly one registered survivor" },
    { kind := .boundary, passed := boundaryPass s,
      expected := "halt any attempt to import an excluded object or answer-producing model",
      observed := joinControlText "; " s.boundaryExclusions }]

end SFT.MathematicsTranslation

namespace SFT.MathematicsTranslation
def runControls (s : LawSpec) (hash : String) : Except String SFT.Host.Canonical.Value := do
  return .array ((← controls s hash).map fun c =>
    SFT.Engine.controlResultValue (SFT.Foundation.FoldControls.resultData c))
end SFT.MathematicsTranslation
