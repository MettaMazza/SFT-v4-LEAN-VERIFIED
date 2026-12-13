import SFT.SocialCollectiveSystems.SocialConflictEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialConflictGrammar.candidates do
    match SocialConflictEvidence.decideCandidate (SocialConflictEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialConflictEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialConflictEvidence.registration sourceHash),
    ("census",SocialConflictEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialConflictEvidence.closure decisions),
    ("controls",SocialConflictEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
