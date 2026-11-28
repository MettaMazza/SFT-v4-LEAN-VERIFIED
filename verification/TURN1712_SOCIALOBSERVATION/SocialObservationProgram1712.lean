import SFT.SocialCollectiveSystems.SocialObservationEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialObservationGrammar.candidates do
    match SocialObservationEvidence.decideCandidate (SocialObservationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialObservationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialObservationEvidence.registration sourceHash),
    ("census",SocialObservationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialObservationEvidence.closure decisions),
    ("controls",SocialObservationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
