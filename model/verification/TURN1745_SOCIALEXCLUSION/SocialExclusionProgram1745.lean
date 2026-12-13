import SFT.SocialCollectiveSystems.SocialExclusionEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialExclusionGrammar.candidates do
    match SocialExclusionEvidence.decideCandidate (SocialExclusionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialExclusionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialExclusionEvidence.registration sourceHash),
    ("census",SocialExclusionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialExclusionEvidence.closure decisions),
    ("controls",SocialExclusionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
