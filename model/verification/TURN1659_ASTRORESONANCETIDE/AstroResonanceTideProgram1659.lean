import SFT.AstronomyCosmology.AstroResonanceTideEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroResonanceTideGrammar.candidates do
    match AstroResonanceTideEvidence.decideCandidate (AstroResonanceTideEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroResonanceTideEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroResonanceTideEvidence.registration sourceHash),
    ("census",AstroResonanceTideEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroResonanceTideEvidence.closure decisions),
    ("controls",AstroResonanceTideEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
