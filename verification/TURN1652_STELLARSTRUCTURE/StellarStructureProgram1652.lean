import SFT.AstronomyCosmology.StellarStructureEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in StellarStructureGrammar.candidates do
    match StellarStructureEvidence.decideCandidate (StellarStructureEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match StellarStructureEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",StellarStructureEvidence.registration sourceHash),
    ("census",StellarStructureEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",StellarStructureEvidence.closure decisions),
    ("controls",StellarStructureEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
