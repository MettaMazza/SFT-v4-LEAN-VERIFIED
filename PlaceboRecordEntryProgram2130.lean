import SFT.Medicine.PlaceboClinicalRecordEntryEvidence
open SFT.Host.Canonical SFT.Medicine

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render PlaceboClinicalRecord.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PlaceboClinicalRecordEntryGrammar.candidates do
    match PlaceboClinicalRecordEntryEvidence.decideCandidate (PlaceboClinicalRecordEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PlaceboClinicalRecordEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PlaceboClinicalRecordEntryEvidence.registration sourceHash),
    ("census",PlaceboClinicalRecordEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PlaceboClinicalRecordEntryEvidence.closure decisions),
    ("controls",PlaceboClinicalRecordEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
