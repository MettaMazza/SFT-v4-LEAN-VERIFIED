import SFT.Materials.ThermLedgerLaws
namespace SFT.Materials.ThermThermoelectricBoundary
open ThermLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.ThermThermoelectricBoundary
