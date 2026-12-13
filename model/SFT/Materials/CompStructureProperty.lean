import SFT.Materials.CompLedgerLaws
namespace SFT.Materials.CompStructureProperty
open CompLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.CompStructureProperty
