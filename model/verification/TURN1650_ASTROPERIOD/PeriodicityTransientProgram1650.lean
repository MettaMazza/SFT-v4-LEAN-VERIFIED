import SFT.AstronomyCosmology.PeriodicityTransientEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PeriodicityTransientGrammar.candidates do
    match PeriodicityTransientEvidence.decideCandidate (PeriodicityTransientEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PeriodicityTransientEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PeriodicityTransientEvidence.registration sourceHash),
    ("census",PeriodicityTransientEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PeriodicityTransientEvidence.closure decisions),
    ("controls",PeriodicityTransientEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
