import SFT.Medicine.PlaceboFamilyEntryEvidence
open SFT.Host.Canonical SFT.Medicine

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PlaceboFamilyEntryGrammar.candidates do
    match PlaceboFamilyEntryEvidence.decideCandidate (PlaceboFamilyEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PlaceboFamilyEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PlaceboFamilyEntryEvidence.registration sourceHash),
    ("census",PlaceboFamilyEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PlaceboFamilyEntryEvidence.closure decisions),
    ("controls",PlaceboFamilyEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
