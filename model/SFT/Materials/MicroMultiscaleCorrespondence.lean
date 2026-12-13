import SFT.Materials.MicrostructureLaws
namespace SFT.Materials.MicroMultiscaleCorrespondence
open MicrostructureLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.MicroMultiscaleCorrespondence
