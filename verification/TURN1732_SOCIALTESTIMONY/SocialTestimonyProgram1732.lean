import SFT.SocialCollectiveSystems.SocialTestimonyEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialTestimonyGrammar.candidates do
    match SocialTestimonyEvidence.decideCandidate (SocialTestimonyEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialTestimonyEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialTestimonyEvidence.registration sourceHash),
    ("census",SocialTestimonyEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialTestimonyEvidence.closure decisions),
    ("controls",SocialTestimonyEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
