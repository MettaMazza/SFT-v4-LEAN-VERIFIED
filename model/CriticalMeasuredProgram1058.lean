import SFT.Physics.CriticalMeasuredEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in CriticalMeasuredGrammar.candidates do
    match CriticalMeasuredEvidence.decideCandidate (CriticalMeasuredEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match CriticalMeasuredEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",CriticalMeasuredEvidence.registration sourceHash),
    ("census",CriticalMeasuredEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",CriticalMeasuredEvidence.closure decisions),
    ("controls",CriticalMeasuredEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
