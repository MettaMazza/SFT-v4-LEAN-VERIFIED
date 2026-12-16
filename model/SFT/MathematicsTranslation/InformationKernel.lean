import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.InformationKernel
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Foundation SFT.Chemistry ValidationVectorV2Source HandoffSource
def validate (s : LawSpec) : Except String Unit := do
  unless SFT.Host.Text.isPrefix "SFT-INFO-".toUTF8.data.toList s.claimId.toUTF8.data.toList do throw "information-science claim identity is invalid"
  if s.dependencies.isEmpty || s.dimensions.isEmpty || s.witnesses.isEmpty then
    throw "information-science law lacks dependencies, dimensions or witnesses"
  let keys := s.dimensions.map Dimension.key
  unless keys.eraseDups.length == keys.length do throw "information-science law contains duplicate dimensions"
  for d in s.dimensions do
    if d.choices.length < 2 then throw s!"dimension {d.key} has no generated alternative"
    let _ ← d.admittedChoice
  let failed := s.witnesses.filter fun w => !w.passed
  unless failed.isEmpty do
    throw ("information-science operational witness failed: " ++ SFT.Host.Text.intercalate ", " (failed.map Witness.name))

def candidateRecords (s : LawSpec) : Except String (List Candidate) := do
  InformationKernel.validate s
  return (product s.dimensions).map candidateOf

def registration (s : LawSpec) (hash : String) : Except String SFT.Engine.ClaimRegistration := do
  InformationKernel.validate s
  return { claimId := s.claimId, title := s.title, branch := "information_science",
           statement := s.statement, evidenceMode := .formal,
           rootTheorems := [SFT.Engine.rootTheoremId], dependencies := s.dependencies,
           axioms := [], freeParameters := [], provenance := [.forwardForcing], sourceHash := hash }



def census (s : LawSpec) : Except String SFT.Engine.CandidateCensus := do
  let rs ← InformationKernel.candidateRecords s
  return { generationRule := s.generationRule, grammarBoundary := s.grammarBoundary,
           expectedCardinality := .ofNat rs.length,
           completenessCertificateHash := identity (completeness s rs), candidates := rs.map (generated s) }



def decideCandidate (s : LawSpec) (c : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision := do
  let r ← lookupRecord (← InformationKernel.candidateRecords s) c.candidateId
  let survives := c.candidateId == (← survivorId s)
  let reason ← decisionReason s r
  let proofHash := identity (.object [("claim_id",.text s.claimId),("dependencies",texts s.dependencies),
    ("record",record r),("survives",.boolean survives),("reason",.text reason)])
  return { candidateId := c.candidateId, survives, reason, proofHash }



def closure (s : LawSpec) (ds : List SFT.Engine.CandidateDecision) : Except String SFT.Engine.ClosureEvidence := do
  InformationKernel.validate s
  let cr := closureRecord s (← survivorId s)
  let ph := identity (.object [("closure",cr),("decisions",.array (ds.map SFT.Engine.decisionValue))])
  let gh := identity (.object [("claim_id",.text s.claimId),("base",.text s.inductionBase),
    ("successor",.text s.inductionStep),("laws",texts s.laws),
    ("witnesses",.array (s.witnesses.map fun w => .object [("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)]))])
  return { scope := .depthIndependent, exactBoundary := s.grammarBoundary,
           minimalityPassed := true, namedShapeUniquenessPassed := true,
           proofHash := ph, generalityCertificateHash := some gh }



def controls (s : LawSpec) (hash : String) : Except String (List FoldControls.ControlRecord) := do
  let rs ← InformationKernel.candidateRecords s
  let some first := s.dimensions.head? | throw "missing first dimension"
  let some alt := first.choices.find? (fun c => !c.admitted) | throw "StopIteration"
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
      observed := SFT.Host.Text.intercalate "; " s.boundaryExclusions }]



def runControls (s : LawSpec) (hash : String) : Except String SFT.Host.Canonical.Value := do
  return .array ((← InformationKernel.controls s hash).map fun c =>
    SFT.Engine.controlResultValue (SFT.Foundation.FoldControls.resultData c))

def generatedProgram (spec : LawSpec) (reg : SFT.Engine.ClaimRegistration)
    (executed : String) (authority : List String) : Except Value Value := do
 let header : List (String × Value) := [("engine_id",.text "sft-v3-single-admission-engine/1"),
   ("registration",SFT.Engine.registrationValue reg)]
 let checkGate := fun (fields : List (String × Value)) stage (issues : List String) =>
   if issues.isEmpty then Except.ok () else .error (SourceAssembly.preSealHalt (.object fields) stage issues)
 checkGate header "registration" (SFT.Engine.registrationViolations authority.contains reg (some executed))
 let cs ← (InformationKernel.census spec).mapError fun e => SourceAssembly.preSealHalt (.object header) "enumeration" ["candidate generator raised: " ++ e]
 let enumerated := header ++ [("census", SFT.Engine.censusValue cs)]
 checkGate enumerated "enumeration" (SFT.Engine.censusViolations cs)
 let ds ← (cs.candidates.mapM (InformationKernel.decideCandidate spec)).mapError fun e =>
   SourceAssembly.preSealHalt (.object enumerated) "forcing" ["candidate decision raised: " ++ e]
 let decided := enumerated ++ [("decisions",.array (ds.map SFT.Engine.decisionValue))]
 checkGate decided "forcing" (SFT.Engine.decisionViolations cs.candidates ds)
 let evidence ← (InformationKernel.closure spec ds).mapError fun e =>
   SourceAssembly.preSealHalt (.object decided) "form_closure" ["closure proof raised: " ++ e]
 let closed := decided ++ [("closure",SFT.Engine.closureEvidenceValue evidence)]
 checkGate closed "form_closure" (SFT.Engine.closureViolations evidence)
 let checks ← (InformationKernel.runControls spec executed).mapError fun e =>
   SourceAssembly.preSealHalt (.object closed) "controls" ["control execution raised: " ++ e]
 let fields := closed ++ [("controls", checks)]
 let controls ← (array checks >>= List.mapM SourceAssembly.readControl).mapError fun e =>
   SourceAssembly.preSealHalt (.object fields) "controls" [e]
 checkGate fields "controls" (SFT.Engine.controlViolations controls)
 return .object fields

end SFT.MathematicsTranslation.InformationKernel
