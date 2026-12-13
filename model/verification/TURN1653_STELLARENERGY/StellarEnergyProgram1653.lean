import SFT.AstronomyCosmology.StellarEnergyEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in StellarEnergyGrammar.candidates do
    match StellarEnergyEvidence.decideCandidate (StellarEnergyEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match StellarEnergyEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",StellarEnergyEvidence.registration sourceHash),
    ("census",StellarEnergyEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",StellarEnergyEvidence.closure decisions),
    ("controls",StellarEnergyEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
