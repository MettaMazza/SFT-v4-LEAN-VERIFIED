import SFT.Physics.VacuumFamilyObservationEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in VacuumFamilyObservationGrammar.candidates do
    match VacuumFamilyObservationEvidence.decideCandidate (VacuumFamilyObservationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match VacuumFamilyObservationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",VacuumFamilyObservationEvidence.registration sourceHash),
    ("census",VacuumFamilyObservationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",VacuumFamilyObservationEvidence.closure decisions),
    ("controls",VacuumFamilyObservationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
