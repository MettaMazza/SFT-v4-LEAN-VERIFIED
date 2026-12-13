import SFT.SocialCollectiveSystems.SocialCollectiveKnowledgeEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialCollectiveKnowledgeGrammar.candidates do
    match SocialCollectiveKnowledgeEvidence.decideCandidate (SocialCollectiveKnowledgeEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialCollectiveKnowledgeEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialCollectiveKnowledgeEvidence.registration sourceHash),
    ("census",SocialCollectiveKnowledgeEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialCollectiveKnowledgeEvidence.closure decisions),
    ("controls",SocialCollectiveKnowledgeEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
