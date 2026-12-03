import SFT.Chemistry.ChemicalAlgorithmCorrespondenceEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ChemicalAlgorithmCorrespondenceGrammar.candidates do
    match ChemicalAlgorithmCorrespondenceEvidence.decideCandidate (ChemicalAlgorithmCorrespondenceEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ChemicalAlgorithmCorrespondenceEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ChemicalAlgorithmCorrespondenceEvidence.registration sourceHash),
    ("census",ChemicalAlgorithmCorrespondenceEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ChemicalAlgorithmCorrespondenceEvidence.closure decisions),
    ("controls",ChemicalAlgorithmCorrespondenceEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
