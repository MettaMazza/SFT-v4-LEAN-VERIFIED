import SFT.AstronomyCosmology.LithiumDepletionEntryEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render LithiumDepletion.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in LithiumDepletionEntryGrammar.candidates do
    match LithiumDepletionEntryEvidence.decideCandidate (LithiumDepletionEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match LithiumDepletionEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",LithiumDepletionEntryEvidence.registration sourceHash),
    ("census",LithiumDepletionEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",LithiumDepletionEntryEvidence.closure decisions),
    ("controls",LithiumDepletionEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
