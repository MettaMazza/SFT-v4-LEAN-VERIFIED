import SFT.Physics.TeslaCommonModesEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in TeslaCommonModesEntryGrammar.candidates do
    match TeslaCommonModesEntryEvidence.decideCandidate (TeslaCommonModesEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match TeslaCommonModesEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",TeslaCommonModesEntryEvidence.registration sourceHash),
    ("census",TeslaCommonModesEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",TeslaCommonModesEntryEvidence.closure decisions),
    ("controls",TeslaCommonModesEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
