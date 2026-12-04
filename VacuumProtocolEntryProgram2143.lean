import SFT.EngineeringTranslation.VacuumInertiaProtocolEntryEvidence
open SFT.Host.Canonical SFT.EngineeringTranslation

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render VacuumInertiaProtocol.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in VacuumInertiaProtocolEntryGrammar.candidates do
    match VacuumInertiaProtocolEntryEvidence.decideCandidate (VacuumInertiaProtocolEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match VacuumInertiaProtocolEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",VacuumInertiaProtocolEntryEvidence.registration sourceHash),
    ("census",VacuumInertiaProtocolEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",VacuumInertiaProtocolEntryEvidence.closure decisions),
    ("controls",VacuumInertiaProtocolEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
