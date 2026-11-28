import SFT.AstronomyCosmology.AstroOrbitEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroOrbitGrammar.candidates do
    match AstroOrbitEvidence.decideCandidate (AstroOrbitEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroOrbitEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroOrbitEvidence.registration sourceHash),
    ("census",AstroOrbitEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroOrbitEvidence.closure decisions),
    ("controls",AstroOrbitEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
