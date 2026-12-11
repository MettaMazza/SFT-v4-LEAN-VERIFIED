import SFT.Materials.BioLedgerLaws
namespace SFT.Materials.BioScaffoldPorosityConnectivity
open BioLedgerLaws
def test {α : Type} (result : Except String α) (predicate : α → Bool) : Bool :=
 match result with
 | .ok x => predicate x
 | .error _ => false
end SFT.Materials.BioScaffoldPorosityConnectivity
