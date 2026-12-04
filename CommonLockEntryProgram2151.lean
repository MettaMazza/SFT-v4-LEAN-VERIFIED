import SFT.CrossBranchSynthesis.CommonLockIdentityEntryEvidence
open SFT.Host.Canonical SFT.CrossBranchSynthesis

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render CommonLockIdentity.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in CommonLockIdentityEntryGrammar.candidates do
    match CommonLockIdentityEntryEvidence.decideCandidate (CommonLockIdentityEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match CommonLockIdentityEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",CommonLockIdentityEntryEvidence.registration sourceHash),
    ("census",CommonLockIdentityEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",CommonLockIdentityEntryEvidence.closure decisions),
    ("controls",CommonLockIdentityEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
