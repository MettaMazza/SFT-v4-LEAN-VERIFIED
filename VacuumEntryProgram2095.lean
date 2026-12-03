import SFT.Physics.VacuumCovariationEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in VacuumCovariationEntryGrammar.candidates do
    match VacuumCovariationEntryEvidence.decideCandidate (VacuumCovariationEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match VacuumCovariationEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",VacuumCovariationEntryEvidence.registration sourceHash),
    ("census",VacuumCovariationEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",VacuumCovariationEntryEvidence.closure decisions),
    ("controls",VacuumCovariationEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
