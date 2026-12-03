import SFT.Chemistry.ElectrophoreticMobilitySeparationEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ElectrophoreticMobilitySeparationGrammar.candidates do
    match ElectrophoreticMobilitySeparationEvidence.decideCandidate (ElectrophoreticMobilitySeparationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ElectrophoreticMobilitySeparationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ElectrophoreticMobilitySeparationEvidence.registration sourceHash),
    ("census",ElectrophoreticMobilitySeparationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ElectrophoreticMobilitySeparationEvidence.closure decisions),
    ("controls",ElectrophoreticMobilitySeparationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
