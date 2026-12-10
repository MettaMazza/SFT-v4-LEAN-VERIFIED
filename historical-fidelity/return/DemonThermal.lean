import SFT.Physics.LandauerValidationEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in LandauerValidationGrammar.candidates do
    match LandauerValidationEvidence.decideCandidate (LandauerValidationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match LandauerValidationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",LandauerValidationEvidence.registration sourceHash),
    ("census",LandauerValidationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",LandauerValidationEvidence.closure decisions),
    ("controls",LandauerValidationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
