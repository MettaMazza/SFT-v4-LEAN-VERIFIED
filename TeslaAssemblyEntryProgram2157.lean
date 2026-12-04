import SFT.CrossBranchSynthesis.TeslaCorrespondenceAssemblyEntryEvidence
open SFT.Host.Canonical SFT.CrossBranchSynthesis

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render TeslaCorrespondenceAssembly.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in TeslaCorrespondenceAssemblyEntryGrammar.candidates do
    match TeslaCorrespondenceAssemblyEntryEvidence.decideCandidate (TeslaCorrespondenceAssemblyEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match TeslaCorrespondenceAssemblyEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",TeslaCorrespondenceAssemblyEntryEvidence.registration sourceHash),
    ("census",TeslaCorrespondenceAssemblyEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",TeslaCorrespondenceAssemblyEntryEvidence.closure decisions),
    ("controls",TeslaCorrespondenceAssemblyEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
