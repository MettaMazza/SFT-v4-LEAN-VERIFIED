import SFT.SocialCollectiveSystems.SocialSynchronizationEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialSynchronizationGrammar.candidates do
    match SocialSynchronizationEvidence.decideCandidate (SocialSynchronizationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialSynchronizationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialSynchronizationEvidence.registration sourceHash),
    ("census",SocialSynchronizationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialSynchronizationEvidence.closure decisions),
    ("controls",SocialSynchronizationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
