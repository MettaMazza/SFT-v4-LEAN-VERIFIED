import SFT.Chemistry.InfraredLineIntensityEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in InfraredLineIntensityGrammar.candidates do
    match InfraredLineIntensityEvidence.decideCandidate (InfraredLineIntensityEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match InfraredLineIntensityEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",InfraredLineIntensityEvidence.registration sourceHash),
    ("census",InfraredLineIntensityEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",InfraredLineIntensityEvidence.closure decisions),
    ("controls",InfraredLineIntensityEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
