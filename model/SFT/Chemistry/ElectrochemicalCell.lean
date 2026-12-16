import SFT.Chemistry.RedoxTransfer
import SFT.Physics.ThermoFirstLaw
namespace SFT.Chemistry.ElectrochemicalCell
open SFT.Foundation.Count.TraceDerivation
set_option genInjectivity false in
structure Raw where
 oxidationSite : String
 reductionSite : String
 electronPath : List String
 ionicPath : List String

theorem Raw.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Raw.mk x0 x1 x2 x3 = Raw.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Raw.mk x0 x1 x2 x3 = Raw.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def admit (r : Raw) : Except String Raw :=
 if !SourceText.nonblank r.oxidationSite || !SourceText.nonblank r.reductionSite ||
 decide (r.oxidationSite=r.reductionSite) || r.electronPath.length < 2 || r.ionicPath.length < 2 ||
 !(decide (r.electronPath.head?=some r.oxidationSite)) ||
 !(decide (r.electronPath.getLast?=some r.reductionSite)) then
 .error "electrochemical cell requires separated sites and complete electron/ionic paths"
 else .ok r
set_option genInjectivity false in
structure Cell where
 raw : Raw
 accepted : admit raw=.ok raw

theorem Cell.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} (h : Cell.mk raw accepted = Cell.mk raw_1 accepted_1) :
    raw = raw_1 := by
  cases h
  exact rfl

theorem Cell.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} :
    Cell.mk raw accepted = Cell.mk raw_1 accepted_1 ↔ raw = raw_1 := by
  constructor
  · exact Cell.mk.inj
  · rintro h0
    cases h0
    rfl


def original : Raw := ⟨"oxidation-site","reduction-site",
 ["oxidation-site","wire","reduction-site"],["reduction-site","ionic-bridge","oxidation-site"]⟩
theorem originalAdmitted : admit original=.ok original := rfl

theorem acceptedElectronEnd (c : Cell) : c.raw.electronPath.getLast?=some c.raw.reductionSite := by
 by_cases endHeld : c.raw.electronPath.getLast?=some c.raw.reductionSite
 · exact endHeld
 · have h := c.accepted
   unfold admit at h
   rw [decide_eq_false endHeld] at h
   cases g : (!SourceText.nonblank c.raw.oxidationSite || !SourceText.nonblank c.raw.reductionSite || decide (c.raw.oxidationSite=c.raw.reductionSite) || decide (c.raw.electronPath.length < 2) || decide (c.raw.ionicPath.length < 2) || !(decide (c.raw.electronPath.head?=some c.raw.oxidationSite))) <;> rw [g] at h <;> cases h

theorem acceptedElectronStart (c : Cell) : c.raw.electronPath.head?=some c.raw.oxidationSite := by
 by_cases startHeld : c.raw.electronPath.head?=some c.raw.oxidationSite
 · exact startHeld
 · have h := c.accepted
   unfold admit at h
   rw [decide_eq_false startHeld] at h
   cases g : (!SourceText.nonblank c.raw.oxidationSite || !SourceText.nonblank c.raw.reductionSite || decide (c.raw.oxidationSite=c.raw.reductionSite) || decide (c.raw.electronPath.length < 2) || decide (c.raw.ionicPath.length < 2)) <;>
    cases e : decide (c.raw.electronPath.getLast?=some c.raw.reductionSite) <;> rw [g,e] at h <;> cases h

-- Every adjacent step carries the same retained occurrence. Ionic closure is
-- bound in the derivation; the raw Python constructor keeps its original guard.
def steps (carrier : RedoxTransfer.HeldLabel) : List String → List RedoxTransfer.Raw
 | [] => []
 | [_] => []
 | a::b::rest => ⟨carrier,a,b⟩::steps carrier (b::rest)

def vertices : List RedoxTransfer.Raw → List String
 | [] => []
 | r::rest => r.donor::(match rest with | [] => [r.acceptor] | _::_ => vertices rest)

