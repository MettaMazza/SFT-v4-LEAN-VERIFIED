import SFT.SocialCollectiveSystems.SocialCultureEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialCultureGrammar.candidates do
    match SocialCultureEvidence.decideCandidate (SocialCultureEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialCultureEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialCultureEvidence.registration sourceHash),
    ("census",SocialCultureEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialCultureEvidence.closure decisions),
    ("controls",SocialCultureEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
