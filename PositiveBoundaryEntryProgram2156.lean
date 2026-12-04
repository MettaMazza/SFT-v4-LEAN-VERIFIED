import SFT.CrossBranchSynthesis.PositiveObservableBoundaryEntryEvidence
open SFT.Host.Canonical SFT.CrossBranchSynthesis

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render PositiveObservableBoundary.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PositiveObservableBoundaryEntryGrammar.candidates do
    match PositiveObservableBoundaryEntryEvidence.decideCandidate (PositiveObservableBoundaryEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PositiveObservableBoundaryEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PositiveObservableBoundaryEntryEvidence.registration sourceHash),
    ("census",PositiveObservableBoundaryEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PositiveObservableBoundaryEntryEvidence.closure decisions),
    ("controls",PositiveObservableBoundaryEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
