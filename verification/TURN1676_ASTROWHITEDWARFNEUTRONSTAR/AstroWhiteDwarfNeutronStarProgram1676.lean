import SFT.AstronomyCosmology.AstroWhiteDwarfNeutronStarEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroWhiteDwarfNeutronStarGrammar.candidates do
    match AstroWhiteDwarfNeutronStarEvidence.decideCandidate (AstroWhiteDwarfNeutronStarEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroWhiteDwarfNeutronStarEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroWhiteDwarfNeutronStarEvidence.registration sourceHash),
    ("census",AstroWhiteDwarfNeutronStarEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroWhiteDwarfNeutronStarEvidence.closure decisions),
    ("controls",AstroWhiteDwarfNeutronStarEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
