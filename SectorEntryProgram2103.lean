import SFT.Physics.HeptaPhenotypeEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in HeptaPhenotypeEntryGrammar.candidates do
    match HeptaPhenotypeEntryEvidence.decideCandidate (HeptaPhenotypeEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match HeptaPhenotypeEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",HeptaPhenotypeEntryEvidence.registration sourceHash),
    ("census",HeptaPhenotypeEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",HeptaPhenotypeEntryEvidence.closure decisions),
    ("controls",HeptaPhenotypeEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
