import SFT.SocialCollectiveSystems.SocialCollectiveTransitionEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialCollectiveTransitionGrammar.candidates do
    match SocialCollectiveTransitionEvidence.decideCandidate (SocialCollectiveTransitionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialCollectiveTransitionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialCollectiveTransitionEvidence.registration sourceHash),
    ("census",SocialCollectiveTransitionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialCollectiveTransitionEvidence.closure decisions),
    ("controls",SocialCollectiveTransitionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
