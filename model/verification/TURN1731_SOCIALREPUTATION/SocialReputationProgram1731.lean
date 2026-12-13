import SFT.SocialCollectiveSystems.SocialReputationEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialReputationGrammar.candidates do
    match SocialReputationEvidence.decideCandidate (SocialReputationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialReputationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialReputationEvidence.registration sourceHash),
    ("census",SocialReputationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialReputationEvidence.closure decisions),
    ("controls",SocialReputationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
