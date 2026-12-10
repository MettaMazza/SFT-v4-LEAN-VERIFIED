import SFT.Materials.CrysTwinDomain
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CrysTwinDomainEntryWitnesses
open CrysTwinDomain
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CrystallographyLaws
def witnesses : List Witness := [⟨"involution","Applying the exact twin operation twice reconstructs every original point.",test (twin [[1,2,3],[2,2,4]]) (fun x => x.involution)⟩,⟨"domain-separation","An asymmetric point and its twin remain distinct while a diagonal point is shared.",test (twin [[1,2,3],[2,2,4]]) (fun x => x.specific == [(1,2,3),(2,1,3)] && x.shared == [(2,2,4)])⟩]
attribute [local instance] SFT.Materials.CrystallographyLaws.pairOrder
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
  let a : List Point := [(1,2,3),(2,1,3)]
  let b : List Point := [(2,2,4)]
  change (true && (((ordered a == a) && (ordered b == b)) && true)) = true
  have ha : ordered a = a := by
    change ([(1,2,3),(2,1,3)] : List Point).mergeSort (fun x y => compare x y != .gt) = a
    simp +decide [a]
  have hb : ordered b = b := by
    change ([(2,2,4)] : List Point).mergeSort (fun x y => compare x y != .gt) = b
    simp [b]
  rw [ha,hb]
  rfl
end SFT.Materials.CrysTwinDomainEntryWitnesses
