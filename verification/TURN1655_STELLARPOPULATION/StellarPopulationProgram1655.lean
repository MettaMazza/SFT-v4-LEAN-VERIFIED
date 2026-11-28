import SFT.AstronomyCosmology.StellarPopulationEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in StellarPopulationGrammar.candidates do
    match StellarPopulationEvidence.decideCandidate (StellarPopulationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match StellarPopulationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",StellarPopulationEvidence.registration sourceHash),
    ("census",StellarPopulationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",StellarPopulationEvidence.closure decisions),
    ("controls",StellarPopulationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
