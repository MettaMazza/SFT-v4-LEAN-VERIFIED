import SFT.SocialCollectiveSystems.SocialCascadeEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialCascadeGrammar.candidates do
    match SocialCascadeEvidence.decideCandidate (SocialCascadeEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialCascadeEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialCascadeEvidence.registration sourceHash),
    ("census",SocialCascadeEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialCascadeEvidence.closure decisions),
    ("controls",SocialCascadeEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
