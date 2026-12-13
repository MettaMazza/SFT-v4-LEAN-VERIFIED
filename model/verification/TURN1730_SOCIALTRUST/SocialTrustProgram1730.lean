import SFT.SocialCollectiveSystems.SocialTrustEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialTrustGrammar.candidates do
    match SocialTrustEvidence.decideCandidate (SocialTrustEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialTrustEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialTrustEvidence.registration sourceHash),
    ("census",SocialTrustEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialTrustEvidence.closure decisions),
    ("controls",SocialTrustEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
