import SFT.Chemistry.AdverseOutOfBoundValidationVectorEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AdverseOutOfBoundValidationVectorEntryGrammar.candidates do
    match AdverseOutOfBoundValidationVectorEntryEvidence.decideCandidate (AdverseOutOfBoundValidationVectorEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AdverseOutOfBoundValidationVectorEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AdverseOutOfBoundValidationVectorEntryEvidence.registration sourceHash),
    ("census",AdverseOutOfBoundValidationVectorEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AdverseOutOfBoundValidationVectorEntryEvidence.closure decisions),
    ("controls",AdverseOutOfBoundValidationVectorEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
