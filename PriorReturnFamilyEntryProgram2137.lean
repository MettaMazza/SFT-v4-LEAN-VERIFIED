import SFT.AstronomyCosmology.PriorReturnFamilyEntryEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PriorReturnFamilyEntryGrammar.candidates do
    match PriorReturnFamilyEntryEvidence.decideCandidate (PriorReturnFamilyEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PriorReturnFamilyEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PriorReturnFamilyEntryEvidence.registration sourceHash),
    ("census",PriorReturnFamilyEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PriorReturnFamilyEntryEvidence.closure decisions),
    ("controls",PriorReturnFamilyEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
