import SFT.Biology.HomochiralAmplificationEntryEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Biology

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    let cases : List (Int × Bool) := [(0, true), (1, true), (-3, false), (-1, false), (0, false), (1, false), (2, false), (3, false), (4, false), (5, false), (6, false), (7, false), (8, false), (9, false), (10, false), (11, false), (12, false), (13, false), (14, false), (15, false), (16, false), (17, false), (18, false), (19, false), (20, false), (21, false), (22, false), (23, false), (24, false), (25, false), (26, false), (27, false), (28, false), (29, false), (30, false), (31, false), (32, false), (64, false), (126, false), (256, false), (1000, false)]
    let results := cases.map fun (m,b) => match HomochiralAmplification.amplification m b with
      | .ok v => Value.object [("ok",v)]
      | .error e => Value.object [("error",.text e)]
    SFT.Host.EntryIO.println (render (.array results))
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in HomochiralAmplificationEntryGrammar.candidates do
    match HomochiralAmplificationEntryEvidence.decideCandidate (HomochiralAmplificationEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match HomochiralAmplificationEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",HomochiralAmplificationEntryEvidence.registration sourceHash),
    ("census",HomochiralAmplificationEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",HomochiralAmplificationEntryEvidence.closure decisions),
    ("controls",HomochiralAmplificationEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
