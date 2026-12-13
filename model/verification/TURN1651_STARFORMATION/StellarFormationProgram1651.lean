import SFT.AstronomyCosmology.StellarFormationEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in StellarFormationGrammar.candidates do
    match StellarFormationEvidence.decideCandidate (StellarFormationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match StellarFormationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",StellarFormationEvidence.registration sourceHash),
    ("census",StellarFormationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",StellarFormationEvidence.closure decisions),
    ("controls",StellarFormationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
