import SFT.Chemistry.RadicalNetworkEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in RadicalNetworkGrammar.candidates do
    match RadicalNetworkEvidence.decideCandidate (RadicalNetworkEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match RadicalNetworkEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",RadicalNetworkEvidence.registration sourceHash),
    ("census",RadicalNetworkEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",RadicalNetworkEvidence.closure decisions),
    ("controls",RadicalNetworkEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
