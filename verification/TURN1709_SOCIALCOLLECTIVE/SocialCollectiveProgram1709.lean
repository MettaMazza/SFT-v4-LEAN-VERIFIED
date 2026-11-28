import SFT.SocialCollectiveSystems.SocialCollectiveEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialCollectiveGrammar.candidates do
    match SocialCollectiveEvidence.decideCandidate (SocialCollectiveEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialCollectiveEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialCollectiveEvidence.registration sourceHash),
    ("census",SocialCollectiveEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialCollectiveEvidence.closure decisions),
    ("controls",SocialCollectiveEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
