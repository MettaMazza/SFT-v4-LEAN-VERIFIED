import SFT.Biology.AutocatalyticIgnition
namespace SFT.Biology.HomochiralAmplification
open SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def selected : Nat → Nat
 | 0 => 1
 | n+1 => selected n+selected n
def orientation : String := "held-parity-fibre-before-source-access"
def record (depth : Nat) : Canonical.Value :=
 let s := selected depth
 let a := AutocatalyticIgnition.fraction s (s+1)
 let b := AutocatalyticIgnition.fraction 1 (s+1)
 .object [("selected_count",.integer (.ofNat s)),("opposed_count",.integer 1),
 ("selected_share",.object [("numerator",.integer (.ofNat a.1)),("denominator",.integer (.ofNat a.2))]),
 ("opposed_share",.object [("numerator",.integer (.ofNat b.1)),("denominator",.integer (.ofNat b.2))]),
 ("orientation",.text orientation),("finite_extinction",.boolean false)]
def amplification (depth : Int) (isBool : Bool := false) : Except String Canonical.Value :=
 if isBool || depth < 1 then .error "amplification depth must be a positive generated count"
 else .ok (record depth.toNat)

theorem selectedPower (depth : Nat) : selected depth=2^depth := by
 induction depth with
 | zero => rfl
 | succ n ih => change selected n+selected n=2^(n+1); rw [ih,Nat.pow_succ,Nat.mul_two]
theorem selectedPositive (depth : Nat) : 0<selected depth := by
 induction depth with
 | zero => exact Nat.zero_lt_succ 0
 | succ n ih => exact Nat.add_pos_left ih _
theorem successorIncreases (depth : Nat) : selected depth<selected (depth+1) :=
 Nat.lt_add_of_pos_right (selectedPositive depth)
theorem selectedDominanceIncreases (depth : Nat) :
 selected depth*(selected (depth+1)+1)<selected (depth+1)*(selected depth+1) := by
 change selected depth*(selected depth+selected depth+1)<(selected depth+selected depth)*(selected depth+1)
 rw [Nat.mul_add (selected depth) (selected depth+selected depth) 1, Nat.mul_add (selected depth+selected depth) (selected depth) 1, Nat.mul_one, Nat.mul_one, Nat.mul_comm (selected depth) (selected depth+selected depth)]
 exact Nat.add_lt_add_left (Nat.lt_add_of_pos_right (selectedPositive depth)) _
theorem opposedRemainsPositive (depth : Nat) : 0<1 ∧ 0<selected depth+1 :=
 ⟨Nat.zero_lt_succ 0,Nat.zero_lt_succ _⟩
theorem firstShare : AutocatalyticIgnition.fraction (selected 1) (selected 1+1)=(2,3) := rfl
theorem fourthShare : AutocatalyticIgnition.fraction (selected 4) (selected 4+1)=(16,17) := rfl
theorem fourthExceedsFirst : selected 1*(selected 4+1)<selected 4*(selected 1+1) := by decide
theorem booleanRejected (d : Int) : amplification d true=.error "amplification depth must be a positive generated count" := rfl
end SFT.Biology.HomochiralAmplification
