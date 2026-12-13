import SFT.Materials.ClassLedgerLaws
namespace SFT.Materials.ClassCementitiousComposite
open ClassLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.ClassCementitiousComposite
