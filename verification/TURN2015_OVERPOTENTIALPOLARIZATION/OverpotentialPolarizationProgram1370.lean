import SFT.Chemistry.OverpotentialPolarizationEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in OverpotentialPolarizationGrammar.candidates do
    match OverpotentialPolarizationEvidence.decideCandidate (OverpotentialPolarizationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match OverpotentialPolarizationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",OverpotentialPolarizationEvidence.registration sourceHash),
    ("census",OverpotentialPolarizationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",OverpotentialPolarizationEvidence.closure decisions),
    ("controls",OverpotentialPolarizationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
