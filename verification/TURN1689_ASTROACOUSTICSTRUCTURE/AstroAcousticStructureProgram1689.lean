import SFT.AstronomyCosmology.AstroAcousticStructureEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroAcousticStructureGrammar.candidates do
    match AstroAcousticStructureEvidence.decideCandidate (AstroAcousticStructureEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroAcousticStructureEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroAcousticStructureEvidence.registration sourceHash),
    ("census",AstroAcousticStructureEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroAcousticStructureEvidence.closure decisions),
    ("controls",AstroAcousticStructureEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
