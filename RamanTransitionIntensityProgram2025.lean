import SFT.Chemistry.RamanTransitionIntensityEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in RamanTransitionIntensityGrammar.candidates do
    match RamanTransitionIntensityEvidence.decideCandidate (RamanTransitionIntensityEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match RamanTransitionIntensityEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",RamanTransitionIntensityEvidence.registration sourceHash),
    ("census",RamanTransitionIntensityEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",RamanTransitionIntensityEvidence.closure decisions),
    ("controls",RamanTransitionIntensityEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
