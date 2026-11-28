import SFT.AstronomyCosmology.AstroTullyFisherEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroTullyFisherGrammar.candidates do
    match AstroTullyFisherEvidence.decideCandidate (AstroTullyFisherEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroTullyFisherEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroTullyFisherEvidence.registration sourceHash),
    ("census",AstroTullyFisherEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroTullyFisherEvidence.closure decisions),
    ("controls",AstroTullyFisherEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
