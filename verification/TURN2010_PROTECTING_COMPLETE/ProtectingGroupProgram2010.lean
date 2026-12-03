import SFT.Chemistry.ProtectingGroupEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ProtectingGroupGrammar.candidates do
    match ProtectingGroupEvidence.decideCandidate (ProtectingGroupEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ProtectingGroupEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ProtectingGroupEvidence.registration sourceHash),
    ("census",ProtectingGroupEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ProtectingGroupEvidence.closure decisions),
    ("controls",ProtectingGroupEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
