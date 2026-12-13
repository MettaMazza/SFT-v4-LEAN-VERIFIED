import SFT.AstronomyCosmology.AstroExoplanetEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroExoplanetGrammar.candidates do
    match AstroExoplanetEvidence.decideCandidate (AstroExoplanetEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroExoplanetEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroExoplanetEvidence.registration sourceHash),
    ("census",AstroExoplanetEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroExoplanetEvidence.closure decisions),
    ("controls",AstroExoplanetEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
