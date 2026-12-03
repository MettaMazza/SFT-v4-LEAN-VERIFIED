import SFT.Chemistry.DoubleLayerOrganizationEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in DoubleLayerOrganizationGrammar.candidates do
    match DoubleLayerOrganizationEvidence.decideCandidate (DoubleLayerOrganizationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match DoubleLayerOrganizationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",DoubleLayerOrganizationEvidence.registration sourceHash),
    ("census",DoubleLayerOrganizationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",DoubleLayerOrganizationEvidence.closure decisions),
    ("controls",DoubleLayerOrganizationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
