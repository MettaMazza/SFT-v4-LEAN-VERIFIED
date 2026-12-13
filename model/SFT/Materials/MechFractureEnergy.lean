import SFT.Materials.MechanicalLedgerLaws
namespace SFT.Materials.MechFractureEnergy
open MechanicalLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.MechFractureEnergy
