import SFT.AstronomyCosmology.AstroPlanetarySystemEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroPlanetarySystemGrammar.candidates do
    match AstroPlanetarySystemEvidence.decideCandidate (AstroPlanetarySystemEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroPlanetarySystemEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroPlanetarySystemEvidence.registration sourceHash),
    ("census",AstroPlanetarySystemEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroPlanetarySystemEvidence.closure decisions),
    ("controls",AstroPlanetarySystemEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
