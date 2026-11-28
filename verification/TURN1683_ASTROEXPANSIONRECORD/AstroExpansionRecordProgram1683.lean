import SFT.AstronomyCosmology.AstroExpansionRecordEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroExpansionRecordGrammar.candidates do
    match AstroExpansionRecordEvidence.decideCandidate (AstroExpansionRecordEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroExpansionRecordEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroExpansionRecordEvidence.registration sourceHash),
    ("census",AstroExpansionRecordEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroExpansionRecordEvidence.closure decisions),
    ("controls",AstroExpansionRecordEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
