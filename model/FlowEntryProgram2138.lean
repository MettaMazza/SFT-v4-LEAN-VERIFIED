import SFT.SocialCollectiveSystems.PreferentialFlowEntryEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    let cases : List (String × Int) := [("negative",-3),("zero",0),("one",1),("two",2),("seven",7),("sixteen",16),("thirty_two",32),("false",0),("true",1),("default",7)]
    SFT.Host.EntryIO.println (render (.array (cases.map fun (name,depth) => Value.object [("name",.text name),("result",PreferentialFlow.record depth)])))
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PreferentialFlowEntryGrammar.candidates do
    match PreferentialFlowEntryEvidence.decideCandidate (PreferentialFlowEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PreferentialFlowEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",PreferentialFlowEntryEvidence.registration sourceHash),
    ("census",PreferentialFlowEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PreferentialFlowEntryEvidence.closure decisions),
    ("controls",PreferentialFlowEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
