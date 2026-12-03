import SFT.Chemistry.DatabaseProvenanceEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in DatabaseProvenanceGrammar.candidates do
    match DatabaseProvenanceEvidence.decideCandidate (DatabaseProvenanceEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match DatabaseProvenanceEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",DatabaseProvenanceEvidence.registration sourceHash),
    ("census",DatabaseProvenanceEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",DatabaseProvenanceEvidence.closure decisions),
    ("controls",DatabaseProvenanceEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
