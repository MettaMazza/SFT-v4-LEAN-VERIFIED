import SFT.Chemistry.PredictionApplicabilityEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PredictionApplicabilityGrammar.candidates do
    match PredictionApplicabilityEvidence.decideCandidate (PredictionApplicabilityEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PredictionApplicabilityEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PredictionApplicabilityEvidence.registration sourceHash),
    ("census",PredictionApplicabilityEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PredictionApplicabilityEvidence.closure decisions),
    ("controls",PredictionApplicabilityEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
