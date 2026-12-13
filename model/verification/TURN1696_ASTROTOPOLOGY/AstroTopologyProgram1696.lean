import SFT.AstronomyCosmology.AstroTopologyEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroTopologyGrammar.candidates do
    match AstroTopologyEvidence.decideCandidate (AstroTopologyEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroTopologyEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroTopologyEvidence.registration sourceHash),
    ("census",AstroTopologyEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroTopologyEvidence.closure decisions),
    ("controls",AstroTopologyEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
