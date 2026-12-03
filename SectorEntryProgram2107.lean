import SFT.Physics.NoExtraBoundaryEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in NoExtraBoundaryEntryGrammar.candidates do
    match NoExtraBoundaryEntryEvidence.decideCandidate (NoExtraBoundaryEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match NoExtraBoundaryEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",NoExtraBoundaryEntryEvidence.registration sourceHash),
    ("census",NoExtraBoundaryEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",NoExtraBoundaryEntryEvidence.closure decisions),
    ("controls",NoExtraBoundaryEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
