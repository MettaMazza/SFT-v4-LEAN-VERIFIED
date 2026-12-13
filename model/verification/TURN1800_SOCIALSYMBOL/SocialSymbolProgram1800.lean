import SFT.SocialCollectiveSystems.SocialSymbolEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialSymbolGrammar.candidates do
    match SocialSymbolEvidence.decideCandidate (SocialSymbolEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialSymbolEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialSymbolEvidence.registration sourceHash),
    ("census",SocialSymbolEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialSymbolEvidence.closure decisions),
    ("controls",SocialSymbolEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
