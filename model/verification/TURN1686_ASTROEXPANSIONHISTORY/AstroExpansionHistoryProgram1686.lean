import SFT.AstronomyCosmology.AstroExpansionHistoryEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroExpansionHistoryGrammar.candidates do
    match AstroExpansionHistoryEvidence.decideCandidate (AstroExpansionHistoryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroExpansionHistoryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroExpansionHistoryEvidence.registration sourceHash),
    ("census",AstroExpansionHistoryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroExpansionHistoryEvidence.closure decisions),
    ("controls",AstroExpansionHistoryEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
