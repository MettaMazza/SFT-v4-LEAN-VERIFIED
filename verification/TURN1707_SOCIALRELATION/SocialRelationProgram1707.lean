import SFT.SocialCollectiveSystems.SocialRelationEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialRelationGrammar.candidates do
    match SocialRelationEvidence.decideCandidate (SocialRelationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialRelationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialRelationEvidence.registration sourceHash),
    ("census",SocialRelationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialRelationEvidence.closure decisions),
    ("controls",SocialRelationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
