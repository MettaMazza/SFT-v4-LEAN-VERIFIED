import SFT.EngineeringTranslation.NoOmissionProtocolAssemblyEntryEvidence
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Canonical SFT.EngineeringTranslation

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    SFT.Host.EntryIO.println (render (.array (NoOmissionProtocolAssemblyEntryWitnesses.witnesses.map fun w => .object [("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])))
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in NoOmissionProtocolAssemblyEntryGrammar.candidates do
    match NoOmissionProtocolAssemblyEntryEvidence.decideCandidate (NoOmissionProtocolAssemblyEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match NoOmissionProtocolAssemblyEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  SFT.Host.EntryIO.println (render (.object [
    ("registration",NoOmissionProtocolAssemblyEntryEvidence.registration sourceHash),
    ("census",NoOmissionProtocolAssemblyEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",NoOmissionProtocolAssemblyEntryEvidence.closure decisions),
    ("controls",NoOmissionProtocolAssemblyEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
