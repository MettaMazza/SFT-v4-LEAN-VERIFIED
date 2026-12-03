import SFT.Physics.PentaPhenotypeEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PentaPhenotypeEntryGrammar.candidates do
    match PentaPhenotypeEntryEvidence.decideCandidate (PentaPhenotypeEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PentaPhenotypeEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PentaPhenotypeEntryEvidence.registration sourceHash),
    ("census",PentaPhenotypeEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PentaPhenotypeEntryEvidence.closure decisions),
    ("controls",PentaPhenotypeEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
