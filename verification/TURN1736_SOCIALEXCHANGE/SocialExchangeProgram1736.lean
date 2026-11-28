import SFT.SocialCollectiveSystems.SocialExchangeEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialExchangeGrammar.candidates do
    match SocialExchangeEvidence.decideCandidate (SocialExchangeEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialExchangeEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialExchangeEvidence.registration sourceHash),
    ("census",SocialExchangeEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialExchangeEvidence.closure decisions),
    ("controls",SocialExchangeEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
