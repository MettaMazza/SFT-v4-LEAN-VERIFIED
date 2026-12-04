import SFT.Biology.DifferentiationLossCancerEntryEvidence
open SFT.Host.Canonical SFT.Biology

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render DifferentiationLossCancer.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in DifferentiationLossCancerEntryGrammar.candidates do
    match DifferentiationLossCancerEntryEvidence.decideCandidate (DifferentiationLossCancerEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match DifferentiationLossCancerEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",DifferentiationLossCancerEntryEvidence.registration sourceHash),
    ("census",DifferentiationLossCancerEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",DifferentiationLossCancerEntryEvidence.closure decisions),
    ("controls",DifferentiationLossCancerEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
