import SFT.Historical.Vacuum
import SFT.Host.Text
namespace SFT.Physics.VacuumRecurrenceBoundaryEntryWitnesses
open HistoricalVacuum
def successful {α : Type} (test : α → Bool) : Except String α → Bool
 | .ok x => test x
 | .error _ => false

def sameNames (a b : List String) : Bool :=
 let bytes := fun (s : String) => s.toUTF8.data.toList.map UInt8.toNat
 a.map bytes == b.map bytes

set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def splitOK (whole a b : SFT.Foundation.ExactPartCarrier.Part) :=
 whole.numerator*a.denominator*b.denominator ==
 (a.numerator*b.denominator+b.numerator*a.denominator)*whole.denominator

def check0 : Bool := successful (fun t => same t.vacuum initial.vacuum && sameNames t.controller initial.controller) (run 1)
def check1 : Bool := successful (fun c => same c.first sixth && same c.second sixth && trace.length == 5) (cycle)
def check2 : Bool := successful (fun t => t.outputs.length != initial.outputs.length) (run 1)
def check3 : Bool := successful (fun c => splitOK half lower sixth && same c.recurrent upper) (cycle)
def witnesses : List Witness := [
 ⟨"subsystem-restored","Vacuum and controller configuration recur exactly.",check0⟩,
 ⟨"outputs-retained","Both work carriers and the audit record remain outside the cyclic subsystem.",check1⟩,
 ⟨"not-global-identity","The output-bearing global state is not mislabeled as restored.",check2⟩,
 ⟨"predecessor-boundary","Direct repayment remains a different exact route.",check3⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.VacuumRecurrenceBoundaryEntryWitnesses
