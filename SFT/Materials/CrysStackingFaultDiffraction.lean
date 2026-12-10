import SFT.Materials.CrystallographyLaws
namespace SFT.Materials.CrysStackingFaultDiffraction
open CrystallographyLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.CrysStackingFaultDiffraction
