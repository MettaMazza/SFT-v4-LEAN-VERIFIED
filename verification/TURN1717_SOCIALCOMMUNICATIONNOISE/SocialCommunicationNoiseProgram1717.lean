import SFT.SocialCollectiveSystems.SocialCommunicationNoiseEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialCommunicationNoiseGrammar.candidates do
    match SocialCommunicationNoiseEvidence.decideCandidate (SocialCommunicationNoiseEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialCommunicationNoiseEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialCommunicationNoiseEvidence.registration sourceHash),
    ("census",SocialCommunicationNoiseEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialCommunicationNoiseEvidence.closure decisions),
    ("controls",SocialCommunicationNoiseEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
