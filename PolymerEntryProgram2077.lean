import SFT.Chemistry.PolymerMassAverageEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PolymerMassAverageGrammar.candidates do
    match PolymerMassAverageEvidence.decideCandidate (PolymerMassAverageEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PolymerMassAverageEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PolymerMassAverageEvidence.registration sourceHash),
    ("census",PolymerMassAverageEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PolymerMassAverageEvidence.closure decisions),
    ("controls",PolymerMassAverageEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
