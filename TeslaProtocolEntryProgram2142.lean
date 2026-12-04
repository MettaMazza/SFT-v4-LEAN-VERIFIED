import SFT.EngineeringTranslation.TeslaResonantProtocolEntryEvidence
open SFT.Host.Canonical SFT.EngineeringTranslation

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render TeslaResonantProtocol.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in TeslaResonantProtocolEntryGrammar.candidates do
    match TeslaResonantProtocolEntryEvidence.decideCandidate (TeslaResonantProtocolEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match TeslaResonantProtocolEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",TeslaResonantProtocolEntryEvidence.registration sourceHash),
    ("census",TeslaResonantProtocolEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",TeslaResonantProtocolEntryEvidence.closure decisions),
    ("controls",TeslaResonantProtocolEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
