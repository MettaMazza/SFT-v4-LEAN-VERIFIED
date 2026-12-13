import SFT.AstronomyCosmology.AstroIsmEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroIsmGrammar.candidates do
    match AstroIsmEvidence.decideCandidate (AstroIsmEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroIsmEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroIsmEvidence.registration sourceHash),
    ("census",AstroIsmEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroIsmEvidence.closure decisions),
    ("controls",AstroIsmEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
