import SFT.Physics.TeslaFamilyObservationEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in TeslaFamilyObservationGrammar.candidates do
    match TeslaFamilyObservationEvidence.decideCandidate (TeslaFamilyObservationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match TeslaFamilyObservationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",TeslaFamilyObservationEvidence.registration sourceHash),
    ("census",TeslaFamilyObservationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",TeslaFamilyObservationEvidence.closure decisions),
    ("controls",TeslaFamilyObservationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
