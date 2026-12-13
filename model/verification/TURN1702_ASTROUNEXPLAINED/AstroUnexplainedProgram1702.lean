import SFT.AstronomyCosmology.AstroUnexplainedEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroUnexplainedGrammar.candidates do
    match AstroUnexplainedEvidence.decideCandidate (AstroUnexplainedEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroUnexplainedEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroUnexplainedEvidence.registration sourceHash),
    ("census",AstroUnexplainedEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroUnexplainedEvidence.closure decisions),
    ("controls",AstroUnexplainedEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
