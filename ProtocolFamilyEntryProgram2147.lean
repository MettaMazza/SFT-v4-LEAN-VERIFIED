import SFT.EngineeringTranslation.CompleteProtocolFamilyEntryEvidence
open SFT.Host.Canonical SFT.EngineeringTranslation

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render CompleteProtocolFamily.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in CompleteProtocolFamilyEntryGrammar.candidates do
    match CompleteProtocolFamilyEntryEvidence.decideCandidate (CompleteProtocolFamilyEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match CompleteProtocolFamilyEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",CompleteProtocolFamilyEntryEvidence.registration sourceHash),
    ("census",CompleteProtocolFamilyEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",CompleteProtocolFamilyEntryEvidence.closure decisions),
    ("controls",CompleteProtocolFamilyEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
