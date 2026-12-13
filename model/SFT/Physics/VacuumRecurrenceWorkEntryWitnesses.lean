import SFT.Historical.Vacuum
import SFT.Host.Text
set_option backward.match.sparseCases false
namespace SFT.Physics.VacuumRecurrenceWorkEntryWitnesses
open HistoricalVacuum
def successful {α : Type} (test : α → Bool) : Except String α → Bool
 | .ok x => test x
 | .error _ => false

def sameNames : List String → List String → Bool
 | [],[] => true
 | a::as,b::bs => SFT.Host.Text.equal a b && sameNames as bs
 | _,_ => false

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

def check0 : Bool := splitOK half lower sixth
def check1 : Bool := successful (fun c => same c.recurrent upper) (cycle)
def check2 : Bool := splitOK upper half sixth
def check3 : Bool := successful (fun c => same c.final half && same c.first sixth && same c.second sixth) (cycle)
def check4 : Bool := successful (fun t => t.outputs.length == 3 && t.outputs.all (fun w => same w.1 sixth && same w.2 sixth) && same t.vacuum half) (checked 3 false)
def witnesses : List Witness := [
 ⟨"outward","Half-One separates exactly into one-third plus first work one-sixth.",check0⟩,
 ⟨"recurrence","The admitted Fold maps one-third exactly to two-thirds.",check1⟩,
 ⟨"return","Two-thirds separates exactly into restored half-One plus second work one-sixth.",check2⟩,
 ⟨"closed-cycle","The vacuum is restored and both outputs are retained.",check3⟩,
 ⟨"finite-successor","Three finite cycles retain three exact work pairs and return to half-One.",check4⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.VacuumRecurrenceWorkEntryWitnesses
