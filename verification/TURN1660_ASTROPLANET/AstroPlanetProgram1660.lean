import SFT.AstronomyCosmology.AstroPlanetEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroPlanetGrammar.candidates do
    match AstroPlanetEvidence.decideCandidate (AstroPlanetEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroPlanetEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroPlanetEvidence.registration sourceHash),
    ("census",AstroPlanetEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroPlanetEvidence.closure decisions),
    ("controls",AstroPlanetEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
