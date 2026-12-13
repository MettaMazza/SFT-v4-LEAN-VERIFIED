import SFT.AstronomyCosmology.AstroBlackHoleEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroBlackHoleGrammar.candidates do
    match AstroBlackHoleEvidence.decideCandidate (AstroBlackHoleEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroBlackHoleEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroBlackHoleEvidence.registration sourceHash),
    ("census",AstroBlackHoleEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroBlackHoleEvidence.closure decisions),
    ("controls",AstroBlackHoleEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
