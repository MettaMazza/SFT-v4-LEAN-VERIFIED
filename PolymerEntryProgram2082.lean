import SFT.Chemistry.PolymerArchitectureEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PolymerArchitectureGrammar.candidates do
    match PolymerArchitectureEvidence.decideCandidate (PolymerArchitectureEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PolymerArchitectureEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PolymerArchitectureEvidence.registration sourceHash),
    ("census",PolymerArchitectureEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PolymerArchitectureEvidence.closure decisions),
    ("controls",PolymerArchitectureEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
