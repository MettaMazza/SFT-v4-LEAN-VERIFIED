import SFT.AstronomyCosmology.AstroClusterLargeEnvironmentEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroClusterLargeEnvironmentGrammar.candidates do
    match AstroClusterLargeEnvironmentEvidence.decideCandidate (AstroClusterLargeEnvironmentEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroClusterLargeEnvironmentEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroClusterLargeEnvironmentEvidence.registration sourceHash),
    ("census",AstroClusterLargeEnvironmentEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroClusterLargeEnvironmentEvidence.closure decisions),
    ("controls",AstroClusterLargeEnvironmentEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
