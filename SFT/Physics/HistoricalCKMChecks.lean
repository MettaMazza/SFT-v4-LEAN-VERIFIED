import SFT.Physics.HistoricalCKM

namespace SFT.Physics.HistoricalCKM
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000

theorem earlierTargets : sourceTargets false = data.mapM (target 3) := rfl
theorem laterTargets : sourceTargets true = data.mapM (target 3) := rfl

theorem earlierEndpoints : predict false false = earlier := rfl
theorem laterEndpoints : predict true true = later := rfl

-- These are explicit proof obligations. The reader returns the observed
-- vector for every case even when a registered expectation is reversed.
theorem originalPattern : compareRows false false 3 = .ok [true,false,true,true] := rfl
theorem successorPattern : compareRows true true 3 = .ok [true,true,true,true] := rfl
theorem precisionOnly : compareRows true false 3 = .ok [true,false,true,true] := rfl
theorem termOnly : compareRows false true 3 = .ok [true,true,true,true] := rfl

end SFT.Physics.HistoricalCKM
