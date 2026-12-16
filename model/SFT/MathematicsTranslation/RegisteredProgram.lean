import SFT.MathematicsTranslation.SourceAssembly
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.RegisteredProgram
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

def run (reg : SFT.Engine.ClaimRegistration) (executed : String) (authority : List String)
    (census : Except String SFT.Engine.CandidateCensus)
    (decideCandidate : SFT.Engine.Candidate → Except String SFT.Engine.CandidateDecision)
    (closure : List SFT.Engine.CandidateDecision → Except String SFT.Engine.ClosureEvidence)
    (runControls : Except String Value) : Except Value Value := do
 let header : List (String × Value) := [("engine_id",.text "sft-v3-single-admission-engine/1"),
   ("registration",SFT.Engine.registrationValue reg)]
 let checkGate := fun (fields : List (String × Value)) stage (issues : List String) =>
   if issues.isEmpty then Except.ok () else .error (SourceAssembly.preSealHalt (.object fields) stage issues)
 checkGate header "registration" (SFT.Engine.registrationViolations authority.contains reg (some executed))
 let cs ← census.mapError fun e => SourceAssembly.preSealHalt (.object header) "enumeration" ["candidate generator raised: " ++ e]
 let enumerated := header ++ [("census", SFT.Engine.censusValue cs)]
 checkGate enumerated "enumeration" (SFT.Engine.censusViolations cs)
 let ds ← (cs.candidates.mapM decideCandidate).mapError fun e =>
   SourceAssembly.preSealHalt (.object enumerated) "forcing" ["candidate decision raised: " ++ e]
 let decided := enumerated ++ [("decisions",.array (ds.map SFT.Engine.decisionValue))]
 checkGate decided "forcing" (SFT.Engine.decisionViolations cs.candidates ds)
 let evidence ← (closure ds).mapError fun e =>
   SourceAssembly.preSealHalt (.object decided) "form_closure" ["closure proof raised: " ++ e]
 let closed := decided ++ [("closure",SFT.Engine.closureEvidenceValue evidence)]
 checkGate closed "form_closure" (SFT.Engine.closureViolations evidence)
 let checks ← runControls.mapError fun e =>
   SourceAssembly.preSealHalt (.object closed) "controls" ["control execution raised: " ++ e]
 let fields := closed ++ [("controls", checks)]
 let controls ← (array checks >>= List.mapM SourceAssembly.readControl).mapError fun e =>
   SourceAssembly.preSealHalt (.object fields) "controls" [e]
 checkGate fields "controls" (SFT.Engine.controlViolations controls)
 return .object fields

end SFT.MathematicsTranslation.RegisteredProgram
