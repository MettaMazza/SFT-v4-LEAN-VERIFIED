import SFT.SocialCollectiveSystems.SocialSocialCycleEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialSocialCycleGrammar.candidates do
    match SocialSocialCycleEvidence.decideCandidate (SocialSocialCycleEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialSocialCycleEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialSocialCycleEvidence.registration sourceHash),
    ("census",SocialSocialCycleEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialSocialCycleEvidence.closure decisions),
    ("controls",SocialSocialCycleEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
