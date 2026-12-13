import SFT.SocialCollectiveSystems.SocialProductionEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialProductionGrammar.candidates do
    match SocialProductionEvidence.decideCandidate (SocialProductionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialProductionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialProductionEvidence.registration sourceHash),
    ("census",SocialProductionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialProductionEvidence.closure decisions),
    ("controls",SocialProductionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
