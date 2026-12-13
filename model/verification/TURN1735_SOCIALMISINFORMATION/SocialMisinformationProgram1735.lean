import SFT.SocialCollectiveSystems.SocialMisinformationEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialMisinformationGrammar.candidates do
    match SocialMisinformationEvidence.decideCandidate (SocialMisinformationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialMisinformationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialMisinformationEvidence.registration sourceHash),
    ("census",SocialMisinformationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialMisinformationEvidence.closure decisions),
    ("controls",SocialMisinformationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
