import SFT.AstronomyCosmology.AstroAstroHandoffEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroAstroHandoffGrammar.candidates do
    match AstroAstroHandoffEvidence.decideCandidate (AstroAstroHandoffEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroAstroHandoffEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroAstroHandoffEvidence.registration sourceHash),
    ("census",AstroAstroHandoffEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroAstroHandoffEvidence.closure decisions),
    ("controls",AstroAstroHandoffEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
