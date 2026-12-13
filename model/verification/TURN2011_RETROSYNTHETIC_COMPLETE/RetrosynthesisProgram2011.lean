import SFT.Chemistry.RetrosynthesisEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in RetrosynthesisGrammar.candidates do
    match RetrosynthesisEvidence.decideCandidate (RetrosynthesisEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match RetrosynthesisEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",RetrosynthesisEvidence.registration sourceHash),
    ("census",RetrosynthesisEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",RetrosynthesisEvidence.closure decisions),
    ("controls",RetrosynthesisEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
