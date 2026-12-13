import SFT.Chemistry.NMRRelaxationExchangeEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in NMRRelaxationExchangeGrammar.candidates do
    match NMRRelaxationExchangeEvidence.decideCandidate (NMRRelaxationExchangeEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match NMRRelaxationExchangeEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",NMRRelaxationExchangeEvidence.registration sourceHash),
    ("census",NMRRelaxationExchangeEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",NMRRelaxationExchangeEvidence.closure decisions),
    ("controls",NMRRelaxationExchangeEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
