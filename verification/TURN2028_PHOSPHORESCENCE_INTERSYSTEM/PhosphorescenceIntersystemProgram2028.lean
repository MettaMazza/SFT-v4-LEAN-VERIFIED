import SFT.Chemistry.PhosphorescenceIntersystemEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PhosphorescenceIntersystemGrammar.candidates do
    match PhosphorescenceIntersystemEvidence.decideCandidate (PhosphorescenceIntersystemEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PhosphorescenceIntersystemEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PhosphorescenceIntersystemEvidence.registration sourceHash),
    ("census",PhosphorescenceIntersystemEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PhosphorescenceIntersystemEvidence.closure decisions),
    ("controls",PhosphorescenceIntersystemEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
