import SFT.Foundation.RootEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Foundation.Root.Evidence

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned v3 source manifest hash")
  SFT.Host.EntryIO.println (render (.object [
    ("registration", registration sourceHash),
    ("census", generateCandidates),
    ("decisions", .array (SFT.Foundation.Root.candidates.map candidateDecision)),
    ("closure", closureEvidence (SFT.Foundation.Root.candidates.map candidateDecision)),
    ("controls", runControls sourceHash)]))
