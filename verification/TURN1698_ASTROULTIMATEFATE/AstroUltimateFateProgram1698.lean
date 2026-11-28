import SFT.AstronomyCosmology.AstroUltimateFateEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroUltimateFateGrammar.candidates do
    match AstroUltimateFateEvidence.decideCandidate (AstroUltimateFateEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroUltimateFateEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroUltimateFateEvidence.registration sourceHash),
    ("census",AstroUltimateFateEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroUltimateFateEvidence.closure decisions),
    ("controls",AstroUltimateFateEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
