import SFT.AstronomyCosmology.AstroGalacticStructureEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroGalacticStructureGrammar.candidates do
    match AstroGalacticStructureEvidence.decideCandidate (AstroGalacticStructureEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroGalacticStructureEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroGalacticStructureEvidence.registration sourceHash),
    ("census",AstroGalacticStructureEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroGalacticStructureEvidence.closure decisions),
    ("controls",AstroGalacticStructureEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
