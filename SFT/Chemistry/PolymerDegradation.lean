import SFT.Chemistry.PolymerStepGrowth
namespace SFT.Chemistry.PolymerDegradation
abbrev Count := PolymerGrowthNetwork.Count
-- The existing complete PolymerGrowthNetwork/Paths operations retain the
-- original scission, transfer, unzip, crosslink and product route domain.
def fragmentTotal : List Count → Nat
 | []=>0
 | first::rest=>first.value+fragmentTotal rest
def releasedCount : Option Count → Nat
 | none=>0
 | some n=>n.value
def balance (initial : Count) (fragments : List Count) (released : Option Count := none) : Except String Bool :=
 match fragments with
 | []=>.error "degradation requires retained product support"
 | first::rest=>.ok ((fragmentTotal (first::rest)+releasedCount released)==initial.value)
theorem emptyRejected (initial : Count) (released : Option Count) :
 balance initial [] released=.error "degradation requires retained product support" := rfl
theorem completeCarrierEquation (initial first : Count) (rest : List Count) (released : Option Count) :
 balance initial (first::rest) released = .ok ((first.value+fragmentTotal rest+releasedCount released)==initial.value) := rfl
theorem balanceAccepted (initial first : Count) (rest : List Count) (released : Option Count)
 (conserved : fragmentTotal (first::rest)+releasedCount released=initial.value) :
 balance initial (first::rest) released=.ok true := by
 change Except.ok ((fragmentTotal (first::rest)+releasedCount released)==initial.value)=Except.ok true
 rw [conserved]
 change Except.ok (Nat.beq initial.value initial.value)=Except.ok true
 have same : ∀ n : Nat, Nat.beq n n=true := by
  intro n
  induction n with
  | zero=>rfl
  | succ n ih=>exact ih
 exact congrArg Except.ok (same initial.value)
theorem acceptedConserves (initial first : Count) (rest : List Count) (released : Option Count)
 (accepted : balance initial (first::rest) released=.ok true) :
 fragmentTotal (first::rest)+releasedCount released=initial.value := by
 have h := Except.ok.inj accepted
 exact Nat.eq_of_beq_eq_true h
theorem releasedProductRetained : balance ⟨6,by decide⟩ [⟨2,by decide⟩,⟨3,by decide⟩] (some ⟨1,by decide⟩)=.ok true := rfl
theorem missingProductRejected : balance ⟨6,by decide⟩ [⟨2,by decide⟩,⟨3,by decide⟩] none=.ok false := rfl
theorem originalBalance : balance ⟨5,by decide⟩ [⟨2,by decide⟩,⟨3,by decide⟩] none=.ok true := rfl
end SFT.Chemistry.PolymerDegradation
