import SFT.Physics.ReggeDimensionalEntryEvidence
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
  for c in ReggeDimensionalGrammar.candidates do
    match ReggeDimensionalEntryEvidence.decideCandidate (ReggeDimensionalEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ReggeDimensionalEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",ReggeDimensionalEntryEvidence.registration sourceHash),
    ("census",ReggeDimensionalEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ReggeDimensionalEntryEvidence.closure decisions),
    ("controls",ReggeDimensionalEntryEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
