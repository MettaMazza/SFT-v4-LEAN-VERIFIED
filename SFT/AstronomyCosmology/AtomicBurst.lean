import SFT.Foundation.FoldDynamics
import SFT.Host.Canonical
namespace SFT.AstronomyCosmology.AtomicBurst
open SFT.Foundation SFT.Host
open ExactPartCarrier ExactOperations HalfOneDerivation FoldDynamics
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def carrier : Part := halfOne
def completion : Part := foldPart carrier
def steps : Nat := 1
def intermediateGenerated : Bool := false
def partValue (p : Part) : Canonical.Value := .object [
 ("numerator",.integer (.ofNat p.numerator)),("denominator",.integer (.ofNat p.denominator))]
def record : Canonical.Value := .object [
 ("carrier",partValue carrier),("completion",partValue completion),
 ("steps",.integer (.ofNat steps)),("intermediate_generated",.boolean intermediateGenerated)]
theorem halfCarrier : carrier=halfOne := rfl
theorem completionOne : completion=one := rfl
theorem oneStep : steps=1 := rfl
theorem noGeneratedIntermediate : intermediateGenerated=false := rfl
theorem transition : iterate steps carrier=one := rfl
theorem noIntermediateStep (n : Nat) (positive : 0<n) (before : n<steps) : False := by
 have h : n<1 := before
 have z : n=0 := Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ h)
 subst n
 exact Nat.not_lt_zero 0 positive
theorem carrierNotComplete : carrier ≠ one := by
 intro h
 have e : 2=1 := congrArg Part.denominator h
 exact Nat.noConfusion (Nat.succ.inj e)
end SFT.AstronomyCosmology.AtomicBurst
