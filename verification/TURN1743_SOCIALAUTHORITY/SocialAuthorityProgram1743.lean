import SFT.SocialCollectiveSystems.SocialAuthorityEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialAuthorityGrammar.candidates do
    match SocialAuthorityEvidence.decideCandidate (SocialAuthorityEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialAuthorityEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialAuthorityEvidence.registration sourceHash),
    ("census",SocialAuthorityEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialAuthorityEvidence.closure decisions),
    ("controls",SocialAuthorityEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
