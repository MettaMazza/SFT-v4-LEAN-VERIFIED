import SFT.Physics.VacuumLocalDriveEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in VacuumLocalDriveEntryGrammar.candidates do
    match VacuumLocalDriveEntryEvidence.decideCandidate (VacuumLocalDriveEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match VacuumLocalDriveEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",VacuumLocalDriveEntryEvidence.registration sourceHash),
    ("census",VacuumLocalDriveEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",VacuumLocalDriveEntryEvidence.closure decisions),
    ("controls",VacuumLocalDriveEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
