import SFT.Chemistry.PolymerValidationVectorEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PolymerValidationVectorEntryGrammar.candidates do
    match PolymerValidationVectorEntryEvidence.decideCandidate (PolymerValidationVectorEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PolymerValidationVectorEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PolymerValidationVectorEntryEvidence.registration sourceHash),
    ("census",PolymerValidationVectorEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PolymerValidationVectorEntryEvidence.closure decisions),
    ("controls",PolymerValidationVectorEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
