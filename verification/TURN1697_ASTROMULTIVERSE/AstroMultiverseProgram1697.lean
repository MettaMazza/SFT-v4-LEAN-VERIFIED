import SFT.AstronomyCosmology.AstroMultiverseEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroMultiverseGrammar.candidates do
    match AstroMultiverseEvidence.decideCandidate (AstroMultiverseEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroMultiverseEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroMultiverseEvidence.registration sourceHash),
    ("census",AstroMultiverseEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroMultiverseEvidence.closure decisions),
    ("controls",AstroMultiverseEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
