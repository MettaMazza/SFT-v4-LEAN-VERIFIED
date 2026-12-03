import SFT.Chemistry.ElectroanalyticalResponseEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ElectroanalyticalResponseGrammar.candidates do
    match ElectroanalyticalResponseEvidence.decideCandidate (ElectroanalyticalResponseEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ElectroanalyticalResponseEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ElectroanalyticalResponseEvidence.registration sourceHash),
    ("census",ElectroanalyticalResponseEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ElectroanalyticalResponseEvidence.closure decisions),
    ("controls",ElectroanalyticalResponseEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
