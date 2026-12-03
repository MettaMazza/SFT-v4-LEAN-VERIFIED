import SFT.Chemistry.RotationalSpectrumLineEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in RotationalSpectrumLineGrammar.candidates do
    match RotationalSpectrumLineEvidence.decideCandidate (RotationalSpectrumLineEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match RotationalSpectrumLineEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",RotationalSpectrumLineEvidence.registration sourceHash),
    ("census",RotationalSpectrumLineEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",RotationalSpectrumLineEvidence.closure decisions),
    ("controls",RotationalSpectrumLineEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
