import SFT.CrossBranchSynthesis.VacuumDivisorPredictionEntryEvidence
open SFT.Host.Canonical SFT.CrossBranchSynthesis

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render VacuumDivisorPrediction.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in VacuumDivisorPredictionEntryGrammar.candidates do
    match VacuumDivisorPredictionEntryEvidence.decideCandidate (VacuumDivisorPredictionEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match VacuumDivisorPredictionEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",VacuumDivisorPredictionEntryEvidence.registration sourceHash),
    ("census",VacuumDivisorPredictionEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",VacuumDivisorPredictionEntryEvidence.closure decisions),
    ("controls",VacuumDivisorPredictionEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
