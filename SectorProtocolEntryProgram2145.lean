import SFT.EngineeringTranslation.SectorDetectionProtocolEntryEvidence
open SFT.Host.Canonical SFT.EngineeringTranslation

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render SectorDetectionProtocol.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SectorDetectionProtocolEntryGrammar.candidates do
    match SectorDetectionProtocolEntryEvidence.decideCandidate (SectorDetectionProtocolEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SectorDetectionProtocolEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SectorDetectionProtocolEntryEvidence.registration sourceHash),
    ("census",SectorDetectionProtocolEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SectorDetectionProtocolEntryEvidence.closure decisions),
    ("controls",SectorDetectionProtocolEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
