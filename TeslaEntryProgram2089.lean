import SFT.Physics.TeslaOddQuarterEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in TeslaOddQuarterEntryGrammar.candidates do
    match TeslaOddQuarterEntryEvidence.decideCandidate (TeslaOddQuarterEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match TeslaOddQuarterEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",TeslaOddQuarterEntryEvidence.registration sourceHash),
    ("census",TeslaOddQuarterEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",TeslaOddQuarterEntryEvidence.closure decisions),
    ("controls",TeslaOddQuarterEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
