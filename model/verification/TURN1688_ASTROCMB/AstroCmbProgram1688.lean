import SFT.AstronomyCosmology.AstroCmbEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroCmbGrammar.candidates do
    match AstroCmbEvidence.decideCandidate (AstroCmbEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroCmbEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroCmbEvidence.registration sourceHash),
    ("census",AstroCmbEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroCmbEvidence.closure decisions),
    ("controls",AstroCmbEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
