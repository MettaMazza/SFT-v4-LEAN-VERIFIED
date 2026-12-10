import SFT.Physics.TerminalProtonMeasurement
import SFT.Physics.ProtonComparisonMeasurement
import SFT.Physics.ElectroweakMeasuredAnalysis
import SFT.Physics.CriticalObservationMeasurement
import SFT.Physics.MajoranaComparisonMeasurement

namespace SFT.Physics.RestoredComparisons
open SFT.Host SFT.Host.Canonical RunningConvergenceMeasurement LeptonIntervals
set_option maxRecDepth 50000
set_option maxHeartbeats 100000000

-- No expected signs enter these measurements. Keep the old validators
-- available separately for reproducing the exact archived decisions.
abbrev Bounds := Rat × Rat
def compareBounds (prediction observed : Bounds) : Except String (Bool × Bool) := do
 if prediction.2.blt prediction.1 || observed.2.blt observed.1 then throw "reversed endpoints"
 pure (LeptonRatios.overlap prediction observed,
       !(prediction.1.blt observed.1 || observed.2.blt prediction.2))

def proton (observed : Bounds) := do
 let a ← compareBounds (← ProtonComparison.protonRatioInterval) observed
 let b ← compareBounds (← TerminalProtonComparison.protonRatioInterval) observed
 pure (a,b)
def codata := TerminalProtonMeasurement.sourceIntervalFromRecord TerminalProtonRecords.registeredRecord
theorem pairedCODATA : (codata.bind proton) = .ok ((false,false),(true,true)) := rfl
theorem improvedOriginal :
 (ProtonComparison.protonRatioInterval.bind proton) = .ok ((true,true),(false,false)) := rfl

open ElectroweakMeasuredAnalysis
def weakReadings (t : Target) : Except String (Bool × Bool × Bool) := do
 let a ← exactAnalysis t
 let c ← ElectroweakTerminalRatio.cosSquared
 pure (a.forcedSineInsideDirectInterval,a.forcedCosineInsideCompatibleWZInterval,
   PrecisionValidationOperations.contains a.allInputWZSquaredMethodRecord (BoundaryGrowth.asFraction c))
theorem weakOriginal : weakReadings registeredTarget = .ok (true,true,false) := rfl
theorem weakImprovement : weakReadings {registeredTarget with allWCenter := registeredTarget.compatibleWCenter} =
 .ok (true,true,true) := rfl
theorem weakDeterioration : weakReadings {registeredTarget with compatibleWCenter := normalize 81 1 (by decide)} =
 .ok (true,false,false) := rfl

open CriticalObservationMeasurement
-- Read measured coordinates directly. Reject duplicate names instead of
-- silently replacing a previous material. Neither expected identity is read.
def materials (t : Value) : Except String Value := do
 let b := (← intField t "critical_beta_numerator",← intField t "critical_beta_denominator")
 let g := (← intField t "critical_gamma_numerator",← intField t "critical_gamma_denominator")
 let d := (← intField t "critical_delta_numerator",← intField t "critical_delta_denominator")
 let md ← intField t "manganite_measurement_denominator"
 if !([b.1,b.2,g.1,g.2,d.1,d.2,md].all fun n => @decide (0<n) (Int.decLt 0 n)) then throw "invalid model or units"
 let rows ← array (← field t "manganite_rows")
 let a ← manganiteRows b g d md rows ⟨[],[],true⟩
 if rows.isEmpty || !a.positive || a.components.length != rows.length then throw "invalid or repeated material"
 pure (.object a.components)

-- Observation status and instrument reach are independent outputs.
def neutrino (rows : Value) : Except String (String × Bounds × Bool × Bool) := do
 let status ← text (← field rows "zero_nu_observation_status")
 let anchor ← decimalField (← field rows "solar_delta_mass_squared_eV2") "value"
 let bounds ← MajoranaComparisonMeasurement.predictionBounds anchor
 let limit ← decimalField rows "zero_nu_effective_mass_upper_eV_90pct_lower_nme"
 if !zero.blt limit || !zero.blt anchor || bounds.2.blt bounds.1 then throw "invalid measurement"
 pure (status,bounds,zero.blt bounds.1,bounds.2.blt limit)
end SFT.Physics.RestoredComparisons

namespace SFT.Physics.RestoredComparisons
-- The caller supplies the independent pinned sequence. Order is part of
-- snapshot identity. This predicate says nothing about scientific merit.
def identical {α : Type} [DecidableEq α] (expected actual : α) : Bool :=
 decide (actual = expected)
theorem identityMeaning {α : Type} [DecidableEq α] (expected actual : α) :
 identical expected actual = true ↔ actual = expected :=
 ⟨of_decide_eq_true,decide_eq_true⟩
theorem rejectAnyChange {α : Type} [DecidableEq α] (expected actual : α)
 (changed : actual ≠ expected) : identical expected actual = false :=
 decide_eq_false changed
end SFT.Physics.RestoredComparisons

namespace SFT.Physics.RestoredComparisons
open SFT.Host SFT.Host.Canonical RunningConvergenceMeasurement LeptonIntervals
set_option maxRecDepth 50000
set_option maxHeartbeats 100000000

def earlierCODATA : Except String Bounds := do
 let rows ← MatterAuthoritativeRecords.sourceRowsFromRecord MatterAuthoritativeWitnesses.registeredRecord "NIST-CODATA-2022-ALL-CONSTANTS"
 let row ← field rows "proton_electron_mass_ratio"
 let c ← decimalField row "value"
 let u ← decimalField row "standard_uncertainty"
 pure (subtract c u,add c u)
theorem unchangedTarget : earlierCODATA = codata := rfl

-- The two documentary premises are explicit. An interval comparison
-- alone cannot establish admission or a separate derivation seal.
def successorCondition (admitted separateSeal : Bool) : Except String Bool := do
 let (_,overlap,_) ← proton (← earlierCODATA)
 pure (admitted && separateSeal && overlap)
theorem successorBranch : successorCondition true true = .ok true ∧
 successorCondition false true = .ok false ∧ successorCondition true false = .ok false :=
 ⟨rfl,rfl,rfl⟩

def archivedStatus : Except String (String × Bool × Bool) := do
 let rows ← MatterAuthoritativeRecords.sourceRowsFromRecord MatterAuthoritativeWitnesses.registeredRecord "PDG-2025-NEUTRINO-MIXING"
 let (s,_,positive,below) ← neutrino rows
 pure (s,positive,below)
theorem recordedReach : archivedStatus = .ok ("not observed",true,true) := rfl

def la02 : Except String Value := do
 let a ← materials CriticalObservationMeasurement.originalTarget
 field a "La02"
theorem coordinates : la02 = .ok (.object [("beta",.boolean true),("gamma",.boolean false),("delta",.boolean false)]) := rfl
end SFT.Physics.RestoredComparisons
