import SFT.CrossBranchSynthesis.SecondHarmonicIdentityEntryEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.CrossBranchSynthesis

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    SFT.Host.EntryIO.println (render SecondHarmonicIdentity.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SecondHarmonicIdentityEntryGrammar.candidates do
    match SecondHarmonicIdentityEntryEvidence.decideCandidate (SecondHarmonicIdentityEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SecondHarmonicIdentityEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",SecondHarmonicIdentityEntryEvidence.registration sourceHash),
    ("census",SecondHarmonicIdentityEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SecondHarmonicIdentityEntryEvidence.closure decisions),
    ("controls",SecondHarmonicIdentityEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
