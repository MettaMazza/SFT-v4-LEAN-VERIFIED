import SFT.Physics.VacuumRecurrenceWorkEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in VacuumRecurrenceWorkEntryGrammar.candidates do
    match VacuumRecurrenceWorkEntryEvidence.decideCandidate (VacuumRecurrenceWorkEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match VacuumRecurrenceWorkEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",VacuumRecurrenceWorkEntryEvidence.registration sourceHash),
    ("census",VacuumRecurrenceWorkEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",VacuumRecurrenceWorkEntryEvidence.closure decisions),
    ("controls",VacuumRecurrenceWorkEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
