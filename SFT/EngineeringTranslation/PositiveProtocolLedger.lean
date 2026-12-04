import SFT.Physics.VacuumCycle
namespace SFT.EngineeringTranslation.PositiveProtocolLedger
open SFT.Physics.LeptonIntervals
open SFT.Physics.FoldFirstReturn (Input)
def positive : Input → Bool
 | .nonFraction => false
 | .fraction q => zero.blt q
def fraction : Input → Rat
 | .nonFraction => zero
 | .fraction q => q
def sum (xs : List Input) : Rat := xs.foldl (fun a x => add a (fraction x)) zero
def same (a b : Rat) : Bool := !a.blt b && !b.blt a
def exactLedger (input : Input) (carriers : List Input) : Bool :=
 if !positive input then false
 else if carriers.isEmpty || !(carriers.all positive) then false
 else same (sum carriers) (fraction input)
theorem nonFractionInputRejected (carriers : List Input) : exactLedger .nonFraction carriers = false := rfl
theorem nonpositiveInputRejected (input : Input) (carriers : List Input) (h : positive input = false) :
 exactLedger input carriers = false := by unfold exactLedger; rw [h]; rfl
theorem emptyCarriersRejected (input : Input) : exactLedger input [] = false := by
 unfold exactLedger
 cases positive input <;> rfl
theorem invalidCarriersRejected (input : Input) (carriers : List Input) (h : carriers.all positive = false) :
 exactLedger input carriers = false := by
 unfold exactLedger
 rw [h]
 cases positive input <;> cases carriers <;> rfl
theorem acceptedDomain (input : Input) (carriers : List Input)
 (hi : positive input = true) (hne : carriers.isEmpty = false) (hc : carriers.all positive = true) :
 exactLedger input carriers = same (sum carriers) (fraction input) := by
 unfold exactLedger
 rw [hi,hne,hc]
 rfl
end SFT.EngineeringTranslation.PositiveProtocolLedger
