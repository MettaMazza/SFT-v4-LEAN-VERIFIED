import SFT.Chemistry.OrganicReactionValidationVectorEntryEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in OrganicReactionValidationVectorEntryGrammar.candidates do
    match OrganicReactionValidationVectorEntryEvidence.decideCandidate (OrganicReactionValidationVectorEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match OrganicReactionValidationVectorEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",OrganicReactionValidationVectorEntryEvidence.registration sourceHash),
    ("census",OrganicReactionValidationVectorEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",OrganicReactionValidationVectorEntryEvidence.closure decisions),
    ("controls",OrganicReactionValidationVectorEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
