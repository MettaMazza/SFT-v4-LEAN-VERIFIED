import SFT.AstronomyCosmology.AstroGalacticDynamicsEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroGalacticDynamicsGrammar.candidates do
    match AstroGalacticDynamicsEvidence.decideCandidate (AstroGalacticDynamicsEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroGalacticDynamicsEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroGalacticDynamicsEvidence.registration sourceHash),
    ("census",AstroGalacticDynamicsEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroGalacticDynamicsEvidence.closure decisions),
    ("controls",AstroGalacticDynamicsEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
