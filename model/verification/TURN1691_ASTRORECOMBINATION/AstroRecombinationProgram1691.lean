import SFT.AstronomyCosmology.AstroRecombinationEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroRecombinationGrammar.candidates do
    match AstroRecombinationEvidence.decideCandidate (AstroRecombinationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroRecombinationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroRecombinationEvidence.registration sourceHash),
    ("census",AstroRecombinationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroRecombinationEvidence.closure decisions),
    ("controls",AstroRecombinationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
