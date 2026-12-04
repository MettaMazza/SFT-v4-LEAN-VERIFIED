import SFT.CrossBranchSynthesis.CommonDescentIdentityEntryEvidence
open SFT.Host.Canonical SFT.CrossBranchSynthesis

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render CommonDescentIdentity.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in CommonDescentIdentityEntryGrammar.candidates do
    match CommonDescentIdentityEntryEvidence.decideCandidate (CommonDescentIdentityEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match CommonDescentIdentityEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",CommonDescentIdentityEntryEvidence.registration sourceHash),
    ("census",CommonDescentIdentityEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",CommonDescentIdentityEntryEvidence.closure decisions),
    ("controls",CommonDescentIdentityEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
