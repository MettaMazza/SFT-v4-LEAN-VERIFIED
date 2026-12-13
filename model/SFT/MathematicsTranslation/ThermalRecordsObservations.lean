import SFT.MathematicsTranslation.InformationKernel
namespace SFT.MathematicsTranslation.ThermalRecords
def labels := ["L","R"]
def merge (x : String) : Except String String :=
 if labels.contains x then .ok "empty-One" else .error "source label outside complete support"
def held (x : String) := (merge x).map fun image => (image,"predecessor-label",x)
def reverseHeld (r : String × String × String) : Except String String :=
 if r.1=="empty-One" && r.2.1=="predecessor-label" then .ok r.2.2 else .error "invalid reverse record"
def predecessors (image : String) := labels.filter fun x => (merge x).toOption==some image
def reset {α} (record : α) (archive : List (String × α)) := ("empty-One",archive++[("reset-predecessor",record)])
def reversible := labels.all fun x => ((held x).bind reverseHeld).toOption==some x
def carriers := [("carrier","L"),("carrier","R")]
def physical := [("magnetic",labels),("optical",labels)]
def cycle := labels.map fun x => (x,if x=="L" then "open-left" else "open-right",(reset ("measurement",x) []).2)
def observation : Nat → Bool
 | 1 => carriers.length==2 && (carriers.map Prod.snd).eraseDups.length==2
 | 2 => (labels.mapM merge).toOption==some ["empty-One","empty-One"] && predecessors "empty-One"==labels
 | 3 => reversible
 | 4 => (merge "L").toOption==(merge "R").toOption && (merge "R").toOption==some "empty-One" && (predecessors "empty-One").length==2
 | 5 => labels.all fun x => let record := ("measurement",x); record==("measurement",x) && record.2==x
 | 6 => labels.all fun x => (reset x []).2==[("reset-predecessor",x)]
 | 7 => cycle==[("L","open-left",[("reset-predecessor",("measurement","L"))]),("R","open-right",[("reset-predecessor",("measurement","R"))])]
 | 8 => (predecessors "empty-One").length==2 && reversible
 | 9 => physical.length==2 && physical.all fun r => r.2==labels
 | 10 => (List.range' 1 10).length==10 && (predecessors "empty-One").length==2 && reversible
 | _ => false
end SFT.MathematicsTranslation.ThermalRecords
