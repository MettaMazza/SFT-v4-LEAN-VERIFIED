import SFT.Chemistry.InorganicCoordinationValidationVectorEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in InorganicCoordinationValidationVectorEntryGrammar.candidates do
    match InorganicCoordinationValidationVectorEntryEvidence.decideCandidate (InorganicCoordinationValidationVectorEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match InorganicCoordinationValidationVectorEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",InorganicCoordinationValidationVectorEntryEvidence.registration sourceHash),
    ("census",InorganicCoordinationValidationVectorEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",InorganicCoordinationValidationVectorEntryEvidence.closure decisions),
    ("controls",InorganicCoordinationValidationVectorEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
