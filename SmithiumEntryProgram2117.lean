import SFT.Chemistry.SmithiumSeparationEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SmithiumSeparationEntryGrammar.candidates do
    match SmithiumSeparationEntryEvidence.decideCandidate (SmithiumSeparationEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SmithiumSeparationEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SmithiumSeparationEntryEvidence.registration sourceHash),
    ("census",SmithiumSeparationEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SmithiumSeparationEntryEvidence.closure decisions),
    ("controls",SmithiumSeparationEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
