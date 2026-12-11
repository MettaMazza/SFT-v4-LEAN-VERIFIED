import SFT.Materials.NanoLedgerLaws
namespace SFT.Materials.NanoSizeShapeDistribution
open NanoLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.NanoSizeShapeDistribution
