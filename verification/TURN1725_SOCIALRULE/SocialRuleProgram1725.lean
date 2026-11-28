import SFT.SocialCollectiveSystems.SocialRuleEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialRuleGrammar.candidates do
    match SocialRuleEvidence.decideCandidate (SocialRuleEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialRuleEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialRuleEvidence.registration sourceHash),
    ("census",SocialRuleEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialRuleEvidence.closure decisions),
    ("controls",SocialRuleEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
