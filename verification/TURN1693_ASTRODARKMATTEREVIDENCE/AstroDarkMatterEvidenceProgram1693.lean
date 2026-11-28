import SFT.AstronomyCosmology.AstroDarkMatterEvidenceEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroDarkMatterEvidenceGrammar.candidates do
    match AstroDarkMatterEvidenceEvidence.decideCandidate (AstroDarkMatterEvidenceEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroDarkMatterEvidenceEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroDarkMatterEvidenceEvidence.registration sourceHash),
    ("census",AstroDarkMatterEvidenceEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroDarkMatterEvidenceEvidence.closure decisions),
    ("controls",AstroDarkMatterEvidenceEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
