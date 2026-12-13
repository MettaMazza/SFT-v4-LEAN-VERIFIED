import SFT.Materials.ExtLedgerLaws
namespace SFT.Materials.ExtHighTemperatureState
open ExtLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.ExtHighTemperatureState
