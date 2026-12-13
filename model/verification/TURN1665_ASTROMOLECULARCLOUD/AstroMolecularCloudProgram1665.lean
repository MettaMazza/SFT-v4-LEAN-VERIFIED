import SFT.AstronomyCosmology.AstroMolecularCloudEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in AstroMolecularCloudGrammar.candidates do
    match AstroMolecularCloudEvidence.decideCandidate (AstroMolecularCloudEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match AstroMolecularCloudEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",AstroMolecularCloudEvidence.registration sourceHash),
    ("census",AstroMolecularCloudEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",AstroMolecularCloudEvidence.closure decisions),
    ("controls",AstroMolecularCloudEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
