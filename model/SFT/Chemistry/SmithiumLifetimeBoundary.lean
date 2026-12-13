import SFT.Chemistry.SmithiumDecayLedger
import SFT.Chemistry.ElementaryTransitionRate
import SFT.Physics.AtomicTransitionRate
namespace SFT.Chemistry.SmithiumLifetimeBoundary
open SmithiumSynthesisConservation
inductive Requirement where
 | positiveTransitionWidth
 | registeredTimeUnit

def requirementName : Requirement → String
 | .positiveTransitionWidth => "positive-transition-width"
 | .registeredTimeUnit => "registered-time-unit"
def requirements : List Requirement := [.positiveTransitionWidth,.registeredTimeUnit]
def registeredDecayClasses : List String := ["gamma","alpha","beta-minus","beta-plus-or-electron-capture","labelled-fission-partitions"]
set_option genInjectivity false in
structure Record where
 doubleClosure : Nat × Nat
 decayClasses : List String
 requiredForNumericLifetime : List String
 numericLifetime : String
 closedBoundary : Bool

theorem Record.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Record.mk x0 x1 x2 x3 x4 = Record.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Record.mk x0 x1 x2 x3 x4 = Record.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def lifetimeIdentifiabilityRecord : Record :=
 ⟨(protonCount,neutronCount),registeredDecayClasses,requirements.map requirementName,
 "unselected-standing-measurement",true⟩

theorem sourceClosure : lifetimeIdentifiabilityRecord.doubleClosure = (126,184) := rfl
theorem sourceClasses : lifetimeIdentifiabilityRecord.decayClasses =
 ["gamma","alpha","beta-minus","beta-plus-or-electron-capture","labelled-fission-partitions"] := rfl
theorem sourceRequirements : lifetimeIdentifiabilityRecord.requiredForNumericLifetime =
 ["positive-transition-width","registered-time-unit"] := rfl
theorem sourceHalt : lifetimeIdentifiabilityRecord.numericLifetime = "unselected-standing-measurement" := rfl
theorem boundaryClosed : lifetimeIdentifiabilityRecord.closedBoundary = true := rfl

def RequiredRecordsPresent (present : Requirement → Prop) : Prop :=
 ∀ requirement, requirement ∈ requirements → present requirement

theorem bothRecordsNecessary (present : Requirement → Prop) (h : RequiredRecordsPresent present) :
 present .positiveTransitionWidth ∧ present .registeredTimeUnit :=
 ⟨h _ (.head _),h _ (.tail _ (.head _))⟩
theorem bothRecordsSufficient (present : Requirement → Prop)
 (width : present .positiveTransitionWidth) (unit : present .registeredTimeUnit) : RequiredRecordsPresent present := by
 intro requirement held
 cases held with
 | head => exact width
 | tail _ held => cases held with
   | head => exact unit
   | tail _ held => cases held

theorem missingWidthHalts (present : Requirement → Prop) (missing : ¬ present .positiveTransitionWidth) :
 ¬ RequiredRecordsPresent present := fun h => missing (bothRecordsNecessary present h).1
theorem missingUnitHalts (present : Requirement → Prop) (missing : ¬ present .registeredTimeUnit) :
 ¬ RequiredRecordsPresent present := fun h => missing (bothRecordsNecessary present h).2

theorem addingChannelsRetainsHalt (names : List String) :
 ({lifetimeIdentifiabilityRecord with decayClasses := names}).numericLifetime =
 "unselected-standing-measurement" := rfl
theorem addingChannelsRetainsRequirements (names : List String) :
 ({lifetimeIdentifiabilityRecord with decayClasses := names}).requiredForNumericLifetime =
 ["positive-transition-width","registered-time-unit"] := rfl

theorem atomicLifetimeRejectsMissingRates : SFT.Physics.AtomicTransitionRate.exactLifetime [] =
 .error "lifetime requires complete positive exact decay rates" := SFT.Physics.AtomicTransitionRate.emptyChannelsRejected

theorem elementaryRateRejectsMissingAccount : ElementaryTransitionRate.forcedElementaryTransitionRate .other =
 .error "elementary rate requires a complete transition account" := rfl
end SFT.Chemistry.SmithiumLifetimeBoundary
