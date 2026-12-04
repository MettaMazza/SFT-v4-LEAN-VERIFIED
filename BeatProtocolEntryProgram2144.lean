import SFT.EngineeringTranslation.VacuumBeatProtocolEntryEvidence
open SFT.Host.Canonical SFT.EngineeringTranslation

def main (args : List String) : IO Unit := do
  if args.headD "" == "science" then
    IO.println (render VacuumBeatProtocol.record)
    return
  if args.headD "" == "ledger-cases" then
    IO.println (render (.array ([SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,2,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,3,by decide,by decide⟩ : Rat)),(.fraction (⟨1,6,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,2,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,6,by decide,by decide⟩ : Rat)),(.fraction (⟨1,3,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨2,1,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,1,by decide,by decide⟩ : Rat)),(.fraction (⟨1,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,1,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨7,3,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,1,by decide,by decide⟩ : Rat)),(.fraction (⟨4,3,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,2,by decide,by decide⟩ : Rat)) [],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨0,1,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨-1,1,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger .nonFraction [(.fraction (⟨1,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger .nonFraction [(.fraction (⟨1,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger .nonFraction [(.fraction (⟨1,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger .nonFraction [(.fraction (⟨1,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,1,by decide,by decide⟩ : Rat)) [.nonFraction],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,1,by decide,by decide⟩ : Rat)) [.nonFraction],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,1,by decide,by decide⟩ : Rat)) [.nonFraction],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,1,by decide,by decide⟩ : Rat)) [(.fraction (⟨0,1,by decide,by decide⟩ : Rat)),(.fraction (⟨1,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,1,by decide,by decide⟩ : Rat)) [(.fraction (⟨-1,1,by decide,by decide⟩ : Rat)),(.fraction (⟨2,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,1,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,3,by decide,by decide⟩ : Rat)),(.fraction (⟨1,3,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,1,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,3,by decide,by decide⟩ : Rat)),(.fraction (⟨1,3,by decide,by decide⟩ : Rat)),(.fraction (⟨1,3,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨3,2,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,2,by decide,by decide⟩ : Rat)),(.fraction (⟨1,2,by decide,by decide⟩ : Rat)),(.fraction (⟨1,2,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨5,1,by decide,by decide⟩ : Rat)) [(.fraction (⟨2,1,by decide,by decide⟩ : Rat)),(.fraction (⟨3,1,by decide,by decide⟩ : Rat))],SFT.EngineeringTranslation.PositiveProtocolLedger.exactLedger (.fraction (⟨1,100000000,by decide,by decide⟩ : Rat)) [(.fraction (⟨1,200000000,by decide,by decide⟩ : Rat)),(.fraction (⟨1,200000000,by decide,by decide⟩ : Rat))]].map Value.boolean)))
    return
  let sourceHash := args.headD ""
  if sourceHash.isEmpty then throw (IO.userError "Pass the pinned source manifest hash")
  let mut decisions : List SFT.Engine.CandidateDecision := []
  for c in VacuumBeatProtocolEntryGrammar.candidates do
    match VacuumBeatProtocolEntryEvidence.decideCandidate (VacuumBeatProtocolEntryEvidence.generatedCandidateData c) with
    | .ok decision => decisions := decisions ++ [decision]
    | .error e => throw (IO.userError e)
  let unknown := match VacuumBeatProtocolEntryEvidence.decideCandidate ⟨"unregistered","ignored","ignored"⟩ with
    | .error e => e
    | .ok _ => "incorrectly accepted"
  IO.println (render (.object [
    ("registration",VacuumBeatProtocolEntryEvidence.registration sourceHash),
    ("census",VacuumBeatProtocolEntryEvidence.census),
    ("decisions",.array (decisions.map SFT.Engine.decisionValue)),
    ("closure",VacuumBeatProtocolEntryEvidence.closure decisions),
    ("controls",VacuumBeatProtocolEntryControls.runControls sourceHash),
    ("unknown_id",.text unknown)]))
