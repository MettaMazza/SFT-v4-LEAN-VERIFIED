import SFT.Chemistry.AnalyticalPerformanceBudgetEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AnalyticalPerformanceBudgetGrammar.candidates do
    match AnalyticalPerformanceBudgetEvidence.decideCandidate (AnalyticalPerformanceBudgetEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AnalyticalPerformanceBudgetEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AnalyticalPerformanceBudgetEvidence.registration sourceHash),
    ("census",AnalyticalPerformanceBudgetEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AnalyticalPerformanceBudgetEvidence.closure decisions),
    ("controls",AnalyticalPerformanceBudgetEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
