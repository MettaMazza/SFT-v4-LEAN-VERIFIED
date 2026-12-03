import SFT.Chemistry.PolymerGelationEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PolymerGelationGrammar.candidates do
    match PolymerGelationEvidence.decideCandidate (PolymerGelationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PolymerGelationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PolymerGelationEvidence.registration sourceHash),
    ("census",PolymerGelationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PolymerGelationEvidence.closure decisions),
    ("controls",PolymerGelationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
