import SFT.SocialCollectiveSystems.SocialBargainingEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SocialBargainingGrammar.candidates do
    match SocialBargainingEvidence.decideCandidate (SocialBargainingEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SocialBargainingEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SocialBargainingEvidence.registration sourceHash),
    ("census",SocialBargainingEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SocialBargainingEvidence.closure decisions),
    ("controls",SocialBargainingEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
