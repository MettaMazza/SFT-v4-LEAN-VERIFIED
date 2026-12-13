import SFT.AstronomyCosmology.StellarEvolutionEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in StellarEvolutionGrammar.candidates do
    match StellarEvolutionEvidence.decideCandidate (StellarEvolutionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match StellarEvolutionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",StellarEvolutionEvidence.registration sourceHash),
    ("census",StellarEvolutionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",StellarEvolutionEvidence.closure decisions),
    ("controls",StellarEvolutionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
