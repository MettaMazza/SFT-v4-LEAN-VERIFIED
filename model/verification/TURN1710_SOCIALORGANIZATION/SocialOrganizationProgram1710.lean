import SFT.SocialCollectiveSystems.SocialOrganizationEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialOrganizationGrammar.candidates do
    match SocialOrganizationEvidence.decideCandidate (SocialOrganizationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialOrganizationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialOrganizationEvidence.registration sourceHash),
    ("census",SocialOrganizationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialOrganizationEvidence.closure decisions),
    ("controls",SocialOrganizationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
