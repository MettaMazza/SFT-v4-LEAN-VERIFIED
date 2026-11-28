import SFT.SocialCollectiveSystems.SocialPopulationEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialPopulationGrammar.candidates do
    match SocialPopulationEvidence.decideCandidate (SocialPopulationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialPopulationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialPopulationEvidence.registration sourceHash),
    ("census",SocialPopulationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialPopulationEvidence.closure decisions),
    ("controls",SocialPopulationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
