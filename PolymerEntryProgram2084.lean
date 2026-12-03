import SFT.Chemistry.PolymerConformationSizeEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PolymerConformationSizeGrammar.candidates do
    match PolymerConformationSizeEvidence.decideCandidate (PolymerConformationSizeEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PolymerConformationSizeEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PolymerConformationSizeEvidence.registration sourceHash),
    ("census",PolymerConformationSizeEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PolymerConformationSizeEvidence.closure decisions),
    ("controls",PolymerConformationSizeEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
