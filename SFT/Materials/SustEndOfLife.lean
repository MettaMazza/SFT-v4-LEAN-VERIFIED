import SFT.Materials.SustLedgerLaws
namespace SFT.Materials.SustEndOfLife
open SustLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.SustEndOfLife
