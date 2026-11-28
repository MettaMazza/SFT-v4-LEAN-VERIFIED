import SFT.SocialCollectiveSystems.SocialCompetitionEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialCompetitionGrammar.candidates do
    match SocialCompetitionEvidence.decideCandidate (SocialCompetitionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialCompetitionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialCompetitionEvidence.registration sourceHash),
    ("census",SocialCompetitionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialCompetitionEvidence.closure decisions),
    ("controls",SocialCompetitionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
