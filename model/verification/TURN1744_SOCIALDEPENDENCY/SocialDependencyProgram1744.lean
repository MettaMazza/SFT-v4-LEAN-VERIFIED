import SFT.SocialCollectiveSystems.SocialDependencyEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialDependencyGrammar.candidates do
    match SocialDependencyEvidence.decideCandidate (SocialDependencyEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialDependencyEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialDependencyEvidence.registration sourceHash),
    ("census",SocialDependencyEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialDependencyEvidence.closure decisions),
    ("controls",SocialDependencyEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
