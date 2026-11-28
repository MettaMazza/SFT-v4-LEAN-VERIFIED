import SFT.AstronomyCosmology.AstroDarkEnergyEvidenceEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroDarkEnergyEvidenceGrammar.candidates do
    match AstroDarkEnergyEvidenceEvidence.decideCandidate (AstroDarkEnergyEvidenceEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroDarkEnergyEvidenceEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroDarkEnergyEvidenceEvidence.registration sourceHash),
    ("census",AstroDarkEnergyEvidenceEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroDarkEnergyEvidenceEvidence.closure decisions),
    ("controls",AstroDarkEnergyEvidenceEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
