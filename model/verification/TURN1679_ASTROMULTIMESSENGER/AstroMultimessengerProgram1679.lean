import SFT.AstronomyCosmology.AstroMultimessengerEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroMultimessengerGrammar.candidates do
    match AstroMultimessengerEvidence.decideCandidate (AstroMultimessengerEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroMultimessengerEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroMultimessengerEvidence.registration sourceHash),
    ("census",AstroMultimessengerEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroMultimessengerEvidence.closure decisions),
    ("controls",AstroMultimessengerEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
