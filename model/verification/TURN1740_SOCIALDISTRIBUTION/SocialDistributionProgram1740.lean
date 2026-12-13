import SFT.SocialCollectiveSystems.SocialDistributionEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialDistributionGrammar.candidates do
    match SocialDistributionEvidence.decideCandidate (SocialDistributionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialDistributionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialDistributionEvidence.registration sourceHash),
    ("census",SocialDistributionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialDistributionEvidence.closure decisions),
    ("controls",SocialDistributionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
