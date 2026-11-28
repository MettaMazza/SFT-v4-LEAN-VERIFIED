import SFT.SocialCollectiveSystems.SocialExpertiseEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialExpertiseGrammar.candidates do
    match SocialExpertiseEvidence.decideCandidate (SocialExpertiseEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialExpertiseEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialExpertiseEvidence.registration sourceHash),
    ("census",SocialExpertiseEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialExpertiseEvidence.closure decisions),
    ("controls",SocialExpertiseEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