theorem completePath (carrier : RedoxTransfer.HeldLabel) (a b : String) (rest : List String) :
 vertices (steps carrier (a::b::rest))=a::b::rest := by
 induction rest generalizing a b with
 | nil => rfl
 | cons c tail ih => exact congrArg (List.cons a) (ih b c)

theorem everyStepRetainsCarrier (carrier : RedoxTransfer.HeldLabel) (path : List String)
 (step : RedoxTransfer.Raw) (held : step ∈ steps carrier path) : step.electron=carrier := by
 induction path with
 | nil => cases held
 | cons a rest ih =>
   cases rest with
   | nil => cases held
   | cons b tail =>
     cases held with
     | head => rfl
     | tail _ later => exact ih later

theorem pathConservesCarrier (carrier : RedoxTransfer.HeldLabel) (path : List String)
 (test : RedoxTransfer.HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (RedoxTransfer.flows (steps carrier path)) =
 SFT.Physics.MatterConservedLabels.outputCount test (RedoxTransfer.flows (steps carrier path)) :=
 RedoxTransfer.pairedLossGain _ _

set_option genInjectivity false in
structure Cycle (Part Support State ClockState Clock : Type) where
 cell : Cell
 redox : RedoxTransfer.Transfer
 oxidationBinding : redox.raw.donor=cell.raw.oxidationSite
 reductionBinding : redox.raw.acceptor=cell.raw.reductionSite
 ionicCarrier : RedoxTransfer.HeldLabel
 ionicStart : cell.raw.ionicPath.head?=some cell.raw.reductionSite
 ionicEnd : cell.raw.ionicPath.getLast?=some cell.raw.oxidationSite
 work : SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock
 chemicalChanges : List (SFT.Physics.MechanicalEvents.Row (SFT.Physics.MechanicalMomentum.Momentum Part Support State ClockState))
 workBinding : SFT.Physics.MechanicalEvents.changes work.force.interval=chemicalChanges

theorem Cycle.mk.inj {Part Support State ClockState Clock : Type} {cell : Cell} {redox : SFT.Chemistry.RedoxTransfer.Transfer} {oxidationBinding : SFT.Chemistry.RedoxTransfer.Raw.donor (SFT.Chemistry.RedoxTransfer.Transfer.raw redox) = Raw.oxidationSite (Cell.raw cell)} {reductionBinding : SFT.Chemistry.RedoxTransfer.Raw.acceptor (SFT.Chemistry.RedoxTransfer.Transfer.raw redox) = Raw.reductionSite (Cell.raw cell)} {ionicCarrier : SFT.Chemistry.RedoxTransfer.HeldLabel} {ionicStart : List.head? (Raw.ionicPath (Cell.raw cell)) = Option.some (Raw.reductionSite (Cell.raw cell))} {ionicEnd : List.getLast? (Raw.ionicPath (Cell.raw cell)) = Option.some (Raw.oxidationSite (Cell.raw cell))} {work : SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} {chemicalChanges : List (SFT.Physics.MechanicalEvents.Row (SFT.Physics.MechanicalMomentum.Momentum Part Support State ClockState))} {workBinding : SFT.Physics.MechanicalEvents.changes (SFT.Physics.MechanicalForce.Force.interval (SFT.Physics.MechanicalWorkEnergy.Work.force work)) = chemicalChanges} {cell_1 : Cell} {redox_1 : SFT.Chemistry.RedoxTransfer.Transfer} {oxidationBinding_1 : SFT.Chemistry.RedoxTransfer.Raw.donor (SFT.Chemistry.RedoxTransfer.Transfer.raw redox_1) = Raw.oxidationSite (Cell.raw cell_1)} {reductionBinding_1 : SFT.Chemistry.RedoxTransfer.Raw.acceptor (SFT.Chemistry.RedoxTransfer.Transfer.raw redox_1) = Raw.reductionSite (Cell.raw cell_1)} {ionicCarrier_1 : SFT.Chemistry.RedoxTransfer.HeldLabel} {ionicStart_1 : List.head? (Raw.ionicPath (Cell.raw cell_1)) = Option.some (Raw.reductionSite (Cell.raw cell_1))} {ionicEnd_1 : List.getLast? (Raw.ionicPath (Cell.raw cell_1)) = Option.some (Raw.oxidationSite (Cell.raw cell_1))} {work_1 : SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} {chemicalChanges_1 : List (SFT.Physics.MechanicalEvents.Row (SFT.Physics.MechanicalMomentum.Momentum Part Support State ClockState))} {workBinding_1 : SFT.Physics.MechanicalEvents.changes (SFT.Physics.MechanicalForce.Force.interval (SFT.Physics.MechanicalWorkEnergy.Work.force work_1)) = chemicalChanges_1} (h : Cycle.mk cell redox oxidationBinding reductionBinding ionicCarrier ionicStart ionicEnd work chemicalChanges workBinding = Cycle.mk cell_1 redox_1 oxidationBinding_1 reductionBinding_1 ionicCarrier_1 ionicStart_1 ionicEnd_1 work_1 chemicalChanges_1 workBinding_1) :
    cell = cell_1 ∧ redox = redox_1 ∧ ionicCarrier = ionicCarrier_1 ∧ work = work_1 ∧ chemicalChanges = chemicalChanges_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Cycle.mk.inj_iff {Part Support State ClockState Clock : Type} {cell : Cell} {redox : SFT.Chemistry.RedoxTransfer.Transfer} {oxidationBinding : SFT.Chemistry.RedoxTransfer.Raw.donor (SFT.Chemistry.RedoxTransfer.Transfer.raw redox) = Raw.oxidationSite (Cell.raw cell)} {reductionBinding : SFT.Chemistry.RedoxTransfer.Raw.acceptor (SFT.Chemistry.RedoxTransfer.Transfer.raw redox) = Raw.reductionSite (Cell.raw cell)} {ionicCarrier : SFT.Chemistry.RedoxTransfer.HeldLabel} {ionicStart : List.head? (Raw.ionicPath (Cell.raw cell)) = Option.some (Raw.reductionSite (Cell.raw cell))} {ionicEnd : List.getLast? (Raw.ionicPath (Cell.raw cell)) = Option.some (Raw.oxidationSite (Cell.raw cell))} {work : SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} {chemicalChanges : List (SFT.Physics.MechanicalEvents.Row (SFT.Physics.MechanicalMomentum.Momentum Part Support State ClockState))} {workBinding : SFT.Physics.MechanicalEvents.changes (SFT.Physics.MechanicalForce.Force.interval (SFT.Physics.MechanicalWorkEnergy.Work.force work)) = chemicalChanges} {cell_1 : Cell} {redox_1 : SFT.Chemistry.RedoxTransfer.Transfer} {oxidationBinding_1 : SFT.Chemistry.RedoxTransfer.Raw.donor (SFT.Chemistry.RedoxTransfer.Transfer.raw redox_1) = Raw.oxidationSite (Cell.raw cell_1)} {reductionBinding_1 : SFT.Chemistry.RedoxTransfer.Raw.acceptor (SFT.Chemistry.RedoxTransfer.Transfer.raw redox_1) = Raw.reductionSite (Cell.raw cell_1)} {ionicCarrier_1 : SFT.Chemistry.RedoxTransfer.HeldLabel} {ionicStart_1 : List.head? (Raw.ionicPath (Cell.raw cell_1)) = Option.some (Raw.reductionSite (Cell.raw cell_1))} {ionicEnd_1 : List.getLast? (Raw.ionicPath (Cell.raw cell_1)) = Option.some (Raw.oxidationSite (Cell.raw cell_1))} {work_1 : SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} {chemicalChanges_1 : List (SFT.Physics.MechanicalEvents.Row (SFT.Physics.MechanicalMomentum.Momentum Part Support State ClockState))} {workBinding_1 : SFT.Physics.MechanicalEvents.changes (SFT.Physics.MechanicalForce.Force.interval (SFT.Physics.MechanicalWorkEnergy.Work.force work_1)) = chemicalChanges_1} :
    Cycle.mk cell redox oxidationBinding reductionBinding ionicCarrier ionicStart ionicEnd work chemicalChanges workBinding = Cycle.mk cell_1 redox_1 oxidationBinding_1 reductionBinding_1 ionicCarrier_1 ionicStart_1 ionicEnd_1 work_1 chemicalChanges_1 workBinding_1 ↔ cell = cell_1 ∧ redox = redox_1 ∧ ionicCarrier = ionicCarrier_1 ∧ work = work_1 ∧ chemicalChanges = chemicalChanges_1 := by
  constructor
  · exact Cycle.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


variable {Part Support State ClockState Clock : Type}
def electronSteps (c : Cycle Part Support State ClockState Clock) := steps c.redox.raw.electron c.cell.raw.electronPath
def ionicSteps (c : Cycle Part Support State ClockState Clock) := steps c.ionicCarrier c.cell.raw.ionicPath

theorem cycleHasPairedRedox (c : Cycle Part Support State ClockState Clock) :
 RedoxTransfer.Closes c.redox.raw (RedoxTransfer.coupled c.redox.raw) := rfl

theorem compensationReturns (c : Cycle Part Support State ClockState Clock) :
 c.cell.raw.ionicPath.head?=some c.cell.raw.reductionSite ∧
 c.cell.raw.ionicPath.getLast?=some c.cell.raw.oxidationSite := ⟨c.ionicStart,c.ionicEnd⟩

def workChange (c : Cycle Part Support State ClockState Clock) :=
 SFT.Physics.MechanicalWorkEnergy.energyChange c.work

theorem sourceBoundedWork (c : Cycle Part Support State ClockState Clock) :
 workChange c=SFT.Physics.MechanicalWorkEnergy.value c.work := rfl

theorem allWorkRowsRetained (c : Cycle Part Support State ClockState Clock) :
 (SFT.Physics.MechanicalWorkEnergy.interactionCells c.work).map Prod.fst =
 SFT.Physics.MechanicalEvents.changes c.work.force.interval :=
 SFT.Physics.MechanicalWorkEnergy.retainsEveryTransferRow c.work

theorem workRetainsChemicalSource (c : Cycle Part Support State ClockState Clock)
 (row : SFT.Physics.MechanicalEvents.Row (SFT.Physics.MechanicalMomentum.Momentum Part Support State ClockState))
 (d : SFT.Physics.MechanicalLocation.Displacement Support)
 (held : (row,d) ∈ SFT.Physics.MechanicalWorkEnergy.interactionCells c.work) :
 row ∈ c.chemicalChanges := by
 rw [← c.workBinding]
 exact ((SFT.Physics.MechanicalWorkEnergy.interactionMembership _ _ _).mp held).1

def history (cycles : List (Cycle Part Support State ClockState Clock)) :=
 cycles.map fun c => (c.cell,c.redox,electronSteps c,ionicSteps c,c.work)

theorem sourceSitesRetained (c : Cycle Part Support State ClockState Clock) :
 c.redox.raw.donor=c.cell.raw.oxidationSite ∧ c.redox.raw.acceptor=c.cell.raw.reductionSite :=
 ⟨c.oxidationBinding,c.reductionBinding⟩

theorem successor (cycles : List (Cycle Part Support State ClockState Clock)) (next : Cycle Part Support State ClockState Clock) :
 history (cycles++[next])=history cycles++[(next.cell,next.redox,electronSteps next,ionicSteps next,next.work)] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _

theorem originalElectronPath : vertices (steps RedoxTransfer.original.electron original.electronPath)=original.electronPath := rfl
end SFT.Chemistry.ElectrochemicalCell
