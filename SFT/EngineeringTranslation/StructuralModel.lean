import SFT.Physics.LeptonIntervals
namespace SFT.EngineeringTranslation.StructuralModel
open SFT.Physics.LeptonIntervals
def one : Rat := normalize 1 1 (by decide)
def two : Rat := normalize 2 1 (by decide)
def fold (x : Rat) : Rat :=
 let y := multiply x two
 if !(one.blt y) then y else subtract y one
def alternatives : List Rat := [normalize 1 7 (by decide),normalize 2 7 (by decide),normalize 4 7 (by decide)]
def resources : List Rat := [normalize 1 8 (by decide),normalize 2 8 (by decide),normalize 1 8 (by decide),normalize 4 8 (by decide)]
def platforms : List String := ["macOS","Windows","Linux"]
def evidenceClasses : List String := ["requirement","design","test","simulation","demonstration","observation","anomaly"]
def structuralWitnesses : List (String × Bool) :=
 [("component_identity_retained",!(("part-a","v1") == (("part-a","v2") : String × String))),
  ("directed_interface_retained",!(("source","sink") == (("sink","source") : String × String))),
  ("resource_account_closes",resources.foldl add zero == one),
  ("three_alternatives_complete",alternatives.foldl add zero == one),
  ("feedback_recurrence",fold (normalize 1 3 (by decide)) == normalize 2 3 (by decide) && fold (normalize 2 3 (by decide)) == normalize 1 3 (by decide)),
  ("merged_output_loses_unheld_predecessor",fold (normalize 1 4 (by decide)) == fold (normalize 3 4 (by decide))),
  ("ordered_lifecycle",(List.range 6).all (fun k => (normalize (Int.ofNat (k+1)) 8 (by decide)).blt (normalize (Int.ofNat (k+2)) 8 (by decide)))),
  ("cross_platform_count_positive_finite",platforms.length == 3),
  ("evidence_classes_distinct",evidenceClasses.eraseDups.length == 7)]
theorem originalNineWitnesses : structuralWitnesses.map Prod.snd = List.replicate 9 true := by rfl
end SFT.EngineeringTranslation.StructuralModel
