import SFT.Chemistry.ConstitutionalIsomerEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ConstitutionalIsomerGrammar.candidates do
    match ConstitutionalIsomerEvidence.decideCandidate (ConstitutionalIsomerEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ConstitutionalIsomerEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ConstitutionalIsomerEvidence.registration sourceHash),
    ("census",ConstitutionalIsomerEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ConstitutionalIsomerEvidence.closure decisions),
    ("controls",ConstitutionalIsomerEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
