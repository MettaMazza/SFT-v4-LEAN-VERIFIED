import SFT.Chemistry.PolymerPhaseTransitionEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PolymerPhaseTransitionGrammar.candidates do
    match PolymerPhaseTransitionEvidence.decideCandidate (PolymerPhaseTransitionEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PolymerPhaseTransitionEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PolymerPhaseTransitionEvidence.registration sourceHash),
    ("census",PolymerPhaseTransitionEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PolymerPhaseTransitionEvidence.closure decisions),
    ("controls",PolymerPhaseTransitionEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
