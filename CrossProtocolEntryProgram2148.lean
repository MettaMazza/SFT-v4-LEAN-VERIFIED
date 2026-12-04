import SFT.EngineeringTranslation.ConsciousnessPlaceboProtocolEntryEvidence
open SFT.Host.Canonical SFT.EngineeringTranslation

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render ConsciousnessPlaceboProtocol.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ConsciousnessPlaceboProtocolEntryGrammar.candidates do
    match ConsciousnessPlaceboProtocolEntryEvidence.decideCandidate (ConsciousnessPlaceboProtocolEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ConsciousnessPlaceboProtocolEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ConsciousnessPlaceboProtocolEntryEvidence.registration sourceHash),
    ("census",ConsciousnessPlaceboProtocolEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ConsciousnessPlaceboProtocolEntryEvidence.closure decisions),
    ("controls",ConsciousnessPlaceboProtocolEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
