import SFT.AstronomyCosmology.AstroCosmicHomogeneityEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroCosmicHomogeneityGrammar.candidates do
    match AstroCosmicHomogeneityEvidence.decideCandidate (AstroCosmicHomogeneityEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroCosmicHomogeneityEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroCosmicHomogeneityEvidence.registration sourceHash),
    ("census",AstroCosmicHomogeneityEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroCosmicHomogeneityEvidence.closure decisions),
    ("controls",AstroCosmicHomogeneityEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
