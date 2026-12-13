import SFT.SocialCollectiveSystems.SocialCollectiveActionEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialCollectiveActionGrammar.candidates do
    match SocialCollectiveActionEvidence.decideCandidate (SocialCollectiveActionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialCollectiveActionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialCollectiveActionEvidence.registration sourceHash),
    ("census",SocialCollectiveActionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialCollectiveActionEvidence.closure decisions),
    ("controls",SocialCollectiveActionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
