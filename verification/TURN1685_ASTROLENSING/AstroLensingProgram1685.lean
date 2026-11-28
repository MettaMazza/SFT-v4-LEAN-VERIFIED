import SFT.AstronomyCosmology.AstroLensingEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroLensingGrammar.candidates do
    match AstroLensingEvidence.decideCandidate (AstroLensingEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroLensingEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroLensingEvidence.registration sourceHash),
    ("census",AstroLensingEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroLensingEvidence.closure decisions),
    ("controls",AstroLensingEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
