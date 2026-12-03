import SFT.Computation.ConventionalTranslationEvidence
open SFT.Host.Canonical SFT.Computation

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ConventionalTranslationGrammar.candidates do
    match ConventionalTranslationEvidence.decideCandidate (ConventionalTranslationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ConventionalTranslationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ConventionalTranslationEvidence.registration sourceHash),
    ("census",ConventionalTranslationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ConventionalTranslationEvidence.closure decisions),
    ("controls",ConventionalTranslationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
