import SFT.Physics.NewSectorObservationEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in NewSectorObservationGrammar.candidates do
    match NewSectorObservationEvidence.decideCandidate (NewSectorObservationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match NewSectorObservationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",NewSectorObservationEvidence.registration sourceHash),
    ("census",NewSectorObservationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",NewSectorObservationEvidence.closure decisions),
    ("controls",NewSectorObservationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
