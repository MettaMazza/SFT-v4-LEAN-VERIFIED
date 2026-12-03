import SFT.Chemistry.PolymerNumberAverageEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PolymerNumberAverageGrammar.candidates do
    match PolymerNumberAverageEvidence.decideCandidate (PolymerNumberAverageEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PolymerNumberAverageEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PolymerNumberAverageEvidence.registration sourceHash),
    ("census",PolymerNumberAverageEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PolymerNumberAverageEvidence.closure decisions),
    ("controls",PolymerNumberAverageEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
