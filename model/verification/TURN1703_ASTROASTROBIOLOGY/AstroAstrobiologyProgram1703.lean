import SFT.AstronomyCosmology.AstroAstrobiologyEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroAstrobiologyGrammar.candidates do
    match AstroAstrobiologyEvidence.decideCandidate (AstroAstrobiologyEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroAstrobiologyEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroAstrobiologyEvidence.registration sourceHash),
    ("census",AstroAstrobiologyEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroAstrobiologyEvidence.closure decisions),
    ("controls",AstroAstrobiologyEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
