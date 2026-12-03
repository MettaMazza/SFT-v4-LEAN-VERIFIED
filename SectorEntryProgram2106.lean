import SFT.Physics.CategoryCleanCensusEntryEvidence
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
  IO.println (render (.object [
    ("registration",CategoryCleanCensusEntryEvidence.registration sourceHash),
    ("census",CategoryCleanCensusEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",CategoryCleanCensusEntryEvidence.closure decisions),
    ("controls",CategoryCleanCensusEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
