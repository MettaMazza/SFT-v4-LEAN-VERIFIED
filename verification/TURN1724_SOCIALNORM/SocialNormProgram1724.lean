import SFT.SocialCollectiveSystems.SocialNormEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialNormGrammar.candidates do
    match SocialNormEvidence.decideCandidate (SocialNormEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialNormEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialNormEvidence.registration sourceHash),
    ("census",SocialNormEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialNormEvidence.closure decisions),
    ("controls",SocialNormEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
