import SFT.SocialCollectiveSystems.ExactSocialFamilyEntryEvidence
open SFT.Host.Canonical SFT.SocialCollectiveSystems

def main (args : List String) : IO Unit := do
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in ExactSocialFamilyEntryGrammar.candidates do
    match ExactSocialFamilyEntryEvidence.decideCandidate (ExactSocialFamilyEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match ExactSocialFamilyEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",ExactSocialFamilyEntryEvidence.registration sourceHash),
    ("census",ExactSocialFamilyEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",ExactSocialFamilyEntryEvidence.closure decisions),
    ("controls",ExactSocialFamilyEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
