import SFT.Physics.PentaBetaEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PentaBetaEntryGrammar.candidates do
    match PentaBetaEntryEvidence.decideCandidate (PentaBetaEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PentaBetaEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PentaBetaEntryEvidence.registration sourceHash),
    ("census",PentaBetaEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PentaBetaEntryEvidence.closure decisions),
    ("controls",PentaBetaEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
