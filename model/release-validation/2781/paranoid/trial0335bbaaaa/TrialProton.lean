import SFT.Physics.HistoricalProton
namespace ProtonReplay
open SFT.Physics SFT.Physics.HistoricalProton
set_option maxRecDepth 50000
set_option maxHeartbeats 100000000
theorem baseValue : base false true = .ok ProtonComparison.originalRatio := rfl
theorem earlierIdentity : base false true = ProtonComparison.protonRatioInterval :=
  baseValue.trans ProtonComparison.completeSourceRatio.symm
#print axioms ProtonReplay.baseValue
#print axioms ProtonReplay.earlierIdentity
end ProtonReplay
