import SFT.Physics.ThermalObservationAnalysis
import SFT.Physics.ThermalMeasuredAnalysisProofs

namespace SFT.Physics.HistoricalHelium
open LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

-- Compare both quantities against the very same endpoints. The final two
-- columns retain the earlier directional gate and full analysis predicate.
def compareShares (centre width : Rat) : Except String (Bool × Bool × Bool × Bool) := do
 let a ← ThermalObservationAnalysis.exactAnalysis
   { ThermalObservationAnalysis.originalTarget with helium := centre, heliumWidth := width }
 let b ← ThermalMeasuredAnalysis.interval centre width
 let ledger ← HeliumIsotope.isotopeClosureLedger
 let inside := CosmicComponentTransportMeasurement.within
 pure (inside b ledger.analyticHeliumFamily, inside b ledger.physicalHeliumIsotopeShare,
       a.quarterExcluded, ThermalObservationAnalysis.accepted a)

def original := ThermalObservationAnalysis.originalTarget
def successor := ThermalMeasuredAnalysisProofs.originalTarget

theorem inputsUnchanged : (original.helium,original.heliumWidth) = successor.helium := rfl
theorem publishedPair : compareShares original.helium original.heliumWidth =
 .ok (false,true,true,true) := rfl

-- Synthetic controls change only the centre. A measurement centred on the
-- quarter meets that equality while removing a required historical exclusion.
theorem centredOnQuarter : compareShares (normalize 1 4 (by decide)) original.heliumWidth =
 .ok (true,false,false,false) := rfl
theorem aboveQuarter : compareShares (normalize 26 100 (by decide)) original.heliumWidth =
 .ok (false,false,false,false) := rfl

-- The successor's own displaced measurement also excludes the quarter below it.
def displaced := ThermalMeasuredAnalysisProofs.heliumControlTarget.helium
theorem displacedPair : compareShares displaced.1 displaced.2 =
 .ok (false,false,true,true) := rfl

-- Sensitivity only. The source reserves one identity before comparison.
-- Enumerate every possible count, including zero and the full cell count.
def compatibleCounts : Except String (List Nat) := do
 let ledger ← HeliumIsotope.isotopeClosureLedger
 let n := ledger.completeCellCount
 let bounds ← ThermalMeasuredAnalysis.interval successor.helium.1 successor.helium.2
 let mut hits : List Nat := []
 for held in List.range (n+1) do
  let share ← LeptonRatios.divide (wholeRatio (n-held)) (wholeRatio n)
  if CosmicComponentTransportMeasurement.within bounds (multiply ledger.analyticHeliumFamily share) then
   hits := held :: hits
 pure hits.reverse

theorem fixedCellSensitivity : compatibleCounts = .ok [1] := rfl
end SFT.Physics.HistoricalHelium

#print axioms SFT.Physics.HistoricalHelium.inputsUnchanged
#print axioms SFT.Physics.HistoricalHelium.publishedPair
#print axioms SFT.Physics.HistoricalHelium.centredOnQuarter
#print axioms SFT.Physics.HistoricalHelium.aboveQuarter
#print axioms SFT.Physics.HistoricalHelium.displacedPair
#print axioms SFT.Physics.HistoricalHelium.fixedCellSensitivity
