import SFT.Physics.VacuumPositiveFloorEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in VacuumPositiveFloorEntryGrammar.candidates do
    match VacuumPositiveFloorEntryEvidence.decideCandidate (VacuumPositiveFloorEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match VacuumPositiveFloorEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",VacuumPositiveFloorEntryEvidence.registration sourceHash),
    ("census",VacuumPositiveFloorEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",VacuumPositiveFloorEntryEvidence.closure decisions),
    ("controls",VacuumPositiveFloorEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
