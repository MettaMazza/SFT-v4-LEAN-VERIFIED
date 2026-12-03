import SFT.Chemistry.ElectronNeutronDiffractionEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ElectronNeutronDiffractionGrammar.candidates do
    match ElectronNeutronDiffractionEvidence.decideCandidate (ElectronNeutronDiffractionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ElectronNeutronDiffractionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ElectronNeutronDiffractionEvidence.registration sourceHash),
    ("census",ElectronNeutronDiffractionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ElectronNeutronDiffractionEvidence.closure decisions),
    ("controls",ElectronNeutronDiffractionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
