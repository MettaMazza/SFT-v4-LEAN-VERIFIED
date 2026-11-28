import SFT.SocialCollectiveSystems.SocialInstitutionalChangeEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialInstitutionalChangeGrammar.candidates do
    match SocialInstitutionalChangeEvidence.decideCandidate (SocialInstitutionalChangeEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialInstitutionalChangeEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialInstitutionalChangeEvidence.registration sourceHash),
    ("census",SocialInstitutionalChangeEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialInstitutionalChangeEvidence.closure decisions),
    ("controls",SocialInstitutionalChangeEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
