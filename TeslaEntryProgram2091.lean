import SFT.Physics.TeslaResonantTransferEntryEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in TeslaResonantTransferEntryGrammar.candidates do
    match TeslaResonantTransferEntryEvidence.decideCandidate (TeslaResonantTransferEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match TeslaResonantTransferEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",TeslaResonantTransferEntryEvidence.registration sourceHash),
    ("census",TeslaResonantTransferEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",TeslaResonantTransferEntryEvidence.closure decisions),
    ("controls",TeslaResonantTransferEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
