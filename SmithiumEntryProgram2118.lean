import SFT.Chemistry.SmithiumJointDetectionEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SmithiumJointDetectionEntryGrammar.candidates do
    match SmithiumJointDetectionEntryEvidence.decideCandidate (SmithiumJointDetectionEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SmithiumJointDetectionEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SmithiumJointDetectionEntryEvidence.registration sourceHash),
    ("census",SmithiumJointDetectionEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SmithiumJointDetectionEntryEvidence.closure decisions),
    ("controls",SmithiumJointDetectionEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
