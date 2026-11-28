import SFT.SocialCollectiveSystems.SocialPowerEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialPowerGrammar.candidates do
    match SocialPowerEvidence.decideCandidate (SocialPowerEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialPowerEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialPowerEvidence.registration sourceHash),
    ("census",SocialPowerEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialPowerEvidence.closure decisions),
    ("controls",SocialPowerEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
