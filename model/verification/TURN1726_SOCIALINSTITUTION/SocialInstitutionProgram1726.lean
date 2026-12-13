import SFT.SocialCollectiveSystems.SocialInstitutionEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialInstitutionGrammar.candidates do
    match SocialInstitutionEvidence.decideCandidate (SocialInstitutionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialInstitutionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialInstitutionEvidence.registration sourceHash),
    ("census",SocialInstitutionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialInstitutionEvidence.closure decisions),
    ("controls",SocialInstitutionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
