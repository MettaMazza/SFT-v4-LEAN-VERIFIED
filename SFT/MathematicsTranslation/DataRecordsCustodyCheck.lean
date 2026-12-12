import SFT.MathematicsTranslation.DataRecordsCustodyCensus
namespace SFT.MathematicsTranslation.DataRecordsCustodyCheck
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
def same (v : SFT.Host.Canonical.Value) := SFT.Host.Canonical.identity v == SFT.Host.Canonical.identity v
theorem comparison (v : SFT.Host.Canonical.Value) : same v = true :=
  beq_self_eq_true (SFT.Host.Canonical.identity v)
theorem censusWithObservation (v : SFT.Host.Canonical.Value) : checkFor (specFor (same v)) = true :=
  (congrArg (fun b => checkFor (specFor b)) (comparison v)).trans census
end SFT.MathematicsTranslation.DataRecordsCustodyCheck
