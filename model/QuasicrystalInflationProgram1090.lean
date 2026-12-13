import SFT.Materials.QuasicrystalInflationEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Materials

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in QuasicrystalInflationGrammar.candidates do
    match QuasicrystalInflationEvidence.decideCandidate (QuasicrystalInflationEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match QuasicrystalInflationEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",QuasicrystalInflationEvidence.registration sourceHash),
    ("census",QuasicrystalInflationEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",QuasicrystalInflationEvidence.closure decisions),
    ("controls",QuasicrystalInflationEvidence.runControls sourceHash),
    ("unknown_id",.text unknown)]))
