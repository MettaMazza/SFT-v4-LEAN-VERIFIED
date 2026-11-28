import SFT.AstronomyCosmology.AstroFeedbackEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroFeedbackGrammar.candidates do
    match AstroFeedbackEvidence.decideCandidate (AstroFeedbackEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroFeedbackEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroFeedbackEvidence.registration sourceHash),
    ("census",AstroFeedbackEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroFeedbackEvidence.closure decisions),
    ("controls",AstroFeedbackEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
