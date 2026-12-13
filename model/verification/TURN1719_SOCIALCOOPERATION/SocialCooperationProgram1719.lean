import SFT.SocialCollectiveSystems.SocialCooperationEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialCooperationGrammar.candidates do
    match SocialCooperationEvidence.decideCandidate (SocialCooperationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialCooperationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialCooperationEvidence.registration sourceHash),
    ("census",SocialCooperationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialCooperationEvidence.closure decisions),
    ("controls",SocialCooperationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
