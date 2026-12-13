import SFT.Materials.SoftLedgerLaws
namespace SFT.Materials.SoftResponsive
open SoftLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.SoftResponsive
