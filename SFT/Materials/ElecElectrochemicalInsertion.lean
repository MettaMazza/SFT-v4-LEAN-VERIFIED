import SFT.Materials.ElecLedgerLaws
namespace SFT.Materials.ElecElectrochemicalInsertion
open ElecLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.ElecElectrochemicalInsertion
