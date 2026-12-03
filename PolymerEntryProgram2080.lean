import SFT.Chemistry.PolymerStepGrowthEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PolymerStepGrowthGrammar.candidates do
    match PolymerStepGrowthEvidence.decideCandidate (PolymerStepGrowthEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PolymerStepGrowthEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PolymerStepGrowthEvidence.registration sourceHash),
    ("census",PolymerStepGrowthEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PolymerStepGrowthEvidence.closure decisions),
    ("controls",PolymerStepGrowthEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
