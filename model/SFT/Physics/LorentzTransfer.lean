import SFT.Physics.MagneticRelativity
namespace SFT.Physics.LorentzTransfer
open SFT.Foundation ExactOperations ExactPartCarrier
open LeptonIntervals
set_option genInjectivity false in
structure Result where
 retainedForce : Rat
 motionShare : Rat
 sourceForce : Rat

theorem Result.mk.inj {x0 x1 x2 y0 y1 y2} (h : Result.mk x0 x1 x2 = Result.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Result.mk x0 x1 x2 = Result.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def lorentzTransfer : FoldFirstReturn.Input → FoldFirstReturn.Input → Except String Result
 | .nonFraction,_ => .error "electric force must be exact and positive"
 | .fraction force,speed => do
   if !zero.blt force then throw "electric force must be exact and positive"
   let factor ← MagneticRelativity.magneticRelativisticFactor speed
   let retained := multiply force factor.electricRemainder
   let motion := multiply force factor.speedSquare
   let returned := add retained motion
   if !returned.blt force && !force.blt returned then pure ⟨retained,motion,force⟩
   else throw "Lorentz transfer did not conserve the source force"

theorem originalSourceRecord : lorentzTransfer (.fraction ⟨1,4,by decide,by decide⟩)
 (.fraction ⟨1,2,by decide,by decide⟩)=.ok
 ⟨⟨3,16,by decide,by decide⟩,⟨1,16,by decide,by decide⟩,⟨1,4,by decide,by decide⟩⟩ := by
 unfold lorentzTransfer
 dsimp only
 rw [MagneticRelativity.halfSpeedSource]
 rfl

theorem originalSourceRecomposition :
 add (⟨3,16,by decide,by decide⟩ : Rat) ⟨1,16,by decide,by decide⟩=⟨1,4,by decide,by decide⟩ := rfl
end SFT.Physics.LorentzTransfer
