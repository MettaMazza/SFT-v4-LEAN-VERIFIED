import SFT.Materials.ProcLedgerLaws
namespace SFT.Materials.ProcProcessWindow
open ProcLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.ProcProcessWindow
