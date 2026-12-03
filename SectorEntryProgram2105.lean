import SFT.Physics.HeptaBetaEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in HeptaBetaEntryGrammar.candidates do
    match HeptaBetaEntryEvidence.decideCandidate (HeptaBetaEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match HeptaBetaEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",HeptaBetaEntryEvidence.registration sourceHash),
    ("census",HeptaBetaEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",HeptaBetaEntryEvidence.closure decisions),
    ("controls",HeptaBetaEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
