import SFT.Biology.BoundedEcosystemOrbitEntryEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Biology

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    match BoundedEcosystemOrbit.value with
    | .ok v => SFT.Host.EntryIO.println (render v)
    | .error e => throw (IO.userError e)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in BoundedEcosystemOrbitEntryGrammar.candidates do
    match BoundedEcosystemOrbitEntryEvidence.decideCandidate (BoundedEcosystemOrbitEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match BoundedEcosystemOrbitEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",BoundedEcosystemOrbitEntryEvidence.registration sourceHash),
    ("census",BoundedEcosystemOrbitEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",BoundedEcosystemOrbitEntryEvidence.closure decisions),
    ("controls",BoundedEcosystemOrbitEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
