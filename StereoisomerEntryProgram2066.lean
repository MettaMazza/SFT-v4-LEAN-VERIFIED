import SFT.Chemistry.StereoisomerEnumerationEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in StereoisomerEnumerationGrammar.candidates do
    match StereoisomerEnumerationEvidence.decideCandidate (StereoisomerEnumerationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match StereoisomerEnumerationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",StereoisomerEnumerationEvidence.registration sourceHash),
    ("census",StereoisomerEnumerationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",StereoisomerEnumerationEvidence.closure decisions),
    ("controls",StereoisomerEnumerationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
