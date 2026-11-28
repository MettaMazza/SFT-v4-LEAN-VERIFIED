import SFT.AstronomyCosmology.AstroDistanceLadderEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroDistanceLadderGrammar.candidates do
    match AstroDistanceLadderEvidence.decideCandidate (AstroDistanceLadderEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroDistanceLadderEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroDistanceLadderEvidence.registration sourceHash),
    ("census",AstroDistanceLadderEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroDistanceLadderEvidence.closure decisions),
    ("controls",AstroDistanceLadderEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
