import SFT.AstronomyCosmology.AstroChemicalEnrichmentEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroChemicalEnrichmentGrammar.candidates do
    match AstroChemicalEnrichmentEvidence.decideCandidate (AstroChemicalEnrichmentEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroChemicalEnrichmentEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroChemicalEnrichmentEvidence.registration sourceHash),
    ("census",AstroChemicalEnrichmentEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroChemicalEnrichmentEvidence.closure decisions),
    ("controls",AstroChemicalEnrichmentEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
