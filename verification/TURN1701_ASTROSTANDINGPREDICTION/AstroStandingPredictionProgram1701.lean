import SFT.AstronomyCosmology.AstroStandingPredictionEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroStandingPredictionGrammar.candidates do
    match AstroStandingPredictionEvidence.decideCandidate (AstroStandingPredictionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroStandingPredictionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroStandingPredictionEvidence.registration sourceHash),
    ("census",AstroStandingPredictionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroStandingPredictionEvidence.closure decisions),
    ("controls",AstroStandingPredictionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
