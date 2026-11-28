import SFT.AstronomyCosmology.AstroSmallBodyEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroSmallBodyGrammar.candidates do
    match AstroSmallBodyEvidence.decideCandidate (AstroSmallBodyEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroSmallBodyEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroSmallBodyEvidence.registration sourceHash),
    ("census",AstroSmallBodyEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroSmallBodyEvidence.closure decisions),
    ("controls",AstroSmallBodyEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
