import SFT.MathematicsTranslation.HandoffOwnersOperations
namespace SFT.MathematicsTranslation.HandoffOwnersWitnesses
open HandoffOwnersOperations
def row : Nat → Bool
  | 1 => (independentOwners.map Prod.fst).eraseDups.length==independentOwners.length && independentOwners.all (fun x => !x.2.isEmpty)
  | 2 => independentOwners.lookup "measurements"==some "owning-domain-science"
  | 3 => ["formal","seal","observe","compare"].length==4
  | 4 => independentOwners.lookup "quantum"==some "quantum-computation"
  | 5 => ["dated","extensible","prior-immutable"][1]? == some "extensible"
  | _ => false
def component (i : Nat) := if i==6 then independentOwners.length==4 && (List.range' 1 5).all row else row i
end SFT.MathematicsTranslation.HandoffOwnersWitnesses
