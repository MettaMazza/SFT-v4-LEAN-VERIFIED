import SFT.EngineeringTranslation.CompleteProtocolFamilyEntryEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.EngineeringTranslation

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    SFT.Host.EntryIO.println (render CompleteProtocolFamily.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in CompleteProtocolFamilyEntryGrammar.candidates do
    match CompleteProtocolFamilyEntryEvidence.decideCandidate (CompleteProtocolFamilyEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match CompleteProtocolFamilyEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",CompleteProtocolFamilyEntryEvidence.registration sourceHash),
    ("census",CompleteProtocolFamilyEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",CompleteProtocolFamilyEntryEvidence.closure decisions),
    ("controls",CompleteProtocolFamilyEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
