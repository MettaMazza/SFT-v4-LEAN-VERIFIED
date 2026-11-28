import SFT.Physics.LeptonIntervals
namespace SFT.SocialCollectiveSystems.StructuralModel
open SFT.Physics.LeptonIntervals
def one : Rat := normalize 1 1 (by decide)
def two : Rat := normalize 2 1 (by decide)
def fold (x : Rat) : Rat :=
 let y := multiply x two
 if !(one.blt y) then y else subtract y one
def periodTwo : List Rat := [normalize 1 3 (by decide),normalize 2 3 (by decide)]
def periodThree : List Rat := [normalize 1 7 (by decide),normalize 2 7 (by decide),normalize 4 7 (by decide)]
def allocation : List Rat := [normalize 1 7 (by decide),normalize 2 7 (by decide),normalize 4 7 (by decide)]
def agents : List String := ["agent-a","agent-b"]
def evidenceClasses : List String := ["observation","report","record","model","forecast","missing"]
def structuralWitnesses : List (String × Bool) :=
 [("agents_distinct",agents.eraseDups.length == 2),
  ("directed_relation_retained",!(("agent-a","agent-b") == (("agent-b","agent-a") : String × String))),
  ("period_two_reciprocity",periodTwo.map fold == [normalize 2 3 (by decide),normalize 1 3 (by decide)]),
  ("three_member_partition",periodThree.foldl add zero == one),
  ("period_three_collective_recurrence",periodThree.map fold == [normalize 2 7 (by decide),normalize 4 7 (by decide),normalize 1 7 (by decide)]),
  ("allocation_closes",allocation.foldl add zero == one),
  ("ordered_history",(List.range 6).all (fun k => (normalize (Int.ofNat (k+1)) 8 (by decide)).blt (normalize (Int.ofNat (k+2)) 8 (by decide)))),
  ("joint_group_product",(2:Nat)*3 == 6),
  ("aggregation_loses_unheld_predecessor",fold (normalize 1 4 (by decide)) == fold (normalize 3 4 (by decide))),
  ("evidence_classes_distinct",evidenceClasses.eraseDups.length == 6)]
theorem originalTenWitnesses : structuralWitnesses.map Prod.snd = List.replicate 10 true := by rfl
end SFT.SocialCollectiveSystems.StructuralModel
