import SFT.AstronomyCosmology.AstroModelObservationEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroModelObservationGrammar.candidates do
    match AstroModelObservationEvidence.decideCandidate (AstroModelObservationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroModelObservationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroModelObservationEvidence.registration sourceHash),
    ("census",AstroModelObservationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroModelObservationEvidence.closure decisions),
    ("controls",AstroModelObservationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
