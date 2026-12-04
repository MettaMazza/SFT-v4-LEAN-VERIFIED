import SFT.Medicine.PlaceboExpectationFibreEntryEvidence
open SFT.Host.Canonical SFT.Medicine

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render PlaceboExpectationFibre.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PlaceboExpectationFibreEntryGrammar.candidates do
    match PlaceboExpectationFibreEntryEvidence.decideCandidate (PlaceboExpectationFibreEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PlaceboExpectationFibreEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PlaceboExpectationFibreEntryEvidence.registration sourceHash),
    ("census",PlaceboExpectationFibreEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PlaceboExpectationFibreEntryEvidence.closure decisions),
    ("controls",PlaceboExpectationFibreEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
