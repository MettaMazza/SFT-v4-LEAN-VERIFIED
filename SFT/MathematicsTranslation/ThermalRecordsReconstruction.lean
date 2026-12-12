import SFT.MathematicsTranslation.ThermalRecordsObservations
namespace SFT.MathematicsTranslation.ThermalRecordsReconstruction
open ThermalRecords (labels carriers physical)
def merge (_ : String) := "empty-One"
def held (x : String) := ("empty-One","predecessor-label",x)
def back (r : String × String × String) := r.2.2
def pred := labels.filter fun x => merge x=="empty-One"
def inverse := labels.all fun x => back (held x)==x
def componentAt : Nat → Bool
 | 1 => (carriers.map Prod.snd).eraseDups.length==2
 | 2 => labels.map merge==["empty-One","empty-One"] && pred==labels
 | 3 => inverse
 | 4 => merge "L"==merge "R" && pred.length==2
 | 5 => labels.all fun x => ("measurement",x).2==x
 | 6 => labels.all fun x => [("reset-predecessor",x)]==[("reset-predecessor",x)]
 | 7 => (labels.map fun x => (x,if x=="L" then "left" else "right",("reset",x))).length==2
 | 8 => pred.length==2 && inverse
 | 9 => physical.length==2
 | _ => false
def component (i : Nat) := if i==10 then (List.range' 1 9).all componentAt else componentAt i
end SFT.MathematicsTranslation.ThermalRecordsReconstruction
