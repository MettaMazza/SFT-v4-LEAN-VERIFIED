import SFT.Materials.ProcLedgerLaws
namespace SFT.Materials.ProcPolymerProcessing
open ProcLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.ProcPolymerProcessing
