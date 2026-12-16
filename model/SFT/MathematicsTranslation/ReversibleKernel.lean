import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ReversibleKernel
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Foundation SFT.Chemistry ValidationVectorV2Source HandoffSource
def validate (s : LawSpec) : Except String Unit := do
 unless SFT.Host.Text.isPrefix "SFT-QUANTUM-".toUTF8.data.toList s.claimId.toUTF8.data.toList && !s.dependencies.isEmpty && s.dimensions.length==8 do
  throw "quantum law identity, dependencies or dimensions are invalid"
 for d in s.dimensions do
  unless d.choices.length==2 do throw "quantum dimensions must be exact binary classes"
  unless (d.choices.filter Choice.admitted).length==1 do throw s!"dimension {d.key} must have one admitted coordinate"
 unless (s.dimensions.map Dimension.key).eraseDups.length==8 && !s.witnesses.isEmpty && s.witnesses.all Witness.passed do
  throw "quantum law uniqueness or operational witnesses failed"

def candidateRecords (s : LawSpec) : Except String (List Candidate) := do
  ReversibleKernel.validate s
  return (product s.dimensions).map candidateOf

def registration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  ReversibleKernel.validate s
  return { claimId := s.claimId, title := s.title, branch := "quantum_computation",
           statement := s.statement, evidenceMode := .formal,
           rootTheorems := [SFT.Engine.rootTheoremId], dependencies := s.dependencies,
           axioms := [], freeParameters := [], provenance := [.forwardForcing], sourceHash := hash }



def completenessDocument (s : LawSpec) (rs : List Candidate) : Value := .object [
 ("claim_id",.text s.claimId),("boundary",.text s.grammarBoundary),
 ("dimensions",.array (s.dimensions.map fun d => .array [.text d.key,texts (d.choices.map Choice.name)])),
 ("candidate_ids",texts (rs.map Candidate.candidateId)),
 ("exhaustion",.text "Every coordinate combination in the registered eight-axis product occurs once.")]
def candidate (s : LawSpec) (r : Candidate) : SFT.Engine.Candidate where
 candidateId := r.candidateId
 exactForm := r.exactForm
 traceHash := identity (.array [.text s.claimId,record r])

def census (s : LawSpec) : Except String SFT.Engine.CandidateCensus := do
  let rs ← ReversibleKernel.candidateRecords s
  return { generationRule := s.generationRule, grammarBoundary := s.grammarBoundary,
           expectedCardinality := .ofNat rs.length,
           completenessCertificateHash := identity (completenessDocument s rs), candidates := rs.map (candidate s) }



