import SFT.Chemistry.ElectrochemicalStorageHandoffEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ElectrochemicalStorageHandoffGrammar.candidates do
    match ElectrochemicalStorageHandoffEvidence.decideCandidate (ElectrochemicalStorageHandoffEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ElectrochemicalStorageHandoffEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ElectrochemicalStorageHandoffEvidence.registration sourceHash),
    ("census",ElectrochemicalStorageHandoffEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ElectrochemicalStorageHandoffEvidence.closure decisions),
    ("controls",ElectrochemicalStorageHandoffEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
