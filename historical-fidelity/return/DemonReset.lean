import SFT.Physics.LandauerDemonLedgerEvidence
open SFT.Host.Canonical SFT.Physics

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in LandauerDemonLedgerGrammar.candidates do
    match LandauerDemonLedgerEvidence.decideCandidate (LandauerDemonLedgerEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match LandauerDemonLedgerEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",LandauerDemonLedgerEvidence.registration sourceHash),
    ("census",LandauerDemonLedgerEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",LandauerDemonLedgerEvidence.closure decisions),
    ("controls",LandauerDemonLedgerControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
