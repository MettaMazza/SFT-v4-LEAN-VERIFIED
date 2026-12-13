import SFT.AstronomyCosmology.AstroThermalHistoryEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroThermalHistoryGrammar.candidates do
    match AstroThermalHistoryEvidence.decideCandidate (AstroThermalHistoryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroThermalHistoryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroThermalHistoryEvidence.registration sourceHash),
    ("census",AstroThermalHistoryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroThermalHistoryEvidence.closure decisions),
    ("controls",AstroThermalHistoryEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
