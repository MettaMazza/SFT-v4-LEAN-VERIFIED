import SFT.SocialCollectiveSystems.SocialMessageEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialMessageGrammar.candidates do
    match SocialMessageEvidence.decideCandidate (SocialMessageEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialMessageEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialMessageEvidence.registration sourceHash),
    ("census",SocialMessageEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialMessageEvidence.closure decisions),
    ("controls",SocialMessageEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
