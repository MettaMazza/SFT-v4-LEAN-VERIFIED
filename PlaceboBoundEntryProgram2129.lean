import SFT.Medicine.PlaceboAvailableStateEntryEvidence
open SFT.Host.Canonical SFT.Medicine

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render PlaceboAvailableState.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PlaceboAvailableStateEntryGrammar.candidates do
    match PlaceboAvailableStateEntryEvidence.decideCandidate (PlaceboAvailableStateEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PlaceboAvailableStateEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PlaceboAvailableStateEntryEvidence.registration sourceHash),
    ("census",PlaceboAvailableStateEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PlaceboAvailableStateEntryEvidence.closure decisions),
    ("controls",PlaceboAvailableStateEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
