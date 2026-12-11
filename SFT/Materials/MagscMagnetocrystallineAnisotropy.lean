import SFT.Materials.MagscLedgerLaws
namespace SFT.Materials.MagscMagnetocrystallineAnisotropy
open MagscLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.MagscMagnetocrystallineAnisotropy
