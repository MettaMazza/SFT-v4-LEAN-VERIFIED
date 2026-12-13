import SFT.AstronomyCosmology.AstroTransientEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroTransientGrammar.candidates do
    match AstroTransientEvidence.decideCandidate (AstroTransientEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroTransientEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroTransientEvidence.registration sourceHash),
    ("census",AstroTransientEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroTransientEvidence.closure decisions),
    ("controls",AstroTransientEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
