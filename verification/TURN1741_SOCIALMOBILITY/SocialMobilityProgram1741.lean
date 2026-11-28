import SFT.SocialCollectiveSystems.SocialMobilityEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialMobilityGrammar.candidates do
    match SocialMobilityEvidence.decideCandidate (SocialMobilityEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialMobilityEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialMobilityEvidence.registration sourceHash),
    ("census",SocialMobilityEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialMobilityEvidence.closure decisions),
    ("controls",SocialMobilityEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
