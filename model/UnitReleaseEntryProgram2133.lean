import SFT.AstronomyCosmology.SolarRadioUnitReleaseEntryEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    let cases : List (String × Int) := [("negative",-3),("zero",0),("one",1),("two",2),("ten",10),("sixteen",16),("thirty_two",32),("false",0),("true",1),("default",10)]
    let values := cases.map fun (name,depth) =>
      let outcome : Value := match SolarRadioUnitRelease.release depth with
        | .error e => .object [("error",.text e)]
        | .ok result => .object [("ok",result)]
      Value.object [("name",.text name),("result",outcome)]
    SFT.Host.EntryIO.println (render (.array values))
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SolarRadioUnitReleaseEntryGrammar.candidates do
    match SolarRadioUnitReleaseEntryEvidence.decideCandidate (SolarRadioUnitReleaseEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SolarRadioUnitReleaseEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",SolarRadioUnitReleaseEntryEvidence.registration sourceHash),
    ("census",SolarRadioUnitReleaseEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SolarRadioUnitReleaseEntryEvidence.closure decisions),
    ("controls",SolarRadioUnitReleaseEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
