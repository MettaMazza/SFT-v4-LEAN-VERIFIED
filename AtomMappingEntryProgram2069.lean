import SFT.Chemistry.AtomMappingBalanceEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AtomMappingBalanceGrammar.candidates do
    match AtomMappingBalanceEvidence.decideCandidate (AtomMappingBalanceEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AtomMappingBalanceEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AtomMappingBalanceEvidence.registration sourceHash),
    ("census",AtomMappingBalanceEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AtomMappingBalanceEvidence.closure decisions),
    ("controls",AtomMappingBalanceEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
