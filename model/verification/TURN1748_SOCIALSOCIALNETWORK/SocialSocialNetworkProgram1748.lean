import SFT.SocialCollectiveSystems.SocialSocialNetworkEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialSocialNetworkGrammar.candidates do
    match SocialSocialNetworkEvidence.decideCandidate (SocialSocialNetworkEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialSocialNetworkEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialSocialNetworkEvidence.registration sourceHash),
    ("census",SocialSocialNetworkEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialSocialNetworkEvidence.closure decisions),
    ("controls",SocialSocialNetworkEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
