import SFT.SocialCollectiveSystems.DissipativeCycleEntryEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render DissipativeCycle.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in DissipativeCycleEntryGrammar.candidates do
    match DissipativeCycleEntryEvidence.decideCandidate (DissipativeCycleEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match DissipativeCycleEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",DissipativeCycleEntryEvidence.registration sourceHash),
    ("census",DissipativeCycleEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",DissipativeCycleEntryEvidence.closure decisions),
    ("controls",DissipativeCycleEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
