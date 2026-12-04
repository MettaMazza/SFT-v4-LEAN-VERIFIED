import SFT.CrossBranchSynthesis.WaveModeIdentityEntryEvidence
open SFT.Host.Canonical SFT.CrossBranchSynthesis

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render WaveModeIdentity.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in WaveModeIdentityEntryGrammar.candidates do
    match WaveModeIdentityEntryEvidence.decideCandidate (WaveModeIdentityEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match WaveModeIdentityEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",WaveModeIdentityEntryEvidence.registration sourceHash),
    ("census",WaveModeIdentityEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",WaveModeIdentityEntryEvidence.closure decisions),
    ("controls",WaveModeIdentityEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
