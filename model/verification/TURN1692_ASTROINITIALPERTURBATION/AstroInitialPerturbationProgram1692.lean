import SFT.AstronomyCosmology.AstroInitialPerturbationEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroInitialPerturbationGrammar.candidates do
    match AstroInitialPerturbationEvidence.decideCandidate (AstroInitialPerturbationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroInitialPerturbationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroInitialPerturbationEvidence.registration sourceHash),
    ("census",AstroInitialPerturbationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroInitialPerturbationEvidence.closure decisions),
    ("controls",AstroInitialPerturbationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
