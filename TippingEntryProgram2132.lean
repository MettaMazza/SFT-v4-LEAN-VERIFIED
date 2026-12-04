import SFT.EarthEnvironment.TippingFoldLockEntryEvidence
open SFT.Host.Canonical SFT.EarthEnvironment

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render TippingFoldLock.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in TippingFoldLockEntryGrammar.candidates do
    match TippingFoldLockEntryEvidence.decideCandidate (TippingFoldLockEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match TippingFoldLockEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",TippingFoldLockEntryEvidence.registration sourceHash),
    ("census",TippingFoldLockEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",TippingFoldLockEntryEvidence.closure decisions),
    ("controls",TippingFoldLockEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
