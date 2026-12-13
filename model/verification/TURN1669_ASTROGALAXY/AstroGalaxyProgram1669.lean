import SFT.AstronomyCosmology.AstroGalaxyEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroGalaxyGrammar.candidates do
    match AstroGalaxyEvidence.decideCandidate (AstroGalaxyEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroGalaxyEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroGalaxyEvidence.registration sourceHash),
    ("census",AstroGalaxyEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroGalaxyEvidence.closure decisions),
    ("controls",AstroGalaxyEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
