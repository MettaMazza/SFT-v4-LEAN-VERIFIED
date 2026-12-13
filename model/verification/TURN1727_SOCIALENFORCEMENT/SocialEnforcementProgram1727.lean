import SFT.SocialCollectiveSystems.SocialEnforcementEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialEnforcementGrammar.candidates do
    match SocialEnforcementEvidence.decideCandidate (SocialEnforcementEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialEnforcementEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialEnforcementEvidence.registration sourceHash),
    ("census",SocialEnforcementEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialEnforcementEvidence.closure decisions),
    ("controls",SocialEnforcementEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
