import SFT.SocialCollectiveSystems.SocialGatekeepingEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialGatekeepingGrammar.candidates do
    match SocialGatekeepingEvidence.decideCandidate (SocialGatekeepingEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialGatekeepingEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialGatekeepingEvidence.registration sourceHash),
    ("census",SocialGatekeepingEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialGatekeepingEvidence.closure decisions),
    ("controls",SocialGatekeepingEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
