import SFT.Chemistry.PolymerMaterialsHandoffEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PolymerMaterialsHandoffGrammar.candidates do
    match PolymerMaterialsHandoffEvidence.decideCandidate (PolymerMaterialsHandoffEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PolymerMaterialsHandoffEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PolymerMaterialsHandoffEvidence.registration sourceHash),
    ("census",PolymerMaterialsHandoffEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PolymerMaterialsHandoffEvidence.closure decisions),
    ("controls",PolymerMaterialsHandoffEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
