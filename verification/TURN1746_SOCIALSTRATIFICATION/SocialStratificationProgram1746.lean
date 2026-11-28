import SFT.SocialCollectiveSystems.SocialStratificationEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialStratificationGrammar.candidates do
    match SocialStratificationEvidence.decideCandidate (SocialStratificationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialStratificationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialStratificationEvidence.registration sourceHash),
    ("census",SocialStratificationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialStratificationEvidence.closure decisions),
    ("controls",SocialStratificationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
