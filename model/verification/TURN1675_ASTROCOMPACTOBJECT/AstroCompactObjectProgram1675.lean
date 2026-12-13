import SFT.AstronomyCosmology.AstroCompactObjectEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroCompactObjectGrammar.candidates do
    match AstroCompactObjectEvidence.decideCandidate (AstroCompactObjectEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroCompactObjectEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroCompactObjectEvidence.registration sourceHash),
    ("census",AstroCompactObjectEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroCompactObjectEvidence.closure decisions),
    ("controls",AstroCompactObjectEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
