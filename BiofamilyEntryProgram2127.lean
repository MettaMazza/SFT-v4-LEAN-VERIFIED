import SFT.Biology.PriorMechanismFamilyEntryEvidence
open SFT.Host.Canonical SFT.Biology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PriorMechanismFamilyEntryGrammar.candidates do
    match PriorMechanismFamilyEntryEvidence.decideCandidate (PriorMechanismFamilyEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PriorMechanismFamilyEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PriorMechanismFamilyEntryEvidence.registration sourceHash),
    ("census",PriorMechanismFamilyEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PriorMechanismFamilyEntryEvidence.closure decisions),
    ("controls",PriorMechanismFamilyEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
