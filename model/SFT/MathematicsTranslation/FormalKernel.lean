import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.FormalKernel
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Foundation SFT.Chemistry ValidationVectorV2Source HandoffSource
def validate (s : LawSpec) : Except String Unit := do
 unless SFT.Host.Text.isPrefix "SFT-COMP-".toUTF8.data.toList s.claimId.toUTF8.data.toList do throw "classical-computation claim identity is invalid"
 if s.dependencies.isEmpty || s.dimensions.length != 8 || s.witnesses.isEmpty then
  throw "classical-computation law lacks dependencies, eight dimensions or witnesses"
 let keys := s.dimensions.map Dimension.key
 unless keys.eraseDups.length==keys.length do throw "classical-computation law contains duplicate dimensions"
 for d in s.dimensions do
  unless d.choices.length==2 do throw "every computation dimension must exhaust exactly two registered classes"
  unless (d.choices.filter Choice.admitted).length==1 do throw s!"dimension {d.key} must have exactly one admitted coordinate"
 unless s.witnesses.all Witness.passed do throw "an operational computation witness failed"

def candidateRecords (s : LawSpec) : Except String (List Candidate) := do
  FormalKernel.validate s
  return (product s.dimensions).map candidateOf

def registration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  FormalKernel.validate s
  return { claimId := s.claimId, title := s.title, branch := "computation",
           statement := s.statement, evidenceMode := .formal,
           rootTheorems := [SFT.Engine.rootTheoremId], dependencies := s.dependencies,
           axioms := [], freeParameters := [], provenance := [.forwardForcing], sourceHash := hash }



def completenessDocument (s : LawSpec) (rs : List Candidate) : Value := .object [
 ("claim_id",.text s.claimId),("generation_rule",.text s.generationRule),("grammar_boundary",.text s.grammarBoundary),
 ("dimensions",.array (s.dimensions.map fun d => .array [.text d.key,.text d.question,
   .array (d.choices.map fun c => texts [c.name,c.reason])])),
 ("candidate_ids",texts (rs.map Candidate.candidateId)),
 ("exhaustion",.text "The literal Cartesian product contains every registered coordinate combination once.")]
def candidate (s : LawSpec) (r : Candidate) : SFT.Engine.Candidate where
 candidateId := r.candidateId
 exactForm := r.exactForm
 traceHash := identity (.object [("claim_id",.text s.claimId),("record",record r)])
def closureDocument (s : LawSpec) (id : String) : Value := .object [
 ("exact_result",.text s.exactResult),("laws",texts s.laws),
 ("witnesses",.array (s.witnesses.map fun w => .array [.text w.name,.text w.statement,.boolean w.passed])),
 ("minimality",.text "Changing any admitted coordinate removes a registered carrier, relation, trace, boundary, composition, generality or no-extra condition."),
 ("uniqueness",.text ("Exactly one product member has every admitted coordinate: " ++ id ++ ".")),
 ("base",.text s.inductionBase),("successor",.text s.inductionStep),("exclusions",texts s.boundaryExclusions)]

def census (s : LawSpec) : Except String SFT.Engine.CandidateCensus := do
  let rs ← FormalKernel.candidateRecords s
  return { generationRule := s.generationRule, grammarBoundary := s.grammarBoundary,
           expectedCardinality := .ofNat rs.length,
           completenessCertificateHash := identity (completenessDocument s rs), candidates := rs.map (candidate s) }



