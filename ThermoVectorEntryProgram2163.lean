import SFT.Chemistry.ThermochemicalValidationVectorEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ThermochemicalValidationVectorEntryGrammar.candidates do
    match ThermochemicalValidationVectorEntryEvidence.decideCandidate (ThermochemicalValidationVectorEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ThermochemicalValidationVectorEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ThermochemicalValidationVectorEntryEvidence.registration sourceHash),
    ("census",ThermochemicalValidationVectorEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ThermochemicalValidationVectorEntryEvidence.closure decisions),
    ("controls",ThermochemicalValidationVectorEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
