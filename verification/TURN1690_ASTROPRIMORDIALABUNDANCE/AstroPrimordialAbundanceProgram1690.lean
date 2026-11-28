import SFT.AstronomyCosmology.AstroPrimordialAbundanceEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroPrimordialAbundanceGrammar.candidates do
    match AstroPrimordialAbundanceEvidence.decideCandidate (AstroPrimordialAbundanceEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroPrimordialAbundanceEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroPrimordialAbundanceEvidence.registration sourceHash),
    ("census",AstroPrimordialAbundanceEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroPrimordialAbundanceEvidence.closure decisions),
    ("controls",AstroPrimordialAbundanceEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
