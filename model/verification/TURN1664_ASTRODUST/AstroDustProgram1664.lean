import SFT.AstronomyCosmology.AstroDustEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroDustGrammar.candidates do
    match AstroDustEvidence.decideCandidate (AstroDustEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroDustEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroDustEvidence.registration sourceHash),
    ("census",AstroDustEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroDustEvidence.closure decisions),
    ("controls",AstroDustEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
