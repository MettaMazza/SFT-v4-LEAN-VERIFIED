import SFT.AstronomyCosmology.PlanetaryBinaryLadderEntryEvidence
open SFT.Host.Canonical SFT.AstronomyCosmology

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render PlanetaryBinaryLadder.record)
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in PlanetaryBinaryLadderEntryGrammar.candidates do
    match PlanetaryBinaryLadderEntryEvidence.decideCandidate (PlanetaryBinaryLadderEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match PlanetaryBinaryLadderEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",PlanetaryBinaryLadderEntryEvidence.registration sourceHash),
    ("census",PlanetaryBinaryLadderEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",PlanetaryBinaryLadderEntryEvidence.closure decisions),
    ("controls",PlanetaryBinaryLadderEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