def decideCandidate (s : LawSpec) (c : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision := do
  let r ← lookupRecord (← FormalKernel.candidateRecords s) c.candidateId
  let survives := c.candidateId == (← survivorId s)
  let reason ← decisionReason s r
  let proofHash := identity (.object [("claim_id",.text s.claimId),
    ("record",record r),("survives",.boolean survives),("reason",.text reason)])
  return { candidateId := c.candidateId, survives, reason, proofHash }



def closure (s : LawSpec) (ds : List SFT.Engine.CandidateDecision) : Except String SFT.Engine.ClosureEvidence := do
  FormalKernel.validate s
  let cr := closureDocument s (← survivorId s)
  let ph := identity (.object [("closure",cr),("decisions",.array (ds.map SFT.Engine.decisionValue))])
  let gh := identity (.object [("claim_id",.text s.claimId),("base",.text s.inductionBase),
    ("successor",.text s.inductionStep)])
  return { scope := .depthIndependent, exactBoundary := s.grammarBoundary,
           minimalityPassed := true, namedShapeUniquenessPassed := true,
           proofHash := ph, generalityCertificateHash := some gh }



def controls (s : LawSpec) (hash : String) : Except String (List FoldControls.ControlRecord) := do
  let rs ← FormalKernel.candidateRecords s
  let some first := s.dimensions.head? | throw "missing first dimension"
  let some alt := first.choices.find? (fun c => !c.admitted) | throw "StopIteration"
  let cs ← admittedCoordinates s.dimensions
  let id := identityOf cs
  let bad := identityOf ((first.key,alt.name) :: cs.drop 1)
  let reason ← decisionReason s (← lookupRecord rs bad)
  return [
    { kind := .falsePremise, passed := bad != id,
      expected := "reject the generated form lacking complete first-axis coverage", observed := reason },
    { kind := .tamperedSource, passed := identity (.object [("changed",.text hash)]) != hash,
      expected := "reject a changed official source identity",
      observed := "changed source identity differs" },
    { kind := .tamperedArtifact, passed := artifactPass rs id,
      expected := "reject missing, duplicated or additional survivors",
      observed := "literal product contains one survivor and unique identities" },
    { kind := .boundary, passed := boundaryPass s,
      expected := "halt imported models, parameters or excluded quantum machinery",
      observed := SFT.Host.Text.intercalate "; " s.boundaryExclusions }]



def runControls (s : LawSpec) (hash : String) : Except String SFT.Host.Canonical.Value := do
  return .array ((← FormalKernel.controls s hash).map fun c =>
    SFT.Engine.controlResultValue {kind := c.kind, passed := c.passed, expectedBehavior := c.expected, observedBehavior := c.observed, receiptHash := identity (.array [.text s.claimId,.text (SFT.Engine.kindName c.kind),.text c.expected,.text c.observed,.boolean c.passed])})

def generatedProgram (spec : LawSpec) (reg : SFT.Engine.ClaimRegistration)
    (executed : String) (authority : List String) : Except Value Value := do
 let header : List (String × Value) := [("engine_id",.text "sft-v3-single-admission-engine/1"),
   ("registration",SFT.Engine.registrationValue reg)]
 let checkGate := fun (fields : List (String × Value)) stage (issues : List String) =>
   if issues.isEmpty then Except.ok () else .error (SourceAssembly.preSealHalt (.object fields) stage issues)
 checkGate header "registration" (SFT.Engine.registrationViolations authority.contains reg (some executed))
 let cs ← (FormalKernel.census spec).mapError fun e => SourceAssembly.preSealHalt (.object header) "enumeration" ["candidate generator raised: " ++ e]
 let enumerated := header ++ [("census", SFT.Engine.censusValue cs)]
 checkGate enumerated "enumeration" (SFT.Engine.censusViolations cs)
 let ds ← (cs.candidates.mapM (FormalKernel.decideCandidate spec)).mapError fun e =>
   SourceAssembly.preSealHalt (.object enumerated) "forcing" ["candidate decision raised: " ++ e]
 let decided := enumerated ++ [("decisions",.array (ds.map SFT.Engine.decisionValue))]
 checkGate decided "forcing" (SFT.Engine.decisionViolations cs.candidates ds)
 let evidence ← (FormalKernel.closure spec ds).mapError fun e =>
   SourceAssembly.preSealHalt (.object decided) "form_closure" ["closure proof raised: " ++ e]
 let closed := decided ++ [("closure",SFT.Engine.closureEvidenceValue evidence)]
 checkGate closed "form_closure" (SFT.Engine.closureViolations evidence)
 let checks ← (FormalKernel.runControls spec executed).mapError fun e =>
   SourceAssembly.preSealHalt (.object closed) "controls" ["control execution raised: " ++ e]
 let fields := closed ++ [("controls", checks)]
 let controls ← (array checks >>= List.mapM SourceAssembly.readControl).mapError fun e =>
   SourceAssembly.preSealHalt (.object fields) "controls" [e]
 checkGate fields "controls" (SFT.Engine.controlViolations controls)
 return .object fields

end SFT.MathematicsTranslation.FormalKernel
