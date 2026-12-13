import SFT.Chemistry.EmpiricalGrandLockValidationVectorEntryEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.Chemistry

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in EmpiricalGrandLockValidationVectorEntryGrammar.candidates do
    match EmpiricalGrandLockValidationVectorEntryEvidence.decideCandidate (EmpiricalGrandLockValidationVectorEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match EmpiricalGrandLockValidationVectorEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",EmpiricalGrandLockValidationVectorEntryEvidence.registration sourceHash),
    ("census",EmpiricalGrandLockValidationVectorEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",EmpiricalGrandLockValidationVectorEntryEvidence.closure decisions),
    ("controls",EmpiricalGrandLockValidationVectorEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
