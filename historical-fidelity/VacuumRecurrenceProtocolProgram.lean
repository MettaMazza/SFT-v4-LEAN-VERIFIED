import SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryEvidence
open SFT.Host.Canonical SFT.EngineeringTranslation

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in VacuumRecurrenceProtocolEntryGrammar.candidates do
    match VacuumRecurrenceProtocolEntryEvidence.decideCandidate (VacuumRecurrenceProtocolEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match VacuumRecurrenceProtocolEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",VacuumRecurrenceProtocolEntryEvidence.registration sourceHash),
    ("census",VacuumRecurrenceProtocolEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",VacuumRecurrenceProtocolEntryEvidence.closure decisions),
    ("controls",VacuumRecurrenceProtocolEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
