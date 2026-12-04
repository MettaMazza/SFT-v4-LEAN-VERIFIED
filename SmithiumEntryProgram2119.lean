import SFT.Chemistry.SmithiumFamilyObservationEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SmithiumFamilyObservationEntryGrammar.candidates do
    match SmithiumFamilyObservationEntryEvidence.decideCandidate (SmithiumFamilyObservationEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SmithiumFamilyObservationEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SmithiumFamilyObservationEntryEvidence.registration sourceHash),
    ("census",SmithiumFamilyObservationEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SmithiumFamilyObservationEntryEvidence.closure decisions),
    ("controls",SmithiumFamilyObservationEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
