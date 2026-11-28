import SFT.AstronomyCosmology.AstroCosmicWebEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroCosmicWebGrammar.candidates do
    match AstroCosmicWebEvidence.decideCandidate (AstroCosmicWebEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroCosmicWebEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroCosmicWebEvidence.registration sourceHash),
    ("census",AstroCosmicWebEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroCosmicWebEvidence.closure decisions),
    ("controls",AstroCosmicWebEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
