import SFT.AstronomyCosmology.StellarEndpointEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in StellarEndpointGrammar.candidates do
    match StellarEndpointEvidence.decideCandidate (StellarEndpointEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match StellarEndpointEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",StellarEndpointEvidence.registration sourceHash),
    ("census",StellarEndpointEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",StellarEndpointEvidence.closure decisions),
    ("controls",StellarEndpointEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
