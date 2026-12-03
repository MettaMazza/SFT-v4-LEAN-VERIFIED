import SFT.Chemistry.MolecularSimilarityEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in MolecularSimilarityGrammar.candidates do
    match MolecularSimilarityEvidence.decideCandidate (MolecularSimilarityEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match MolecularSimilarityEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",MolecularSimilarityEvidence.registration sourceHash),
    ("census",MolecularSimilarityEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",MolecularSimilarityEvidence.closure decisions),
    ("controls",MolecularSimilarityEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
