import SFT.Materials.OptLedgerLaws
namespace SFT.Materials.OptWaveguideConfinement
open OptLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.OptWaveguideConfinement
