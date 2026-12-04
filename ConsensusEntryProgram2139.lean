import SFT.SocialCollectiveSystems.ConsensusPolarizationLockEntryEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render ConsensusPolarizationLock.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ConsensusPolarizationLockEntryGrammar.candidates do
    match ConsensusPolarizationLockEntryEvidence.decideCandidate (ConsensusPolarizationLockEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ConsensusPolarizationLockEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ConsensusPolarizationLockEntryEvidence.registration sourceHash),
    ("census",ConsensusPolarizationLockEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ConsensusPolarizationLockEntryEvidence.closure decisions),
    ("controls",ConsensusPolarizationLockEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
