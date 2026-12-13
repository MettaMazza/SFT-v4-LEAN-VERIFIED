import SFT.Biology.SomaticGermlineOrbitEntryEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Biology

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    let cases : List (Int × Int × Bool × Bool) := [(0, 3, true, false), (1, 3, true, false), (0, 3, false, false), (-1, 3, false, false), (1, 0, false, true), (1, 1, false, true), (1, -3, false, false), (1, 0, false, false), (1, 1, false, false), (1, 2, false, false), (1, 4, false, false), (1, 3, false, false), (1, 5, false, false), (1, 7, false, false), (1, 9, false, false), (1, 11, false, false), (1, 13, false, false), (1, 15, false, false), (2, 3, false, false), (2, 5, false, false), (2, 7, false, false), (2, 9, false, false), (2, 11, false, false), (2, 13, false, false), (2, 15, false, false), (3, 3, false, false), (3, 5, false, false), (3, 7, false, false), (3, 9, false, false), (3, 11, false, false), (3, 13, false, false), (3, 15, false, false), (4, 3, false, false), (4, 5, false, false), (4, 7, false, false), (4, 9, false, false), (4, 11, false, false), (4, 13, false, false), (4, 15, false, false), (5, 3, false, false), (5, 5, false, false), (5, 7, false, false), (5, 9, false, false), (5, 11, false, false), (5, 13, false, false), (5, 15, false, false), (6, 3, false, false), (6, 5, false, false), (6, 7, false, false), (6, 9, false, false), (6, 11, false, false), (6, 13, false, false), (6, 15, false, false), (7, 3, false, false), (7, 5, false, false), (7, 7, false, false), (7, 9, false, false), (7, 11, false, false), (7, 13, false, false), (7, 15, false, false), (8, 3, false, false), (8, 5, false, false), (8, 7, false, false), (8, 9, false, false), (8, 11, false, false), (8, 13, false, false), (8, 15, false, false)]
    let results := cases.map fun (a,q,ab,qb) => match SomaticGermlineOrbit.checked a q ab qb with
      | .ok v => Value.object [("ok",v)]
      | .error e => Value.object [("error",.text e)]
    SFT.Host.EntryIO.println (render (.array results))
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in SomaticGermlineOrbitEntryGrammar.candidates do
    match SomaticGermlineOrbitEntryEvidence.decideCandidate (SomaticGermlineOrbitEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match SomaticGermlineOrbitEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",SomaticGermlineOrbitEntryEvidence.registration sourceHash),
    ("census",SomaticGermlineOrbitEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",SomaticGermlineOrbitEntryEvidence.closure decisions),
    ("controls",SomaticGermlineOrbitEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
