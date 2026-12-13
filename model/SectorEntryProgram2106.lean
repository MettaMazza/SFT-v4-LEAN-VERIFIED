import SFT.Physics.CategoryCleanCensusEntryEvidence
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
  for c in CategoryCleanCensusEntryGrammar.candidates do
    match CategoryCleanCensusEntryEvidence.decideCandidate (CategoryCleanCensusEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match CategoryCleanCensusEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",CategoryCleanCensusEntryEvidence.registration sourceHash),
    ("census",CategoryCleanCensusEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",CategoryCleanCensusEntryEvidence.closure decisions),
    ("controls",CategoryCleanCensusEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
