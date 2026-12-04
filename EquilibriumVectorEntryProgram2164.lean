import SFT.Chemistry.EquilibriumValidationVectorEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in EquilibriumValidationVectorEntryGrammar.candidates do
    match EquilibriumValidationVectorEntryEvidence.decideCandidate (EquilibriumValidationVectorEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match EquilibriumValidationVectorEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",EquilibriumValidationVectorEntryEvidence.registration sourceHash),
    ("census",EquilibriumValidationVectorEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",EquilibriumValidationVectorEntryEvidence.closure decisions),
    ("controls",EquilibriumValidationVectorEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
