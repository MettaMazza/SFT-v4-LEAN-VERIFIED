import SFT.Chemistry.NMRSpinCouplingEvidence
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in NMRSpinCouplingGrammar.candidates do
    match NMRSpinCouplingEvidence.decideCandidate (NMRSpinCouplingEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match NMRSpinCouplingEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",NMRSpinCouplingEvidence.registration sourceHash),
    ("census",NMRSpinCouplingEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",NMRSpinCouplingEvidence.closure decisions),
    ("controls",NMRSpinCouplingEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
