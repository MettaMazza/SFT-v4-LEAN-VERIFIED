import SFT.Consciousness.IdentityContinuityEvidence
open SFT.Host.Canonical SFT.Consciousness

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in IdentityContinuityGrammar.candidates do
    match IdentityContinuityEvidence.decideCandidate (IdentityContinuityEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match IdentityContinuityEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",IdentityContinuityEvidence.registration sourceHash),
    ("census",IdentityContinuityEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",IdentityContinuityEvidence.closure decisions),
    ("controls",IdentityContinuityEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
