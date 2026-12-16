import SFT.MathematicsTranslation.DataRecordsCustodyCensus
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.DataRecordsCustodyCheck
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
def same (v : SFT.Host.Canonical.Value) := SFT.Host.Text.equal (SFT.Host.Canonical.identity v) (SFT.Host.Canonical.identity v)
theorem comparison (v : SFT.Host.Canonical.Value) : same v = true :=
  by
    have natRefl (n : Nat) : (n == n) = true := by
      induction n with
      | zero => rfl
      | succ n ih => exact ih
    have bytes (xs : List Nat) : (xs == xs) = true := by
      induction xs with
      | nil => rfl
      | cons x xs ih =>
        change ((x == x) && (xs == xs)) = true
        rw [natRefl,ih]; rfl
    exact bytes _

theorem censusWithObservation (v : SFT.Host.Canonical.Value) : checkFor (specFor (same v)) = true :=
  (congrArg (fun b => checkFor (specFor b)) (comparison v)).trans census
end SFT.MathematicsTranslation.DataRecordsCustodyCheck
