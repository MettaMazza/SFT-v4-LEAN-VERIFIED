import SFT.Host.Utf8Read
import SFT.CrossBranchSynthesis.RootTracedTerminalAssemblyEntryEvidence
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.CrossBranchSynthesis

abbrev CJ := SFT.Host.Canonical.Value
def convert : Nat → SFT.Host.EntryIO.Json → Except String CJ
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => match j with
  | .null => .ok .null
  | .bool b => .ok (.boolean b)
  | .num _ => do return .integer (← j.getInt?)
  | .str s => .ok (.text s)
  | .arr xs => do return .array (← xs.mapM (convert n))
  | .obj fs => do return .object (← fs.mapM fun (k,v) => do return (k,← convert n v))
def main (args : List String) : IO Unit := do
  let raw ← SFT.Host.Utf8Read.readFile (args.getLast!)
  let parsed ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
  let value ← IO.ofExcept (convert (raw.utf8ByteSize+1) parsed)
  let observed ← IO.ofExcept (PriorInput.summarize value)
  if args.headD "" == "input" then
    SFT.Host.EntryIO.println (render (.boolean (PriorInput.valid observed)))
    return
  if !(SFT.Host.Text.equal (render (PriorInput.summaryValue observed)) (render (PriorInput.summaryValue PriorInput.registeredSummary))) then
    throw (IO.userError "Frozen V3 prior input differs from registered source")
  let projected ← IO.ofExcept (RootTracedTerminalAssembly.fromPrior value)
  if !(SFT.Host.Text.equal (render (RootTracedTerminalAssembly.graphValue projected)) (render (RootTracedTerminalAssembly.graphValue RootTracedTerminalAssembly.admitted))) then
    throw (IO.userError "Frozen terminal graph differs from registered source")
  if args.headD "" == "science" then
    SFT.Host.EntryIO.println (render RootTracedTerminalAssembly.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in RootTracedTerminalAssemblyEntryGrammar.candidates do
    match RootTracedTerminalAssemblyEntryEvidence.decideCandidate (RootTracedTerminalAssemblyEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match RootTracedTerminalAssemblyEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",RootTracedTerminalAssemblyEntryEvidence.registration sourceHash),
    ("census",RootTracedTerminalAssemblyEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",RootTracedTerminalAssemblyEntryEvidence.closure decisions),
    ("controls",RootTracedTerminalAssemblyEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
