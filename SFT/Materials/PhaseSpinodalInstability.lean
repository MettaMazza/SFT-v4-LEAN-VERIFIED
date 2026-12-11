import SFT.Materials.PhaseLedgerLaws
namespace SFT.Materials.PhaseSpinodalInstability
open PhaseLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.PhaseSpinodalInstability
