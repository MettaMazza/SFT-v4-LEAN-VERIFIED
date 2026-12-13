import SFT.SocialCollectiveSystems.SocialSharedRecordEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialSharedRecordGrammar.candidates do
    match SocialSharedRecordEvidence.decideCandidate (SocialSharedRecordEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialSharedRecordEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialSharedRecordEvidence.registration sourceHash),
    ("census",SocialSharedRecordEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialSharedRecordEvidence.closure decisions),
    ("controls",SocialSharedRecordEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
