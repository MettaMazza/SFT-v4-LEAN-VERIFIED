import SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in CrossSourceReproducibilityValidationVectorEntryGrammar.candidates do
    match CrossSourceReproducibilityValidationVectorEntryEvidence.decideCandidate (CrossSourceReproducibilityValidationVectorEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match CrossSourceReproducibilityValidationVectorEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",CrossSourceReproducibilityValidationVectorEntryEvidence.registration sourceHash),
    ("census",CrossSourceReproducibilityValidationVectorEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",CrossSourceReproducibilityValidationVectorEntryEvidence.closure decisions),
    ("controls",CrossSourceReproducibilityValidationVectorEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
