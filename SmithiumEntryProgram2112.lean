import SFT.Chemistry.SmithiumSynthesisEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SmithiumSynthesisEntryGrammar.candidates do
    match SmithiumSynthesisEntryEvidence.decideCandidate (SmithiumSynthesisEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SmithiumSynthesisEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",SmithiumSynthesisEntryEvidence.registration sourceHash),
    ("census",SmithiumSynthesisEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SmithiumSynthesisEntryEvidence.closure decisions),
    ("controls",SmithiumSynthesisEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