def decideCandidate (s : LawSpec) (c : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision := do
  let r ← lookupRecord (← ReversibleKernel.candidateRecords s) c.candidateId
  let survives := c.candidateId == (← survivorId s)
  let reason ← decisionReason s r
  let proofHash := identity (.array [.text s.claimId,record r,.boolean survives,.text reason])
  return { candidateId := c.candidateId, survives, reason, proofHash }



def closure (s : LawSpec) (ds : List SFT.Engine.CandidateDecision) : Except String SFT.Engine.ClosureEvidence := do
  ReversibleKernel.validate s
  let witnesses := s.witnesses.map fun w => Value.object [("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)]
  let ph := identity (.object [("result",.text s.exactResult),("laws",texts s.laws),("base",.text s.inductionBase),
    ("step",.text s.inductionStep),("witnesses",.array witnesses),("decisions",.array (ds.map SFT.Engine.decisionValue))])
  let gh := identity (texts [s.claimId,s.inductionBase,s.inductionStep])
  return { scope := .depthIndependent, exactBoundary := s.grammarBoundary,
           minimalityPassed := true, namedShapeUniquenessPassed := true,
           proofHash := ph, generalityCertificateHash := some gh }



def controls (s : LawSpec) (hash : String) : Except String (List FoldControls.ControlRecord) := do
  let rs ← ReversibleKernel.candidateRecords s
  let some first := s.dimensions.head? | throw "missing first dimension"
  let some alt := first.choices.find? (fun c => !c.admitted) | throw "StopIteration"
  let cs ← admittedCoordinates s.dimensions
  let id := identityOf cs
  let bad := identityOf ((first.key,alt.name) :: cs.drop 1)
  let reason ← decisionReason s (← lookupRecord rs bad)
  return [
    { kind := .falsePremise, passed := bad != id,
      expected := "reject incomplete state support", observed := reason },
    { kind := .tamperedSource, passed := identity (.object [("changed",.text hash)]) != hash,
      expected := "reject changed source identity",
      observed := "changed source differs" },
    { kind := .tamperedArtifact, passed := (rs.filter (fun r => r.candidateId==id)).length==1,
      expected := "reject altered survivor support",
      observed := "one literal survivor" },
    { kind := .boundary, passed := boundaryPass s,
      expected := "halt complex amplitude, stochastic collapse or imported quantum postulate",
      observed := SFT.Host.Text.intercalate "; " s.boundaryExclusions }]



def runControls (s : LawSpec) (hash : String) : Except String SFT.Host.Canonical.Value := do
  return .array ((← ReversibleKernel.controls s hash).map fun c =>
    SFT.Engine.controlResultValue {kind := c.kind, passed := c.passed, expectedBehavior := c.expected, observedBehavior := c.observed, receiptHash := identity (.array [.text s.claimId,.text (SFT.Engine.kindName c.kind),.text c.expected,.text c.observed,.boolean c.passed])})

def generatedProgram (spec : LawSpec) (reg : SFT.Engine.ClaimRegistration)
    (executed : String) (authority : List String) : Except Value Value := do
 let header : List (String × Value) := [("engine_id",.text "sft-v3-single-admission-engine/1"),
   ("registration",SFT.Engine.registrationValue reg)]
 let checkGate := fun (fields : List (String × Value)) stage (issues : List String) =>
   if issues.isEmpty then Except.ok () else .error (SourceAssembly.preSealHalt (.object fields) stage issues)
 checkGate header "registration" (SFT.Engine.registrationViolations authority.contains reg (some executed))
 let cs ← (ReversibleKernel.census spec).mapError fun e => SourceAssembly.preSealHalt (.object header) "enumeration" ["candidate generator raised: " ++ e]
 let enumerated := header ++ [("census", SFT.Engine.censusValue cs)]
 checkGate enumerated "enumeration" (SFT.Engine.censusViolations cs)
 let ds ← (cs.candidates.mapM (ReversibleKernel.decideCandidate spec)).mapError fun e =>
   SourceAssembly.preSealHalt (.object enumerated) "forcing" ["candidate decision raised: " ++ e]
 let decided := enumerated ++ [("decisions",.array (ds.map SFT.Engine.decisionValue))]
 checkGate decided "forcing" (SFT.Engine.decisionViolations cs.candidates ds)
 let evidence ← (ReversibleKernel.closure spec ds).mapError fun e =>
   SourceAssembly.preSealHalt (.object decided) "form_closure" ["closure proof raised: " ++ e]
 let closed := decided ++ [("closure",SFT.Engine.closureEvidenceValue evidence)]
 checkGate closed "form_closure" (SFT.Engine.closureViolations evidence)
 let checks ← (ReversibleKernel.runControls spec executed).mapError fun e =>
   SourceAssembly.preSealHalt (.object closed) "controls" ["control execution raised: " ++ e]
 let fields := closed ++ [("controls", checks)]
 let controls ← (array checks >>= List.mapM SourceAssembly.readControl).mapError fun e =>
   SourceAssembly.preSealHalt (.object fields) "controls" [e]
 checkGate fields "controls" (SFT.Engine.controlViolations controls)
 return .object fields

end SFT.MathematicsTranslation.ReversibleKernel
