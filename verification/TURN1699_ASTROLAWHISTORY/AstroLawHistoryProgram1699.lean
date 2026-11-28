import SFT.AstronomyCosmology.AstroLawHistoryEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroLawHistoryGrammar.candidates do
    match AstroLawHistoryEvidence.decideCandidate (AstroLawHistoryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroLawHistoryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroLawHistoryEvidence.registration sourceHash),
    ("census",AstroLawHistoryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroLawHistoryEvidence.closure decisions),
    ("controls",AstroLawHistoryEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
