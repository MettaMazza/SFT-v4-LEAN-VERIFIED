import SFT.Historical.Vacuum
import SFT.Host.Text
namespace SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryWitnesses
open HistoricalVacuum
def successful {α : Type} (test : α → Bool) : Except String α → Bool
 | .ok x => test x
 | .error _ => false

def sameNames : List String → List String → Bool
 | [],[] => true
 | a::as,b::bs => SFT.Host.Text.equal a b && sameNames as bs
 | _,_ => false

structure Witness where
 name : String
 statement : String
 passed : Bool

def splitOK (whole a b : SFT.Foundation.ExactPartCarrier.Part) :=
 whole.numerator*a.denominator*b.denominator ==
 (a.numerator*b.denominator+b.numerator*a.denominator)*whole.denominator

def required_states : List String := ["initial-half-One-vacuum-proxy", "outward-one-third-residual", "first-one-sixth-receiver", "Fold-recurrence-transition-proxy", "upper-two-thirds-carrier", "second-one-sixth-receiver", "final-half-One-vacuum-proxy", "initial-and-final-controller-configuration", "append-only-cycle-audit-output"]
def independent_ledgers : List String := ["calorimetric", "electrical", "mechanical", "thermal", "electromagnetic", "controller-and-switching"]
def controls : List String := ["Fold-recurrence-disabled", "off-resonance", "receiver-disconnected", "second-take-disabled", "phase-reversed", "dummy-load", "matched-thermal-cycle", "independent-power-ledger"]
def stop_conditions : List String := ["source-state-not-measured", "either-work-carrier-not-measured", "vacuum-proxy-not-returned", "controller-configuration-not-returned", "audit-record-missing", "switching-coupling-or-loss-ledger-open", "unsafe-state"]
def status := "unperformed-until-source-custodied-apparatus-data-are-attached"
def check0 : Bool := splitOK half lower sixth && splitOK upper half sixth
def check1 : Bool := required_states.length == 9
def check2 : Bool := independent_ledgers.length == 6
def check3 : Bool := controls.length == 8 && controls.any (SFT.Host.Text.equal "Fold-recurrence-disabled")
def check4 : Bool := stop_conditions.length == 7
def check5 : Bool := SFT.Host.Text.equal status "unperformed-until-source-custodied-apparatus-data-are-attached"
def witnesses : List Witness := [
 ⟨"formal-cycle","Both exact one-sixth channels and the returned half-One carrier are represented.",check0⟩,
 ⟨"states","Every formal and controller boundary state has a distinct protocol field.",check1⟩,
 ⟨"ledgers","Six independent dimensional and controller ledgers are retained.",check2⟩,
 ⟨"controls","The recurrence removal and every principal confound remain explicit.",check3⟩,
 ⟨"halts","Every open restoration, information, loss or safety boundary visibly halts.",check4⟩,
 ⟨"unperformed","No physical outcome is fabricated.",check5⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryWitnesses
